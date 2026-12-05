#' Kubernetes API exception
#'
#' Object describing a non-2xx response from the Kubernetes API. Carries the
#' HTTP status code, reason phrase, response headers, and parsed body (a
#' `metav1.Status` object when the server returned one).
#'
#' API calls (typed methods and `kube_*` verbs) raise `rk8s_api_error`
#' conditions with a more specific class per status (`rk8s_not_found`,
#' `rk8s_conflict`, ...); the condition's `$exception` field is an
#' `ApiException`. See [rk8s-conditions] for every class and its fields.
#'
#' @examples
#' # What a failed request carries:
#' e <- ApiException$new(
#'   status = 404L, reason = "Not Found",
#'   body = '{"kind": "Status", "reason": "NotFound", "message": "pod web not found"}'
#' )
#' e$status
#' e$status_obj$message
#'
#' \dontrun{
#' # Needs a cluster to talk to:
#' tryCatch(
#'   CoreV1Api$new(new_client_from_config())$read_namespaced_pod(
#'     name = "does-not-exist", namespace = "default"),
#'   rk8s_not_found = function(e) NULL,
#'   rk8s_api_error = function(e) {
#'     message("API error: ", e$status, " ", e$reason)
#'   }
#' )
#' }
#' @export
ApiException <- R6::R6Class(
  "ApiException",
  public = list(
    #' @field status Integer HTTP status code.
    status = NULL,
    #' @field reason HTTP reason phrase.
    reason = NULL,
    #' @field headers Named list of response headers.
    headers = NULL,
    #' @field body Raw response body (character).
    body = NULL,
    #' @field status_obj Parsed `metav1.Status`, or `NULL` if body wasn't JSON.
    status_obj = NULL,

    #' @description Construct an ApiException.
    #' @param status HTTP status code.
    #' @param reason HTTP reason phrase.
    #' @param headers Named list of headers.
    #' @param body Response body (character or raw).
    initialize = function(status = NA_integer_, reason = NA_character_,
                          headers = list(), body = "") {
      self$status <- as.integer(status)
      self$reason <- reason
      self$headers <- headers
      self$body <- if (is.raw(body)) rawToChar(body) else body
      self$status_obj <- tryCatch(
        jsonlite::fromJSON(self$body, simplifyVector = FALSE),
        error = function(e) NULL
      )
    },

    #' @description Render a human-readable message.
    format = function() {
      msg <- sprintf("Kubernetes API error (%s %s)", self$status, self$reason)
      if (!is.null(self$status_obj) && !is.null(self$status_obj$message)) {
        msg <- paste0(msg, ": ", self$status_obj$message)
      }
      msg
    }
  )
)

#' Conditions raised by rk8s
#'
#' Every error rk8s raises is a classed condition that inherits from
#' `rk8s_error`, so it can be caught selectively with [tryCatch()] or
#' [withCallingHandlers()] by class instead of by matching message text:
#'
#' \preformatted{
#' pod <- tryCatch(kube_get(k, "pod/web"), rk8s_not_found = function(e) NULL)
#' tryCatch(kube_apply(k, obj), rk8s_conflict = function(e) retry())
#' }
#'
#' @section HTTP errors:
#' Any non-2xx response from the API server (typed methods such as
#' [CoreV1Api], the [DynamicClient], `kube_*` verbs, and watches) raises a
#' condition with class
#' `c("rk8s_http_<code>", <specific>, "rk8s_api_error", "rk8s_error",
#' "error", "condition")`, where `<code>` is the status (e.g.
#' `rk8s_http_404`) and `<specific>` is one of:
#'
#' \describe{
#'   \item{`rk8s_unauthorized`}{401}
#'   \item{`rk8s_forbidden`}{403}
#'   \item{`rk8s_not_found`}{404}
#'   \item{`rk8s_conflict`}{409 (e.g. `AlreadyExists`, stale
#'     `resourceVersion`, server-side apply field conflicts)}
#'   \item{`rk8s_gone`}{410 (expired `resourceVersion` / continue token)}
#'   \item{`rk8s_invalid`}{422 (validation failed)}
#'   \item{`rk8s_too_many_requests`}{429}
#'   \item{`rk8s_server_error`}{any 5xx}
#' }
#'
#' Other 4xx statuses (400, 405, 406, 415, ...) carry only
#' `rk8s_http_<code>` and `rk8s_api_error`.
#'
#' Fields of an HTTP error condition `e`:
#' \describe{
#'   \item{`e$status`}{Integer HTTP status.}
#'   \item{`e$reason`}{The Kubernetes `Status` reason (e.g. `"NotFound"`,
#'     `"AlreadyExists"`) when the server sent one, otherwise the HTTP reason
#'     phrase.}
#'   \item{`e$message`}{Human-readable message, including the server's own
#'     message.}
#'   \item{`e$body`}{The parsed response body (usually a `metav1.Status` as
#'     a list), or the raw text if it was not JSON.}
#'   \item{`e$path`}{Request path, e.g. `"/api/v1/namespaces/default/pods/web"`.}
#'   \item{`e$method`}{HTTP method.}
#'   \item{`e$exception`}{The [ApiException] (kept for compatibility).}
#' }
#'
#' A 404 from an API discovery endpoint (`/apis/<group>/<version>`) means
#' the group/version is not served; its message says so and hints that a
#' CRD may not be installed or not yet `Established`.
#'
#' @section Other errors:
#' \describe{
#'   \item{`rk8s_connection_error`}{The API server could not be reached
#'     (connection refused, DNS failure, TLS failure, timeout). Fields:
#'     `host` and `curl_message` (the underlying libcurl message).
#'     Connection failures are retried only for idempotent requests; a
#'     timeout is never retried.}
#'   \item{`rk8s_config_error`}{The kubeconfig or in-cluster configuration is
#'     unusable: missing file, malformed YAML, unknown context (the message
#'     lists the available ones), missing cluster/user entry, OIDC
#'     auth-provider problems, or a `Configuration` without `host`. Field:
#'     `file` where known.}
#'   \item{`rk8s_exec_error`}{An `exec` credential plugin was not found,
#'     failed, or printed an invalid `ExecCredential`; or a command run with
#'     [kube_exec()] / [pod_exec()] could not start (for example the
#'     executable does not exist), the pod is not running, or the pod has
#'     several containers and none was chosen. Fields for
#'     exec: `status`, `stdout`, `stderr`.}
#'   \item{`rk8s_unknown_resource`}{A resource reference (e.g. a typo in
#'     `kube_get(k, "deploymnet")`) did not match anything the cluster
#'     serves. Fields: `ref`, `suggestions` (near matches).}
#' }
#' All of these also inherit `rk8s_error`. Errors from invalid R arguments
#' (wrong type, missing required argument) are ordinary `simpleError`s.
#'
#' @section Retries and timeouts:
#' Ordinary (non-streaming) requests time out after `Configuration$timeout`
#' seconds (default 30; connecting is capped at `connect_timeout`, default
#' 5). They are retried up to `max_retries` times with jittered exponential
#' backoff: GET/HEAD on 429, 500/502/503/504 and connection failures;
#' PUT, DELETE and server-side apply PATCH on 429 and connection failures;
#' POST and other PATCH requests never (a retry could create a duplicate).
#' Set `options(rk8s.verbose = TRUE)` to log each retry.
#'
#' @name rk8s-conditions
#' @aliases rk8s_error rk8s_api_error rk8s_not_found rk8s_forbidden
#'   rk8s_unauthorized rk8s_conflict rk8s_gone rk8s_invalid
#'   rk8s_too_many_requests rk8s_server_error rk8s_connection_error
#'   rk8s_config_error rk8s_exec_error rk8s_unknown_resource
#' @examples
#' # Catch one kind of error by its class:
#' tryCatch(
#'   load_kube_config("no-such-kubeconfig"),
#'   rk8s_config_error = function(e) message("config: ", conditionMessage(e))
#' )
#'
#' # Every rk8s error also has class rk8s_error:
#' e <- tryCatch(load_kube_config("no-such-kubeconfig"), rk8s_error = function(e) e)
#' class(e)
#'
#' \dontrun{
#' # Needs a cluster to talk to:
#' k <- kube()
#' pod <- tryCatch(kube_get(k, "pod/web"), rk8s_not_found = function(e) NULL)
#'
#' tryCatch(kube_get(k, "pods"), rk8s_error = function(e) {
#'   message("rk8s failed: ", conditionMessage(e))
#' })
#'
#' # Inspect an HTTP error
#' e <- tryCatch(kube_get(k, "pod/nope"), rk8s_api_error = function(e) e)
#' e$status; e$reason; e$path
#' }
NULL

# Build an rk8s condition. `class` is the most specific class(es) first;
# "rk8s_error", "error", "condition" are appended.
rk8s_condition <- function(message, class, ..., call = NULL) {
  structure(
    class = c(class, "rk8s_error", "error", "condition"),
    list(message = message, call = call, ...)
  )
}

rk8s_abort <- function(message, class, ..., call = NULL) {
  stop(rk8s_condition(message, class, ..., call = call))
}

config_error <- function(..., file = NULL) {
  rk8s_abort(paste0(...), "rk8s_config_error", file = file)
}

http_status_class <- function(status) {
  specific <- switch(as.character(status),
    "401" = "rk8s_unauthorized",
    "403" = "rk8s_forbidden",
    "404" = "rk8s_not_found",
    "409" = "rk8s_conflict",
    "410" = "rk8s_gone",
    "422" = "rk8s_invalid",
    "429" = "rk8s_too_many_requests",
    if (!is.na(status) && status >= 500 && status < 600) "rk8s_server_error"
  )
  c(paste0("rk8s_http_", status), specific, "rk8s_api_error")
}

# Discovery endpoints: /api, /api/v1, /apis, /apis/<group>, /apis/<group>/<v>.
discovery_group_version <- function(path) {
  path <- sub("/+$", "", path %||% "")
  if (grepl("^/apis/[^/]+/[^/]+$", path) || grepl("^/apis/[^/]+$", path)) {
    return(sub("^/apis/", "", path))
  }
  if (grepl("^/api/[^/]+$", path)) return(sub("^/api/", "", path))
  NULL
}

api_stop <- function(resp, method = NULL) {
  stop(api_condition(resp, method = method))
}

api_condition <- function(resp, method = NULL) {
  body <- tryCatch(httr2::resp_body_string(resp), error = function(e) "")
  err <- ApiException$new(
    status = httr2::resp_status(resp),
    reason = httr2::resp_status_desc(resp),
    headers = httr2::resp_headers(resp),
    body = body
  )
  path <- tryCatch(httr2::url_parse(httr2::resp_url(resp))$path,
                   error = function(e) NA_character_)
  method <- method %||% tryCatch(resp$method, error = function(e) NULL) %||%
    NA_character_
  so <- err$status_obj
  reason <- if (is.list(so) && is.character(so$reason) && length(so$reason) == 1)
    so$reason else err$reason
  msg <- err$format()
  gv <- if (identical(err$status, 404L)) discovery_group_version(path)
  if (!is.null(gv)) {
    msg <- sprintf(paste0(
      "API group/version '%s' is not served by this cluster (404 from %s). ",
      "CRD not installed or not yet Established?"), gv, path)
  } else if (!is.na(path)) {
    msg <- paste0(msg, " [", if (!is.na(method)) paste0(method, " "), path, "]")
  }
  rk8s_condition(
    msg, http_status_class(err$status),
    status = err$status, reason = reason,
    body = if (is.null(so)) err$body else so,
    path = path, method = method, exception = err
  )
}
