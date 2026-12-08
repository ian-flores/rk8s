#' Kubernetes API client
#'
#' Low-level transport used by every generated API class. Wraps [httr2::request()]
#' with authentication, TLS, serialization, and error translation. You rarely
#' call `call_api()` directly; instead, you pass an `ApiClient` into a typed
#' API class like [CoreV1Api] or [AppsV1Api], or a [DynamicClient].
#'
#' Mirrors `kubernetes.client.ApiClient` from the Python client and
#' `rest.RESTClient` from client-go.
#'
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' client <- ApiClient$new(load_kube_config(sample))
#' client$configuration$host
#' core <- CoreV1Api$new(client)
#' \dontrun{
#' # Needs a cluster to talk to:
#' core$list_pod_for_all_namespaces()
#' }
#' @export
ApiClient <- R6::R6Class(
  "ApiClient",
  public = list(
    #' @field configuration The attached [Configuration].
    configuration = NULL,
    #' @field default_headers Named list of headers added to every request.
    default_headers = NULL,

    #' @description Construct an ApiClient.
    #' @param configuration A [Configuration] (defaults to an empty one).
    #' @param default_headers Additional headers, as a named list.
    initialize = function(configuration = Configuration$new(),
                          default_headers = list()) {
      self$configuration <- configuration
      self$default_headers <- default_headers
    },

    #' @description Perform an HTTP call against the API server.
    #' @param resource_path Path portion of the URL (e.g. `"/api/v1/namespaces/{namespace}/pods"`).
    #' @param method HTTP method (GET, POST, PUT, PATCH, DELETE).
    #' @param path_params Named list of path params substituted into
    #'   `resource_path`.
    #' @param query_params Named list of query parameters.
    #' @param header_params Named list of headers (merged with defaults).
    #' @param body An R object (serialized as JSON) or a raw/character body.
    #' @param response_type Either `NULL` (return parsed JSON as a nested list),
    #'   `"raw"` (return raw bytes), `"text"` (return string), or the name of a
    #'   generated model class (return an instance, constructed via `$from_list`).
    #' @param content_type Content-Type to send (default application/json; use
    #'   `application/merge-patch+json`, `application/strategic-merge-patch+json`,
    #'   or `application/json-patch+json` for PATCH variants).
    #' @param accept Accept header (default application/json).
    #' @param stream If TRUE, return the raw [httr2::response] without reading
    #'   the body - used by [Watch] and log-streaming.
    call_api = function(resource_path, method = "GET",
                        path_params = list(), query_params = list(),
                        header_params = list(), body = NULL,
                        response_type = NULL,
                        content_type = "application/json",
                        accept = "application/json",
                        stream = FALSE) {
      req <- private$build_request(
        resource_path, method, path_params, query_params,
        header_params, body, content_type, accept
      )
      if (isTRUE(stream)) {
        return(req)
      }
      method <- toupper(method)
      policy <- retry_policy(method, content_type)
      resp <- private$perform(req, policy)
      if (httr2::resp_status(resp) == 401 && !is.null(self$configuration$exec)) {
        # Cached exec credentials may have been revoked or rotated early:
        # run the plugin again and retry once, as client-go does.
        self$configuration$refresh_credentials()
        req <- private$build_request(
          resource_path, method, path_params, query_params,
          header_params, body, content_type, accept
        )
        resp <- private$perform(req, policy)
      }
      if (identical(method, "DELETE") && httr2::resp_status(resp) == 404L &&
          isTRUE(attr(resp, "rk8s_maybe_applied"))) {
        # An earlier attempt's connection dropped after the request was
        # sent, so that attempt may have deleted the object; the retry then
        # finds it gone. Report the delete as done rather than "not found".
        return(list(
          kind = "Status", apiVersion = "v1", metadata = list(),
          status = "Success", code = 200L,
          message = paste0("deleted: the connection dropped before the API ",
                           "server answered, and on retry the object was ",
                           "already gone")))
      }
      if (httr2::resp_status(resp) >= 400) api_stop(resp, method = method)
      private$deserialize(resp, response_type)
    },

    #' @description Substitute `{name}` placeholders in a path template.
    #'   Each value is percent-encoded as one path segment, and a value that
    #'   is empty, `"."` or `".."`, or contains `"/"`, is an error, so it
    #'   cannot reach a different endpoint. The exceptions are `path` (the
    #'   path behind a `proxy` operation) and `logpath` (a node log file),
    #'   which may contain `"/"`: each of their segments is encoded and
    #'   checked for `"."` and `".."`, and the slashes are kept.
    #' @param path_template E.g. `"/api/v1/namespaces/{namespace}/pods/{name}"`.
    #' @param path_params Named list of replacements.
    select_path = function(path_template, path_params = list()) {
      for (nm in names(path_params)) {
        value <- path_params[[nm]]
        if (is.numeric(value)) value <- as.character(value)
        enc <- if (nm %in% MULTI_SEGMENT_PATH_PARAMS) path_segments(value, nm)
               else path_segment(value, nm)
        path_template <- gsub(paste0("\\{", nm, "\\}"), enc, path_template,
                              fixed = FALSE)
      }
      path_template
    }
  ),

  private = list(
    # Perform an ordinary (non-streaming) request with the configured
    # timeouts and the retry policy from retry_policy().
    perform = function(req, policy) {
      cfg <- self$configuration
      timeout <- cfg$timeout
      if (!is.null(timeout) && is.finite(timeout)) {
        req <- httr2::req_timeout(req, timeout)
      }
      ct <- cfg$connect_timeout
      if (!is.null(ct) && is.finite(ct)) {
        req <- httr2::req_options(req, connecttimeout_ms = max(1, round(ct * 1000)))
      }
      retries <- max(0L, as.integer(cfg$max_retries %||% 0L))
      attempt <- 0L
      # Did an earlier attempt fail in a way that may have reached the
      # server (the connection dropped after the request was sent)?
      maybe_applied <- FALSE
      repeat {
        attempt <- attempt + 1L
        out <- tryCatch(httr2::req_perform(req),
                        httr2_failure = function(e) e,
                        curl_error = function(e) e)
        if (inherits(out, "httr2_response")) {
          st <- httr2::resp_status(out)
          if (attempt <= retries && st %in% policy$statuses) {
            delay <- retry_after(out) %||% retry_backoff(attempt)
            log_retry(req, attempt, retries, delay, sprintf("HTTP %d", st))
            Sys.sleep(delay)
            next
          }
          if (maybe_applied) attr(out, "rk8s_maybe_applied") <- TRUE
          return(out)
        }
        curl_msg <- curl_message(out)
        timed_out <- is_timeout(out, curl_msg)
        if (attempt <= retries && policy$on_failure && !timed_out &&
            !is_tls_failure(curl_msg)) {
          delay <- retry_backoff(attempt)
          if (!is_connect_failure(curl_msg)) maybe_applied <- TRUE
          log_retry(req, attempt, retries, delay, curl_msg)
          Sys.sleep(delay)
          next
        }
        connection_stop(cfg$host, curl_msg, timed_out, req)
      }
    },

    build_request = function(resource_path, method, path_params, query_params,
                             header_params, body, content_type, accept) {
      cfg <- self$configuration
      if (is.null(cfg$host) || !nzchar(cfg$host)) {
        config_error("Configuration$host is not set: load a kubeconfig with ",
                     "load_kube_config() or set `host`.")
      }

      host <- sub("/$", "", cfg$host)
      connect_to <- NULL
      if (!is.null(cfg$tls_server_name) && nzchar(cfg$tls_server_name)) {
        # Address the server by its TLS name (for SNI and certificate
        # verification) while connecting to the real host:port.
        u <- httr2::url_parse(host)
        port <- u$port %||% if (identical(u$scheme, "http")) 80L else 443L
        connect_to <- sprintf("%s:%s:%s:%s", cfg$tls_server_name, port,
                              u$hostname, port)
        u$hostname <- cfg$tls_server_name
        host <- sub("/$", "", httr2::url_build(u))
      }
      url <- paste0(host, self$select_path(resource_path, path_params))
      req <- httr2::request(url)
      req <- httr2::req_method(req, toupper(method))
      req <- httr2::req_user_agent(req, cfg$user_agent)

      # Query parameters: drop NULL, repeat named vector entries for arrays.
      q <- drop_nulls(query_params)
      if (length(q) > 0) {
        req <- do.call(httr2::req_url_query, c(list(req), q, list(.multi = "explode")))
      }

      # Auth: bearer token, then basic auth, then client cert via options.
      headers <- c(self$default_headers, header_params)
      tok <- cfg$bearer_token()
      if (!is.null(tok) && nzchar(tok)) {
        headers[["Authorization"]] <- paste("Bearer", tok)
      } else if (!is.null(cfg$username)) {
        req <- httr2::req_auth_basic(req, cfg$username, cfg$password %||% "")
      }
      # The spec says the log endpoints produce text/plain, but the API server
      # answers a bare `Accept: text/plain` with 406 (it negotiates only
      # JSON/YAML/protobuf) while still returning text for `*/*`. Offer the
      # wildcard as a fallback, as kubectl does.
      if (identical(accept, "text/plain")) accept <- "text/plain, */*"
      if (!is.null(accept)) headers[["Accept"]] <- accept

      # TLS configuration.
      opts <- list()
      if (!isTRUE(cfg$verify_ssl)) {
        opts$ssl_verifypeer <- 0L
        opts$ssl_verifyhost <- 0L
      }
      if (!is.null(cfg$ssl_ca_cert)) opts$cainfo <- cfg$ssl_ca_cert
      cc <- cfg$client_cert()
      opts <- c(opts, client_cert_options(cc$cert_file, cc$key_file))
      if (curl_uses_schannel() && isTRUE(cfg$verify_ssl)) {
        opts$ssl_options <- CURLSSLOPT_REVOKE_BEST_EFFORT
      }
      if (!is.null(cfg$proxy))       opts$proxy   <- cfg$proxy
      if (!is.null(connect_to))      opts$connect_to <- connect_to
      if (length(opts) > 0) req <- do.call(httr2::req_options, c(list(req), opts))

      # Body serialization. The OpenAPI spec lists `*/*` as the accepted type
      # for most writes; the API server rejects that literal Content-Type
      # (415), so send JSON instead, as the Python client does.
      if (is.null(content_type) || !nzchar(content_type) ||
          grepl("*", content_type, fixed = TRUE)) {
        content_type <- "application/json"
      }
      if (!is.null(body)) {
        if (is.character(body) || is.raw(body)) {
          req <- httr2::req_body_raw(req, body, type = content_type)
        } else {
          # auto_unbox: a length-1 atomic vector becomes a JSON scalar. Lists
          # (and I()-wrapped vectors) always become arrays, so manifests keep
          # one-element arrays by using list()/I() (YAML sequences are read
          # as lists; see yaml_load_k8s()).
          json <- jsonlite::toJSON(body, auto_unbox = TRUE, null = "null",
                                    na = "null", digits = NA)
          req <- httr2::req_body_raw(req, as.character(json), type = content_type)
        }
      }

      if (length(headers) > 0) {
        req <- do.call(httr2::req_headers, c(list(req), headers))
      }
      req <- httr2::req_error(req, is_error = function(resp) FALSE)
      req
    },

    deserialize = function(resp, response_type) {
      if (identical(response_type, "raw")) return(httr2::resp_body_raw(resp))
      if (identical(response_type, "text")) return(httr2::resp_body_string(resp))
      body <- tryCatch(httr2::resp_body_string(resp), error = function(e) "")
      if (!nzchar(body)) return(NULL)
      # Untyped operations (pod logs, proxy, ...) may return text; only parse
      # JSON responses.
      if (is.null(response_type)) {
        ct <- httr2::resp_content_type(resp)
        if (!is.na(ct) && nzchar(ct) && !grepl("json", ct, fixed = TRUE)) {
          return(body)
        }
      }
      parsed <- jsonlite::fromJSON(body, simplifyVector = FALSE)
      if (is.null(response_type)) return(parsed)

      # response_type is the name of a generated R6 model class exported by the
      # package; construct from list via its from_list() static helper.
      cls <- tryCatch(get(response_type, envir = asNamespace("rk8s")),
                       error = function(e) NULL)
      if (is.null(cls) || !inherits(cls, "R6ClassGenerator")) return(parsed)
      cls$from_list(parsed)
    }
  )
)

drop_nulls <- function(x) x[!vapply(x, is.null, logical(1))]

# Which outcomes may be retried for a request. A 429 means the server did not
# act on the request, but a POST (or a non-apply PATCH) that is retried after
# a dropped connection, or behind a proxy that answers 429 itself, could be
# applied twice, so only requests that are safe to repeat are retried.
# 5xx is retried only for reads: a write may have been applied.
retry_policy <- function(method, content_type = NULL) {
  method <- toupper(method)
  read <- method %in% c("GET", "HEAD")
  apply_patch <- identical(method, "PATCH") &&
    grepl("apply-patch", content_type %||% "", fixed = TRUE)
  safe <- read || method %in% c("PUT", "DELETE") || apply_patch
  list(
    statuses = as.integer(c(if (safe) 429L, if (read) c(500L, 502L, 503L, 504L))),
    on_failure = safe
  )
}

retry_backoff <- function(attempt) {
  min(30, 0.25 * 2^attempt) * stats::runif(1, 0.5, 1)
}

# Seconds from a numeric Retry-After header (capped at 60), or NULL.
retry_after <- function(resp) {
  h <- httr2::resp_header(resp, "Retry-After")
  if (is.null(h)) return(NULL)
  v <- suppressWarnings(as.numeric(h))
  if (is.na(v) || v < 0) return(NULL)
  min(v, 60)
}

log_retry <- function(req, attempt, retries, delay, reason) {
  if (!isTRUE(getOption("rk8s.verbose", FALSE))) return(invisible())
  path <- tryCatch(httr2::url_parse(req$url)$path, error = function(e) req$url)
  message(sprintf("rk8s: retry %d/%d for %s %s in %.2fs (%s)",
                  attempt, retries, req$method %||% "GET", path, delay, reason))
  invisible()
}

curl_message <- function(e) {
  msgs <- character()
  while (!is.null(e)) {
    m <- tryCatch(conditionMessage(e), error = function(x) "")
    if (nzchar(m)) msgs <- c(msgs, m)
    e <- e$parent
  }
  # httr2 wraps the libcurl error; the innermost message is the useful one.
  if (length(msgs)) msgs[length(msgs)] else "unknown error"
}

is_timeout <- function(e, msg) {
  while (!is.null(e)) {
    if (inherits(e, "curl_error_operation_timedout")) return(TRUE)
    e <- e$parent
  }
  grepl("timed? ?out|Timeout was reached", msg, ignore.case = TRUE)
}

# A failure before the request could be sent (no connection was made), as
# opposed to one that may have happened after the server got the request.
is_connect_failure <- function(msg) {
  grepl("Could not resolve|Couldn't resolve|Failed to connect|Connection refused|Could not connect",
        msg %||% "", ignore.case = TRUE)
}

# Certificate and TLS handshake failures don't go away on retry.
is_tls_failure <- function(msg) {
  grepl("SSL|TLS|certificate|cert |handshake", msg %||% "", ignore.case = TRUE)
}

connection_stop <- function(host, curl_msg, timed_out = FALSE, req = NULL,
                            schannel = curl_uses_schannel()) {
  what <- if (timed_out) "Timed out talking to" else "Could not connect to"
  hint <- if (schannel && is_schannel_untrusted(curl_msg)) schannel_ca_hint()
  rk8s_abort(
    paste0(sprintf("%s the Kubernetes API server at %s: %s", what, host,
                   curl_msg), hint),
    "rk8s_connection_error",
    host = host, curl_message = curl_msg, timed_out = timed_out
  )
}

# ---- Schannel (curl's TLS backend on Windows) --------------------------------

# Schannel differs from OpenSSL in three ways that matter for Kubernetes.
# It ignores CURLOPT_CAINFO and trusts only the Windows certificate store, so
# a cluster CA from the kubeconfig is not used: connections fail with
# SEC_E_UNTRUSTED_ROOT unless the CA is in the store or curl uses OpenSSL
# (CURL_SSL_BACKEND=openssl, read when curl loads, so it cannot be switched
# from here); connection errors then say so. It cannot use PEM client
# certificates (and a PKCS#12 conversion lands the key in a legacy provider
# that cannot sign a TLS 1.2 or 1.3 handshake), so client-certificate auth is
# refused up front with the same fix. And it fails a handshake when it cannot
# check revocation, which is always the case for cluster certificates (they
# carry no CRL or OCSP endpoints). kubectl does no revocation checks, so on
# Schannel rk8s checks revocation on a best-effort basis only: a certificate
# that is known to be revoked is still refused.
CURLSSLOPT_REVOKE_BEST_EFFORT <- 8L

curl_uses_schannel <- function(ssl_version = curl::curl_version()$ssl_version) {
  # Multi-SSL builds list inactive backends in parentheses.
  grepl("schannel", gsub("\\([^)]*\\)", "", ssl_version), ignore.case = TRUE)
}

is_schannel_untrusted <- function(msg) {
  grepl("SEC_E_UNTRUSTED_ROOT|CERT_E_UNTRUSTEDROOT|issued by an authority that is not trusted",
        msg %||% "")
}

schannel_openssl_fix <- function() {
  paste0("add CURL_SSL_BACKEND=openssl to your .Renviron (for example with ",
         "usethis::edit_r_environ()) and restart R")
}

schannel_ca_hint <- function() {
  paste0(
    "\ncurl is using Windows' Schannel TLS, which ignores the cluster CA ",
    "from the kubeconfig and trusts only the Windows certificate store. ",
    "Either ", schannel_openssl_fix(), ", or import the cluster CA ",
    "into the Windows certificate store.")
}

client_cert_options <- function(cert_file, key_file,
                                schannel = curl_uses_schannel()) {
  if (is.null(cert_file)) return(list())
  if (schannel) {
    rk8s_abort(paste0(
      "This kubeconfig user authenticates with a client certificate, which ",
      "curl cannot use with Windows' Schannel TLS. To fix it, ",
      schannel_openssl_fix(), "."), "rk8s_config_error")
  }
  drop_nulls(list(sslcert = cert_file, sslkey = key_file))
}
