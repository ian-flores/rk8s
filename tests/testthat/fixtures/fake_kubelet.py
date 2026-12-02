# Minimal wss:// stand-in for the API server's exec / portforward endpoints
# (v4.channel.k8s.io). Used by test-ws-transport.R.
#
# usage: python3 fake_kubelet.py CERT KEY PORTFILE LOGFILE
#
# Every WebSocket upgrade that completes the TLS handshake is logged as
#   REQUEST <path> auth=<Authorization> proto=<Sec-WebSocket-Protocol>
# and every plain HTTP request as
#   HTTP <method> <path> auth=<Authorization>
# so tests can assert that nothing reached an untrusted server.
#
# Plain HTTP endpoints (namespace "ns" only; anything else is a 404):
#   GET  /api/v1/namespaces/ns/pods/<name>   a Running pod with container
#        "main"; special names: missing (404), forbidden (403), multi (two
#        containers), done (phase Succeeded)
#   POST /api/v1/namespaces/ns/serviceaccounts/<sa>/token   TokenRequest;
#        accepted with any credentials, returns token "good-token"
#   POST /apis/authorization.k8s.io/v1/selfsubjectaccessreviews   allowed,
#        unless FAKE_SSAR_DENY is set
# Exec: command "nosuchcmd" ends with a Failure status without an ExitCode
# cause (what the kubelet sends when the executable does not exist).
# Port-forward: remote port 9999 reports "connection refused" on the error
# channel; while the file named by FAKE_PF_FAIL_FILE exists, port-forward
# upgrades are answered with 500.
# FAKE_CLIENT_CA: a CA file; when set, the TLS handshake requires a client
# certificate signed by it, logs "CLIENT cn=<subject CN>", and accepts that
# certificate in place of the bearer token on plain HTTP requests.
# FAKE_MAX_TLS12: cap the server at TLS 1.2 (see helper-exec.R).
import json, os, socket, ssl, struct, sys, threading, base64, hashlib
from urllib.parse import urlsplit, parse_qs

CERT, KEY, PORTFILE, LOGFILE = sys.argv[1:5]
TOKEN = "Bearer good-token"
V4 = "v4.channel.k8s.io"
V5 = "v5.channel.k8s.io"
# FAKE_PROTOCOLS: what this server supports, in preference order.
SUPPORTED = os.environ.get("FAKE_PROTOCOLS", V5 + "," + V4).split(",")
lock = threading.Lock()

def log(line):
    with lock, open(LOGFILE, "a") as f:
        f.write(line + "\n")

class Conn:
    def __init__(self, sock):
        self.sock, self.buf = sock, b""
    def read(self, n):
        while len(self.buf) < n:
            d = self.sock.recv(65536)
            if not d:
                raise EOFError
            self.buf += d
        out, self.buf = self.buf[:n], self.buf[n:]
        return out
    def read_headers(self):
        while b"\r\n\r\n" not in self.buf:
            d = self.sock.recv(65536)
            if not d:
                raise EOFError
            self.buf += d
        head, self.buf = self.buf.split(b"\r\n\r\n", 1)
        lines = head.decode().split("\r\n")
        hdrs = {}
        for l in lines[1:]:
            k, _, v = l.partition(":")
            hdrs[k.strip().lower()] = v.strip()
        req = lines[0].split(" ")
        return req[1], hdrs, req[0]
    def send_frame(self, payload, opcode=2):
        n = len(payload)
        if n < 126:
            h = struct.pack("!BB", 0x80 | opcode, n)
        elif n < 65536:
            h = struct.pack("!BBH", 0x80 | opcode, 126, n)
        else:
            h = struct.pack("!BBQ", 0x80 | opcode, 127, n)
        self.sock.sendall(h + payload)
    def recv_frame(self):
        b1, b2 = self.read(2)
        opcode, n = b1 & 0x0F, b2 & 0x7F
        if n == 126:
            n = struct.unpack("!H", self.read(2))[0]
        elif n == 127:
            n = struct.unpack("!Q", self.read(8))[0]
        mask = self.read(4) if b2 & 0x80 else b"\0\0\0\0"
        data = bytes(c ^ mask[i % 4] for i, c in enumerate(self.read(n)))
        return opcode, data
    def close(self):
        mode = os.environ.get("FAKE_CLOSE_MODE", "abrupt")
        try:
            if mode != "tcp":
                self.send_frame(struct.pack("!H", 1000), opcode=8)
            if mode == "graceful":
                self.sock.settimeout(2)
                while self.recv_frame()[0] != 8:
                    pass
        except Exception:
            pass
        self.sock.close()

def exec_session(c, q, proto):
    cmd = q.get("command", [])
    c.send_frame(b"\x01" + ("ran: %s\n" % " ".join(cmd)).encode())
    c.send_frame(b"\x02" + b"a warning\n")
    if q.get("stdin", ["false"])[0] == "true":
        # Like the API server: only v5 can close stdin (channel 255 with the
        # stream id); v4 has no EOF signal, and unknown channels are ignored.
        while True:
            op, data = c.recv_frame()
            if op == 8:
                break
            if op != 2 or not data:
                continue
            if data[:1] == b"\xff":
                if proto == V5 and data[1:2] == b"\x00":
                    break
                continue
            if data[:1] == b"\x00" and len(data) > 1:
                c.send_frame(b"\x01" + data[1:])
    if cmd[:1] == ["nosuchcmd"]:
        st = {"kind": "Status", "status": "Failure", "reason": "InternalError",
              "message": "failed to exec in container: exec: \"nosuchcmd\": "
                         "executable file not found in $PATH: unknown",
              "details": {"causes": [{"message": "executable file not found"}]}}
    elif cmd[:1] == ["false"]:
        st = {"kind": "Status", "status": "Failure", "reason": "NonZeroExitCode",
              "details": {"causes": [{"reason": "ExitCode", "message": "1"}]}}
    else:
        st = {"kind": "Status", "status": "Success"}
    c.send_frame(b"\x03" + json.dumps(st).encode())
    c.close()

def portforward_session(c, q):
    port = int(q["ports"][0])
    le = struct.pack("<H", port)
    c.send_frame(b"\x00" + le)
    c.send_frame(b"\x01" + le)
    if port == 9999:
        c.send_frame(b"\x01" + b"error forwarding port 9999 to pod: "
                     b"connect: connection refused")
    while True:
        op, data = c.recv_frame()
        if op == 8:
            break
        if op == 2 and data[:1] == b"\x00":
            c.send_frame(b"\x00" + data[1:].upper())
    c.close()

def http_reply(sock, code, reason, obj):
    body = json.dumps(obj).encode()
    sock.sendall(("HTTP/1.1 %d %s\r\nContent-Type: application/json\r\n"
                  "Content-Length: %d\r\nConnection: close\r\n\r\n"
                  % (code, reason, len(body))).encode() + body)
    sock.close()

def status(code, reason, msg):
    return {"kind": "Status", "apiVersion": "v1", "status": "Failure",
            "message": msg, "reason": reason, "code": code}

def plain_http(c, sock, method, path, h):
    u = urlsplit(path)
    parts = u.path.strip("/").split("/")
    log("HTTP %s %s auth=%s" % (method, u.path, h.get("authorization", "-")))
    body = c.read(int(h.get("content-length", "0") or 0))
    if u.path == "/apis/authorization.k8s.io/v1/selfsubjectaccessreviews":
        req = json.loads(body or b"{}")
        allowed = os.environ.get("FAKE_SSAR_DENY") is None
        req["status"] = {"allowed": allowed}
        if not allowed:
            req["status"]["reason"] = "no RBAC policy matched"
        return http_reply(sock, 201, "Created", req)
    # api v1 namespaces <ns> <res> <name> [sub]
    if len(parts) >= 6 and parts[:3] == ["api", "v1", "namespaces"]:
        ns, res, name = parts[3], parts[4], parts[5]
        if res == "serviceaccounts" and parts[6:] == ["token"] and method == "POST":
            req = json.loads(body or b"{}")
            exp = req.get("spec", {}).get("expirationSeconds", 3600)
            log("TOKENREQUEST sa=%s/%s exp=%s" % (ns, name, exp))
            return http_reply(sock, 201, "Created", {
                "apiVersion": "authentication.k8s.io/v1", "kind": "TokenRequest",
                "spec": req.get("spec", {}),
                "status": {"token": "good-token",
                           "expirationTimestamp": "2030-01-01T00:00:00Z"}})
        if h.get("authorization") != TOKEN and not sock.getpeercert():
            return http_reply(sock, 401, "Unauthorized",
                              status(401, "Unauthorized", "Unauthorized"))
        if res == "pods" and len(parts) == 6 and method == "GET":
            if ns != "ns" or name == "missing":
                return http_reply(sock, 404, "Not Found", status(
                    404, "NotFound", 'pods "%s" not found' % name))
            if name == "forbidden":
                return http_reply(sock, 403, "Forbidden", status(
                    403, "Forbidden", 'pods "forbidden" is forbidden: User '
                    '"system:serviceaccount:ns:x" cannot get resource "pods"'))
            ctrs = [{"name": "main"}]
            if name == "multi":
                ctrs = [{"name": "app"}, {"name": "sidecar"}]
            phase = "Succeeded" if name == "done" else "Running"
            return http_reply(sock, 200, "OK", {
                "apiVersion": "v1", "kind": "Pod",
                "metadata": {"name": name, "namespace": ns},
                "spec": {"containers": ctrs}, "status": {"phase": phase}})
    return http_reply(sock, 404, "Not Found",
                      status(404, "NotFound", "the server could not find the "
                             "requested resource"))

def handle(raw):
    try:
        sock = ctx.wrap_socket(raw, server_side=True)
    except Exception as e:
        log("TLS-FAIL %s" % type(e).__name__)
        return
    peer = sock.getpeercert()
    if peer:
        cn = [v for rdn in peer.get("subject", ()) for k, v in rdn
              if k == "commonName"]
        log("CLIENT cn=%s" % (cn[0] if cn else "-"))
    c = Conn(sock)
    try:
        path, h, method = c.read_headers()
        if h.get("upgrade", "").lower() != "websocket":
            return plain_http(c, sock, method, path, h)
        log("REQUEST %s auth=%s proto=%s" % (urlsplit(path).path,
            h.get("authorization", "-"), h.get("sec-websocket-protocol", "-")))
        if h.get("authorization") != TOKEN:
            sock.sendall(b"HTTP/1.1 401 Unauthorized\r\nContent-Length: 0\r\n\r\n")
            return sock.close()
        offered = [p.strip() for p in h.get("sec-websocket-protocol", "").split(",")]
        chosen = next((p for p in SUPPORTED if p in offered), None)
        fail = os.environ.get("FAKE_PF_FAIL_FILE")
        if fail and os.path.exists(fail) and "/portforward" in path:
            sock.sendall(b"HTTP/1.1 500 Internal Server Error\r\n"
                         b"Content-Length: 0\r\n\r\n")
            return sock.close()
        if chosen is None:
            sock.sendall(b"HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\n\r\n")
            return sock.close()
        acc = base64.b64encode(hashlib.sha1((h["sec-websocket-key"] +
              "258EAFA5-E914-47DA-95CA-C5AB0DC85B11").encode()).digest()).decode()
        sock.sendall(("HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\n"
                      "Connection: Upgrade\r\nSec-WebSocket-Accept: %s\r\n"
                      "Sec-WebSocket-Protocol: %s\r\n\r\n" % (acc, chosen)).encode())
        u = urlsplit(path)
        q = parse_qs(u.query)
        if u.path.endswith("/exec"):
            exec_session(c, q, chosen)
        elif u.path.endswith("/portforward"):
            portforward_session(c, q)
        else:
            c.close()
    except (EOFError, ConnectionError, ssl.SSLError):
        pass

ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
ctx.load_cert_chain(CERT, KEY)
if os.environ.get("FAKE_MAX_TLS12"):
    ctx.maximum_version = ssl.TLSVersion.TLSv1_2
if os.environ.get("FAKE_CLIENT_CA"):
    ctx.verify_mode = ssl.CERT_REQUIRED
    ctx.load_verify_locations(os.environ["FAKE_CLIENT_CA"])
srv = socket.socket()
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(("127.0.0.1", 0))
srv.listen(16)
with open(PORTFILE + ".tmp", "w") as f:
    f.write(str(srv.getsockname()[1]))
os.replace(PORTFILE + ".tmp", PORTFILE)
while True:
    s, _ = srv.accept()
    threading.Thread(target=handle, args=(s,), daemon=True).start()
