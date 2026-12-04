/*
 * A small TCP listener bound to the loopback interface (127.0.0.1) only,
 * for pod_port_forward(). Base R's serverSocket() binds every interface,
 * and nanonext's stream listener accepts a single connection, so neither
 * can serve a kubectl-style local port: many connections, local only.
 *
 * Every socket is non-blocking. The routines, called from R with .Call:
 *
 *   rk8s_lb_listen(port, any)     -> integer c(fd, bound port); port 0 picks one;
 *                                    any = TRUE binds every interface, else 127.0.0.1
 *   rk8s_lb_accept(fd, ms)        -> client fd, or NA if none arrived in time
 *   rk8s_lb_recv(fd, max)         -> raw bytes; raw(0) if none yet; NULL at EOF
 *   rk8s_lb_send(fd, bytes)       -> number of bytes written (0 if it would block)
 *   rk8s_lb_close(fd)             -> NULL
 *
 * Failures raise an R error (the R wrappers turn it into a classed
 * condition). Socket descriptors are passed to R as integers.
 */

#ifdef _WIN32
#  ifndef WIN32_LEAN_AND_MEAN
#    define WIN32_LEAN_AND_MEAN
#  endif
#  include <winsock2.h>
#  include <ws2tcpip.h>
typedef SOCKET rk8s_sock;
#  define RK8S_BAD_SOCK INVALID_SOCKET
#  define rk8s_closesock closesocket
#else
#  include <sys/types.h>
#  include <sys/socket.h>
#  include <netinet/in.h>
#  include <netinet/tcp.h>
#  include <arpa/inet.h>
#  include <fcntl.h>
#  include <poll.h>
#  include <unistd.h>
#  include <errno.h>
typedef int rk8s_sock;
#  define RK8S_BAD_SOCK (-1)
#  define rk8s_closesock close
#endif

#include <limits.h>
#include <stdio.h>
#include <string.h>
#include <R.h>
#include <Rinternals.h>
#include <R_ext/Rdynload.h>

/* recv() and send() take an int length on Windows, a size_t elsewhere. */
#ifdef _WIN32
#  define RK8S_LEN(n) ((int) (n))
#else
#  define RK8S_LEN(n) (n)
#endif

#ifdef MSG_NOSIGNAL
#  define RK8S_SEND_FLAGS MSG_NOSIGNAL
#else
#  define RK8S_SEND_FLAGS 0
#endif

/* ---- portability helpers ------------------------------------------------ */

static int last_error(void) {
#ifdef _WIN32
  return WSAGetLastError();
#else
  return errno;
#endif
}

static int would_block(int err) {
#ifdef _WIN32
  return err == WSAEWOULDBLOCK;
#else
  return err == EAGAIN || err == EWOULDBLOCK;
#endif
}

static int interrupted(int err) {
#ifdef _WIN32
  return err == WSAEINTR;
#else
  return err == EINTR;
#endif
}

/* Message for an error code; the buffer is static, use it at once. */
static const char *error_text(int err) {
#ifdef _WIN32
  static char buf[64];
  snprintf(buf, sizeof(buf), "Winsock error %d", err);
  return buf;
#else
  return strerror(err);
#endif
}

static int set_nonblocking(rk8s_sock s) {
#ifdef _WIN32
  u_long on = 1;
  return ioctlsocket(s, FIONBIO, &on) == 0 ? 0 : -1;
#else
  int flags = fcntl(s, F_GETFL, 0);
  if (flags < 0) return -1;
  return fcntl(s, F_SETFL, flags | O_NONBLOCK) == 0 ? 0 : -1;
#endif
}

static void no_sigpipe(rk8s_sock s) {
#ifdef SO_NOSIGPIPE
  int on = 1;
  setsockopt(s, SOL_SOCKET, SO_NOSIGPIPE, (const void *) &on, sizeof(on));
#else
  (void) s;
#endif
}

static rk8s_sock sock_arg(SEXP fd) {
  int v = Rf_asInteger(fd);
  if (v == NA_INTEGER || v < 0) Rf_error("invalid socket descriptor");
  return (rk8s_sock) v;
}

/* Wait up to `ms` milliseconds for `s` to become readable: 1 if it did, 0
 * on timeout, -1 on error. */
static int wait_readable(rk8s_sock s, int ms) {
#ifdef _WIN32
  fd_set set;
  struct timeval tv;
  FD_ZERO(&set);
  FD_SET(s, &set);
  tv.tv_sec = ms / 1000;
  tv.tv_usec = (ms % 1000) * 1000;
  return select(0, &set, NULL, NULL, &tv);
#else
  struct pollfd p;
  int r;
  p.fd = s;
  p.events = POLLIN;
  p.revents = 0;
  do {
    r = poll(&p, 1, ms);
  } while (r < 0 && errno == EINTR);
  return r;
#endif
}

/* ---- routines ------------------------------------------------------------ */

SEXP rk8s_lb_listen(SEXP port_, SEXP any_) {
  int port = Rf_asInteger(port_);
  int any = Rf_asLogical(any_) == TRUE;
  const char *where = any ? "0.0.0.0" : "127.0.0.1";
  rk8s_sock s;
  struct sockaddr_in addr;
  socklen_t len = sizeof(addr);
  int on = 1, err;
  SEXP out;

  if (port == NA_INTEGER || port < 0 || port > 65535) {
    Rf_error("port must be between 0 and 65535");
  }
  s = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
  if (s == RK8S_BAD_SOCK) {
    err = last_error();
    Rf_error("cannot create socket: %s", error_text(err));
  }
#ifndef _WIN32
  /* On Windows SO_REUSEADDR would let another process take the port. */
  setsockopt(s, SOL_SOCKET, SO_REUSEADDR, (const void *) &on, sizeof(on));
#else
  (void) on;
#endif
  memset(&addr, 0, sizeof(addr));
  addr.sin_family = AF_INET;
  addr.sin_addr.s_addr = htonl(any ? INADDR_ANY : INADDR_LOOPBACK);
  addr.sin_port = htons((unsigned short) port);
  if (bind(s, (struct sockaddr *) &addr, sizeof(addr)) != 0) {
    err = last_error();
    rk8s_closesock(s);
    Rf_error("cannot listen on %s:%d: %s", where, port, error_text(err));
  }
  if (listen(s, 64) != 0 || set_nonblocking(s) != 0) {
    err = last_error();
    rk8s_closesock(s);
    Rf_error("cannot listen on %s:%d: %s", where, port, error_text(err));
  }
  if (getsockname(s, (struct sockaddr *) &addr, &len) != 0) {
    err = last_error();
    rk8s_closesock(s);
    Rf_error("cannot read the bound port: %s", error_text(err));
  }
#ifdef _WIN32
  if (s > (SOCKET) INT_MAX) {
    rk8s_closesock(s);
    Rf_error("socket handle out of range");
  }
#endif
  out = Rf_allocVector(INTSXP, 2);
  INTEGER(out)[0] = (int) s;
  INTEGER(out)[1] = (int) ntohs(addr.sin_port);
  return out;
}

SEXP rk8s_lb_accept(SEXP fd, SEXP timeout_ms) {
  rk8s_sock s = sock_arg(fd), c;
  int ms = Rf_asInteger(timeout_ms), r, err, on = 1;

  if (ms == NA_INTEGER || ms < 0) ms = 0;
  r = wait_readable(s, ms);
  if (r < 0) {
    err = last_error();
    Rf_error("waiting for a connection failed: %s", error_text(err));
  }
  if (r == 0) return Rf_ScalarInteger(NA_INTEGER);
  c = accept(s, NULL, NULL);
  if (c == RK8S_BAD_SOCK) {
    err = last_error();
    /* The client may have gone again before we accepted it. */
    if (would_block(err) || interrupted(err)) return Rf_ScalarInteger(NA_INTEGER);
    Rf_error("accept failed: %s", error_text(err));
  }
#ifdef _WIN32
  if (c > (SOCKET) INT_MAX) {
    rk8s_closesock(c);
    Rf_error("socket handle out of range");
  }
#endif
  if (set_nonblocking(c) != 0) {
    err = last_error();
    rk8s_closesock(c);
    Rf_error("cannot make the connection non-blocking: %s", error_text(err));
  }
  setsockopt(c, IPPROTO_TCP, TCP_NODELAY, (const void *) &on, sizeof(on));
  no_sigpipe(c);
  return Rf_ScalarInteger((int) c);
}

SEXP rk8s_lb_recv(SEXP fd, SEXP max_) {
  rk8s_sock s = sock_arg(fd);
  int max = Rf_asInteger(max_), err;
  char *buf;
  long got;
  SEXP out;

  if (max == NA_INTEGER || max < 1) max = 65536;
  buf = R_alloc((size_t) max, 1);
  do {
    got = (long) recv(s, buf, RK8S_LEN((size_t) max), 0);
    err = got < 0 ? last_error() : 0;
  } while (got < 0 && interrupted(err));
  if (got < 0) {
    if (would_block(err)) return Rf_allocVector(RAWSXP, 0);
    Rf_error("recv failed: %s", error_text(err));
  }
  if (got == 0) return R_NilValue;                    /* orderly close */
  out = Rf_allocVector(RAWSXP, (R_xlen_t) got);
  memcpy(RAW(out), buf, (size_t) got);
  return out;
}

SEXP rk8s_lb_send(SEXP fd, SEXP data) {
  rk8s_sock s = sock_arg(fd);
  long sent;
  int err;
  size_t n;

  if (TYPEOF(data) != RAWSXP) Rf_error("data must be a raw vector");
  n = (size_t) XLENGTH(data);
  if (n == 0) return Rf_ScalarInteger(0);
  if (n > (size_t) INT_MAX) n = (size_t) INT_MAX;
  do {
    sent = (long) send(s, (const char *) RAW(data), RK8S_LEN(n), RK8S_SEND_FLAGS);
    err = sent < 0 ? last_error() : 0;
  } while (sent < 0 && interrupted(err));
  if (sent < 0) {
    if (would_block(err)) return Rf_ScalarInteger(0);
    Rf_error("send failed: %s", error_text(err));
  }
  return Rf_ScalarInteger((int) sent);
}

SEXP rk8s_lb_close(SEXP fd) {
  rk8s_sock s = sock_arg(fd);
  rk8s_closesock(s);
  return R_NilValue;
}

/* ---- registration ------------------------------------------------------- */

static const R_CallMethodDef call_methods[] = {
  {"rk8s_lb_listen", (DL_FUNC) &rk8s_lb_listen, 2},
  {"rk8s_lb_accept", (DL_FUNC) &rk8s_lb_accept, 2},
  {"rk8s_lb_recv",   (DL_FUNC) &rk8s_lb_recv,   2},
  {"rk8s_lb_send",   (DL_FUNC) &rk8s_lb_send,   2},
  {"rk8s_lb_close",  (DL_FUNC) &rk8s_lb_close,  1},
  {NULL, NULL, 0}
};

void R_init_rk8s(DllInfo *dll) {
#ifdef _WIN32
  WSADATA wsa;
  WSAStartup(MAKEWORD(2, 2), &wsa);
#endif
  R_registerRoutines(dll, NULL, call_methods, NULL, NULL);
  R_useDynamicSymbols(dll, FALSE);
  R_forceSymbols(dll, TRUE);
}
