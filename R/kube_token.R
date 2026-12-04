#' A session that authenticates with a ServiceAccount token
#'
#' Mints a short-lived token for a ServiceAccount with the `TokenRequest` API
#' (`POST .../serviceaccounts/{name}/token`, the same call as
#' `kubectl create token`) and returns a new `Kube` session for the same
#' cluster (same server, CA and TLS settings) that sends that token instead
#' of the original credentials.
#'
#' The main use is exec and port-forward from a client-certificate kubeconfig
#' (the default for kind and minikube): the WebSocket transport can only send
#' a bearer token, so `kube_exec(kube(), ...)` fails there, while
#' `kube_exec(kube_token(kube(), "my-sa"), ...)` works. The token carries the
#' ServiceAccount's permissions, so it needs RBAC for what you do with it
#' (for example `create` on `pods/exec` or `pods/portforward`).
#'
#' The token is not renewed: once it expires (after `duration` seconds, or
#' earlier if the API server caps token lifetimes) call `kube_token()` again.
#'
#' @param k A `Kube` session from [kube()] whose credentials may create
#'   tokens for the ServiceAccount (`create` on `serviceaccounts/token`).
#' @param service_account ServiceAccount name.
#' @param namespace Namespace of the ServiceAccount (default: the session's
#'   namespace).
#' @param duration Requested token lifetime in seconds (default 3600; the
#'   API server's minimum is 600).
#' @return A new `Kube` session with the same default namespace and field
#'   manager as `k`.
#' @examples
#' \dontrun{
#' k <- kube()                      # e.g. kind: client-certificate auth
#' # once: kubectl create serviceaccount debugger
#' #       kubectl create rolebinding debugger --clusterrole=edit \
#' #         --serviceaccount=default:debugger
#' kt <- kube_token(k, "debugger", namespace = "default")
#' kube_exec(kt, "nginx-abc", c("nginx", "-v"))
#' }
#' @export
kube_token <- function(k, service_account, namespace = k$namespace,
                       duration = 3600) {
  if (!inherits(k, "Kube")) {
    stop("`k` must be a Kube session from kube().", call. = FALSE)
  }
  ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
  if (missing(service_account) || !ok(service_account)) {
    stop("`service_account` must be a ServiceAccount name.", call. = FALSE)
  }
  if (!ok(namespace)) {
    stop("`namespace` must be a single non-empty string.", call. = FALSE)
  }
  if (!is.numeric(duration) || length(duration) != 1L || is.na(duration) ||
        duration < 600) {
    stop("`duration` must be a number of seconds, at least 600.",
         call. = FALSE)
  }
  resp <- k$client$call_api(
    "/api/v1/namespaces/{namespace}/serviceaccounts/{name}/token",
    method = "POST",
    path_params = list(namespace = namespace, name = service_account),
    body = list(
      apiVersion = "authentication.k8s.io/v1",
      kind = "TokenRequest",
      spec = list(expirationSeconds = as.integer(duration))
    )
  )
  token <- resp$status$token
  if (is.null(token) || !nzchar(token)) {
    stop("TokenRequest for ServiceAccount ", namespace, "/", service_account,
         " returned no token.", call. = FALSE)
  }

  old <- k$client$configuration
  cfg <- Configuration$new(
    host = old$host,
    api_key = list(authorization = paste("Bearer", token)),
    ssl_ca_cert = old$ssl_ca_cert,
    verify_ssl = old$verify_ssl,
    proxy = old$proxy,
    user_agent = old$user_agent,
    context_name = old$context_name,
    timeout = old$timeout,
    connect_timeout = old$connect_timeout
  )
  cfg$namespace <- old$namespace
  cfg$tls_server_name <- old$tls_server_name
  cfg$max_retries <- old$max_retries
  kube(client = ApiClient$new(cfg), namespace = k$namespace,
       field_manager = k$field_manager)
}
