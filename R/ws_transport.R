# WebSocket transport for pod exec / port-forward, built on nanonext.
#
# The `websocket` package was used previously, but it never verifies the
# server certificate (its TLS context sets no verify mode, loads no CA and
# checks no hostname), so the bearer token was sent to whoever answered.
# nanonext's `stream()` verifies the peer against a CA and checks the
# hostname when given a `tls_config(client = <ca>)`, and can send the
# Authorization and Sec-WebSocket-Protocol headers the API server needs.
#
# Limitations (each gives a clear error instead of an insecure connection):
#   * no TLS client certificates (nanonext client configs carry only a CA),
#     so cert-only kubeconfig users need a token for exec / port-forward;
#   * no tls-server-name override (the URL host is what gets verified);
#   * no HTTP proxy (kubeconfig proxy-url) and no basic auth;
#   * on Windows a CA file must come from the kubeconfig (or SSL_CERT_FILE);
#   * a peer close is not reported by recv() (it keeps timing out); only the
#     next send() fails. Exec ends on the final status frame instead, and
#     port-forward notices a dead connection on its next write.
#
# ws_plan() makes every decision without touching the network, so it can be
# unit tested; ws_connect() dials it.

# Signal an rk8s condition without depending on helpers from other files:
# class c(<class>, "rk8s_error", "error", "condition"), extra fields in `...`.
stream_abort <- function(class, ..., .fields = list()) {
  stop(do.call(rk8s_condition,
               c(list(paste0(...), setdiff(class, "rk8s_error")), .fields)))
}

ws_plan <- function(cfg, path, query = character(),
                    protocol = "v4.channel.k8s.io",
                    os = .Platform$OS.type) {
  host <- sub("/$", "", cfg$host)
  secure <- grepl("^https://", host)
  url <- paste0(sub("^http", "ws", host), path,
                if (length(query)) paste0("?", paste(query, collapse = "&")))

  if (!is.null(cfg$proxy) && nzchar(cfg$proxy)) {
    stream_abort("rk8s_config_error",
      "pod exec / port-forward cannot use the kubeconfig proxy-url (",
      cfg$proxy, "): the WebSocket client has no proxy support. Run from a ",
      "host that reaches the API server directly, or remove proxy-url from ",
      "the cluster entry for this use.")
  }
  if (secure && !is.null(cfg$tls_server_name) && nzchar(cfg$tls_server_name)) {
    stream_abort("rk8s_config_error",
      "pod exec / port-forward cannot honour the kubeconfig ",
      "tls-server-name (", cfg$tls_server_name, "): the WebSocket client ",
      "verifies the certificate against the URL host only. Point the ",
      "cluster `server:` at a name the certificate covers.")
  }

  tok <- cfg$bearer_token()
  has_token <- !is.null(tok) && nzchar(tok)
  if (!has_token) {
    cc <- cfg$client_cert()
    if (!is.null(cc$cert_file)) {
      stream_abort("rk8s_config_error",
        "pod exec / port-forward needs a bearer token, but the active ",
        "kubeconfig context only has client-certificate auth, which the ",
        "WebSocket client (nanonext) cannot present.\n",
        "Mint a ServiceAccount token with kube_token() and use that session:\n",
        "  k <- kube()\n",
        "  kt <- kube_token(k, \"my-sa\", namespace = \"default\")\n",
        "  kube_exec(kt, \"my-pod\", c(\"ls\", \"/\"))\n",
        "(the ServiceAccount needs RBAC for pods/exec or pods/portforward). ",
        "Token, token-file, exec-plugin and OIDC users work directly.")
    }
    if (!is.null(cfg$username) && nzchar(cfg$username)) {
      stream_abort("rk8s_config_error",
        "pod exec / port-forward needs a bearer token, but the active ",
        "kubeconfig context uses basic auth (username/password), which the ",
        "WebSocket transport does not send. Use a token-based user, or mint ",
        "a ServiceAccount token with kube_token().")
    }
  }

  headers <- c(`Sec-WebSocket-Protocol` = protocol)
  if (has_token) headers <- c(Authorization = paste("Bearer", tok), headers)

  ca <- NULL
  if (secure && isTRUE(cfg$verify_ssl)) {
    ca <- cfg$ssl_ca_cert %||% system_ca_bundle(os)
    if (is.null(ca)) {
      if (identical(os, "windows")) {
        stream_abort("rk8s_config_error",
          "pod exec / port-forward needs a CA certificate file to verify the ",
          "API server, and Windows has no PEM bundle the WebSocket client ",
          "can read. Set `certificate-authority` or ",
          "`certificate-authority-data` on the cluster in the kubeconfig ",
          "(or point SSL_CERT_FILE at a PEM bundle).")
      }
      stream_abort("rk8s_config_error",
        "pod exec / port-forward needs a CA certificate to verify the ",
        "API server, but the kubeconfig has none and no system CA bundle ",
        "was found. Set `certificate-authority` in the kubeconfig, or ",
        "SSL_CERT_FILE.")
    }
  }
  list(url = url, headers = headers, ca = ca, secure = secure,
       verify = secure && isTRUE(cfg$verify_ssl))
}

# First existing CA bundle among the usual env vars and OS locations. On
# Windows only the env vars count: the system store is not a PEM file.
system_ca_bundle <- function(os = .Platform$OS.type) {
  cands <- Sys.getenv(c("SSL_CERT_FILE", "CURL_CA_BUNDLE"))
  if (!identical(os, "windows")) {
    cands <- c(cands,
               "/etc/ssl/cert.pem",                      # macOS, Alpine
               "/etc/ssl/certs/ca-certificates.crt",     # Debian, Ubuntu
               "/etc/pki/tls/certs/ca-bundle.crt",       # RHEL, Fedora
               "/etc/ssl/ca-bundle.pem")                 # SUSE
  }
  cands <- cands[nzchar(cands) & file.exists(cands)]
  if (length(cands)) cands[[1]] else NULL
}

# Message for a failed WebSocket dial. Only TLS failures get the CA hint;
# a refused upgrade (the pod itself was already checked) is usually RBAC on
# the subresource.
ws_dial_error <- function(plan, e) {
  msg <- conditionMessage(e)
  where <- sub("\\?.*$", "", plan$url)
  sub <- if (grepl("/portforward$", where)) "pods/portforward" else "pods/exec"
  tls <- grepl("Cryptographic|TLS|SSL|certificate", msg, ignore.case = TRUE)
  hint <- if (tls && plan$verify) {
    paste0("\nThe server certificate did not verify against ", plan$ca,
           " or does not match the host.")
  } else if (grepl("Protocol error", msg, fixed = TRUE)) {
    paste0("\nThe API server refused the WebSocket upgrade: check that the ",
           "credentials may `create` ", sub, " (RBAC) and that the server ",
           "speaks v4/v5.channel.k8s.io.")
  } else if (grepl("Connection refused", msg, fixed = TRUE)) {
    paste0("\nEither nothing listens at that address, or the API server ",
           "answered the upgrade with an error (nanonext reports both as ",
           "'Connection refused'; a pod deleted in the meantime looks like ",
           "this).")
  }
  stream_abort("rk8s_connection_error",
    "could not open WebSocket to ", where, ": ", msg, hint,
    .fields = list(host = plan$url))
}

# Open the WebSocket and return a small transport object:
#   send(raw)          write one binary frame
#   recv(timeout)      next frame as raw, or NULL if none arrived in
#                      `timeout` seconds or the connection is closed
#   is_closed()        TRUE once the peer closed or close() was called
#   close()
ws_connect <- function(cfg, path, query = character(),
                       protocol = "v4.channel.k8s.io") {
  if (!requireNamespace("nanonext", quietly = TRUE)) {
    stop("pod exec / port-forward requires the `nanonext` package. ",
         "Install with: install.packages(\"nanonext\")", call. = FALSE)
  }
  plan <- ws_plan(cfg, path, query, protocol)
  tls <- if (!is.null(plan$ca)) nanonext::tls_config(client = plan$ca)
  con <- tryCatch(
    nanonext::stream(dial = plan$url, headers = plan$headers, tls = tls),
    error = function(e) ws_dial_error(plan, e))
  ws_transport(con)
}

ws_transport <- function(con) {
  state <- new.env(parent = emptyenv())
  state$closed <- FALSE
  mark_closed <- function() {
    if (!state$closed) {
      state$closed <- TRUE
      try(close(con), silent = TRUE)
    }
  }
  list(
    send = function(data) {
      if (state$closed) stop("WebSocket is closed", call. = FALSE)
      r <- nanonext::send(con, data, mode = "raw", block = 10000L)
      if (nanonext::is_error_value(r) && !identical(as.integer(r), 0L)) {
        mark_closed()
        stop("WebSocket send failed: ", nanonext::nng_error(r), call. = FALSE)
      }
      invisible(TRUE)
    },
    recv = function(timeout = 0) {
      if (state$closed) return(NULL)
      # A non-blocking recv (block = FALSE) never returns stream data, so
      # always wait at least 1 ms.
      ms <- max(1L, as.integer(round(timeout * 1000)))
      r <- nanonext::recv(con, mode = "raw", block = ms)
      if (nanonext::is_error_value(r)) {
        # 5 = timed out, 8 = try again; anything else means the connection
        # is gone, and later recv calls would only report timeouts, so
        # remember it now.
        if (!as.integer(r) %in% c(5L, 8L)) mark_closed()
        return(NULL)
      }
      r
    },
    is_closed = function() state$closed,
    close = mark_closed
  )
}
