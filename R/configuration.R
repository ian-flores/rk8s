#' Kubernetes client configuration
#'
#' A transport + authentication bundle. Populated by [load_kube_config()] or
#' [load_incluster_config()], or constructed directly for tests.
#'
#' Mirrors `kubernetes.client.Configuration` from the Python client and the
#' `rest.Config` struct from client-go.
#'
#' @examples
#' # In-memory config - typical tests or ad-hoc use against a known endpoint.
#' cfg <- Configuration$new(
#'   host = "https://10.0.0.1:6443",
#'   api_key = list(authorization = "Bearer <token>"),
#'   verify_ssl = FALSE
#' )
#' cfg$bearer_token()
#' @export
Configuration <- R6::R6Class(
  "Configuration",
  public = list(
    #' @field host API server URL (e.g. "https://10.0.0.1:6443").
    host = NULL,
    #' @field api_key Named list of API-key-style headers, e.g.
    #'   `list(authorization = "Bearer ...")`.
    api_key = NULL,
    #' @field username HTTP basic auth username.
    username = NULL,
    #' @field password HTTP basic auth password.
    password = NULL,
    #' @field ssl_ca_cert Path to a PEM CA bundle.
    ssl_ca_cert = NULL,
    #' @field cert_file Path to a PEM client cert.
    cert_file = NULL,
    #' @field key_file Path to the PEM client key.
    key_file = NULL,
    #' @field verify_ssl Verify server TLS certs (logical).
    verify_ssl = TRUE,
    #' @field proxy Optional proxy URL.
    proxy = NULL,
    #' @field user_agent User-Agent header. Defaults to `"rk8s/<version>"`
    #'   using the installed package version.
    user_agent = NULL,
    #' @field exec Optional `list(command, args, env, apiVersion)` exec plugin.
    exec = NULL,
    #' @field token_file Optional path to a file holding a bearer token (reread
    #'   on each request to handle rotation - matches in-cluster behaviour).
    token_file = NULL,
    #' @field context_name Name of the kubeconfig context used, for reference.
    context_name = NULL,
    #' @field timeout Total time limit in seconds for each ordinary
    #'   (non-streaming) request; default 30. `NULL` or `Inf` means no limit.
    #'   Watches, `kube_logs(follow = TRUE)`, exec, attach and port-forward
    #'   are not affected. A request that times out raises
    #'   `rk8s_connection_error` and is not retried.
    timeout = 30,
    #' @field connect_timeout Time limit in seconds for establishing the
    #'   connection of an ordinary request; default 5. `NULL` uses libcurl's
    #'   default.
    connect_timeout = 5,
    #' @field max_retries How many times an ordinary request is retried, with
    #'   jittered exponential backoff (honouring `Retry-After`). GET/HEAD are
    #'   retried on 429, 500/502/503/504 and connection failures; PUT, DELETE
    #'   and server-side apply PATCH on 429 and connection failures; POST and
    #'   other PATCH requests are never retried. `0` disables retries. Default
    #'   3. Set `options(rk8s.verbose = TRUE)` to log retries.
    max_retries = 3L,
    #' @field namespace Default namespace from the kubeconfig context (or the
    #'   in-cluster service account), or `NULL`.
    namespace = NULL,
    #' @field tls_server_name Server name to use for TLS SNI and certificate
    #'   verification instead of the host in `host` (kubeconfig
    #'   `tls-server-name`).
    tls_server_name = NULL,
    #' @field auth_provider OIDC `auth-provider` settings from the kubeconfig
    #'   (`list(name = "oidc", config = ...)`), or `NULL`.
    auth_provider = NULL,
    #' @field exec_cluster Cluster details handed to an exec plugin that sets
    #'   `provideClusterInfo: true` (filled in by [load_kube_config()]).
    exec_cluster = NULL,

    #' @description Construct a Configuration. All arguments are optional.
    #' @param host,api_key,username,password,ssl_ca_cert,cert_file,key_file
    #'   See fields of the same name.
    #' @param verify_ssl,proxy,exec,token_file,context_name
    #'   Likewise.
    #' @param user_agent User-Agent header; `NULL` (default) uses
    #'   `"rk8s/<installed version>"`.
    #' @param timeout,connect_timeout,max_retries Request timeouts (seconds)
    #'   and retry count; see the fields of the same name.
    #' @param namespace Default namespace, or `NULL`.
    #' @param tls_server_name TLS server name (SNI / certificate check), or
    #'   `NULL` to use the host from `host`.
    initialize = function(host = NULL, api_key = NULL, username = NULL,
                          password = NULL, ssl_ca_cert = NULL, cert_file = NULL,
                          key_file = NULL, verify_ssl = TRUE, proxy = NULL,
                          user_agent = NULL, exec = NULL,
                          token_file = NULL, context_name = NULL,
                          timeout = 30, connect_timeout = 5, max_retries = 3L,
                          namespace = NULL, tls_server_name = NULL) {
      self$host <- host
      self$api_key <- api_key %||% list()
      self$username <- username
      self$password <- password
      self$ssl_ca_cert <- ssl_ca_cert
      self$cert_file <- cert_file
      self$key_file <- key_file
      self$verify_ssl <- isTRUE(verify_ssl)
      self$proxy <- proxy
      self$user_agent <- user_agent %||% default_user_agent()
      self$exec <- exec
      self$token_file <- token_file
      self$context_name <- context_name
      self$timeout <- timeout
      self$connect_timeout <- connect_timeout
      self$max_retries <- as.integer(max_retries %||% 0L)
      self$namespace <- namespace
      self$tls_server_name <- tls_server_name
    },

    #' @description Return the current bearer token, refreshing via the exec
    #'   plugin or token file if configured.
    bearer_token = function() {
      if (!is.null(self$token_file) && file.exists(self$token_file)) {
        tok <- trimws(readLines(self$token_file, warn = FALSE))
        if (length(tok) > 0 && nzchar(tok[1])) return(tok[1])
      }
      if (!is.null(self$exec)) {
        tok <- exec_plugin_credentials(self$exec, self$exec_cluster)$token
        if (!is.null(tok)) return(tok)
      }
      if (!is.null(self$auth_provider)) {
        return(oidc_id_token(self))
      }
      auth <- self$api_key[["authorization"]] %||% self$api_key[["Authorization"]]
      if (is.null(auth)) return(NULL)
      sub("^[Bb]earer\\s+", "", auth)
    },

    #' @description Client certificate and key files to present, if any.
    #'   An exec plugin that returns a certificate takes precedence over
    #'   `cert_file`/`key_file`.
    #' @return `list(cert_file, key_file)`; elements may be `NULL`.
    client_cert = function() {
      if (!is.null(self$exec)) {
        creds <- exec_plugin_credentials(self$exec, self$exec_cluster)
        if (!is.null(creds$cert_file) && !is.null(creds$key_file)) {
          return(list(cert_file = creds$cert_file, key_file = creds$key_file))
        }
      }
      list(cert_file = self$cert_file, key_file = self$key_file)
    },

    #' @description Drop cached exec-plugin credentials so the next request
    #'   runs the plugin again (called automatically on HTTP 401).
    refresh_credentials = function() {
      if (!is.null(self$exec)) exec_cache_clear(self$exec, self$exec_cluster)
      invisible(self)
    },

    #' @description One line per setting. Secrets (tokens, passwords, OIDC
    #'   tokens and client secrets, exec plugin environment values) are
    #'   never shown.
    #' @param ... Ignored.
    format = function(...) {
      show <- function(x) if (is.null(x)) "-" else paste(format(x), collapse = " ")
      auth <- character()
      if (length(self$api_key)) auth <- c(auth, "bearer token <redacted>")
      if (!is.null(self$token_file)) auth <- c(auth, paste("token file", self$token_file))
      if (!is.null(self$username)) {
        auth <- c(auth, paste0("basic auth as ", self$username,
                               if (!is.null(self$password)) ", password <redacted>"))
      }
      if (!is.null(self$cert_file)) auth <- c(auth, paste("client certificate", self$cert_file))
      if (!is.null(self$exec)) {
        auth <- c(auth, paste("exec plugin", self$exec$command %||% "?"))
      }
      if (!is.null(self$auth_provider)) {
        auth <- c(auth, paste(self$auth_provider$name %||% "?",
                              "auth-provider <tokens redacted>"))
      }
      c("<Configuration>",
        paste0("  host:            ", show(self$host)),
        paste0("  context:         ", show(self$context_name)),
        paste0("  namespace:       ", show(self$namespace)),
        paste0("  auth:            ", if (length(auth)) paste(auth, collapse = "; ") else "-"),
        paste0("  verify_ssl:      ", show(self$verify_ssl)),
        paste0("  ssl_ca_cert:     ", show(self$ssl_ca_cert)),
        paste0("  tls_server_name: ", show(self$tls_server_name)),
        paste0("  proxy:           ", show(redact_url(self$proxy))),
        paste0("  timeout:         ", show(self$timeout),
               " (connect ", show(self$connect_timeout), ")"),
        paste0("  max_retries:     ", show(self$max_retries)),
        paste0("  user_agent:      ", show(self$user_agent)))
    },

    #' @description Print the summary from `$format()`.
    #' @param ... Ignored.
    print = function(...) {
      cat(self$format(), sep = "\n")
      invisible(self)
    }
  )
)

# A URL with any user:password@ part replaced.
redact_url <- function(url) {
  if (is.null(url)) return(NULL)
  sub("^([a-zA-Z][a-zA-Z0-9+.-]*://)[^/@]*@", "\\1<redacted>@", url)
}

`%||%` <- function(x, y) if (is.null(x)) y else x

default_user_agent <- function() {
  v <- tryCatch(as.character(utils::packageVersion("rk8s")),
                error = function(e) NULL)
  if (is.null(v)) "rk8s" else paste0("rk8s/", v)
}

# Plain-data snapshot of a Configuration, for recreating it in a child R
# process (callr). Carries every auth mechanism -- client certs, token files
# and exec plugins are re-evaluated in the child rather than frozen as a
# bearer token string that may expire.
config_to_list <- function(cfg) {
  list(
    host = cfg$host, api_key = cfg$api_key, username = cfg$username,
    password = cfg$password, ssl_ca_cert = cfg$ssl_ca_cert,
    cert_file = cfg$cert_file, key_file = cfg$key_file,
    verify_ssl = cfg$verify_ssl, proxy = cfg$proxy,
    user_agent = cfg$user_agent, exec = cfg$exec,
    token_file = cfg$token_file, context_name = cfg$context_name,
    timeout = cfg$timeout, connect_timeout = cfg$connect_timeout,
    exec_cluster = cfg$exec_cluster,
    namespace = cfg$namespace, tls_server_name = cfg$tls_server_name,
    auth_provider = cfg$auth_provider, max_retries = cfg$max_retries
  )
}

config_from_list <- function(x) {
  extra <- c("exec_cluster", "auth_provider")
  # do.call() passes explicit NULLs through (timeout = NULL stays "no limit").
  cfg <- do.call(Configuration$new, x[setdiff(names(x), extra)])
  for (f in extra) if (!is.null(x[[f]])) cfg[[f]] <- x[[f]]
  cfg
}
