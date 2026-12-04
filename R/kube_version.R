#' Kubernetes versions of the cluster and of rk8s
#'
#' Asks the API server for its version (`GET /version`, what
#' `kubectl version` shows as "Server Version") and reports it next to the
#' Kubernetes release rk8s's generated classes come from.
#'
#' The two don't need to match. The verbs ([kube_get()], [kube_apply()] and
#' the rest) and [DynamicClient] find resources through the cluster's
#' discovery API, so they reach everything the cluster serves, including
#' API groups added after the release rk8s was generated from. The generated
#' classes (`CoreV1Api`, `V1Pod` and so on) only know the fields of that
#' release; fields a newer cluster adds are kept when an object is read
#' with `$from_list()` and written back with `$to_list()`, but they aren't
#' named members of the class.
#'
#' @param k A `Kube` session from [kube()].
#' @return An `rk8s_version` list with `server` (the server's `gitVersion`,
#'   such as `"v1.37.0"` or `"v1.33.5-eks-1234"`), `server_release` (the
#'   release as a [numeric_version()], `1.37`, or `NULL` if it can't be read),
#'   `generated` (the release of the generated classes, such as `"1.31"`)
#'   and `platform`.
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_version(k)
#' kube_version(k)$server_release >= "1.33"
#' }
#' @export
kube_version <- function(k) {
  if (!inherits(k, "Kube")) {
    stop("`k` must be a Kube session from kube().", call. = FALSE)
  }
  v <- k$client$call_api("/version", method = "GET")
  new_rk8s_version(v$gitVersion %||% NA_character_, v$platform %||% NA_character_)
}

new_rk8s_version <- function(git_version, platform = NA_character_,
                             generated = K8S_SPEC_VERSION) {
  structure(
    list(server = git_version,
         server_release = minor_release(git_version),
         generated = generated,
         platform = platform),
    class = "rk8s_version")
}

# "v1.33.5-eks-1234" -> numeric_version("1.33"); NULL if it isn't one.
minor_release <- function(x) {
  if (!is.character(x) || length(x) != 1L || is.na(x)) return(NULL)
  m <- regmatches(x, regexec("^v?([0-9]+)\\.([0-9]+)", x))[[1]]
  if (length(m) != 3L) return(NULL)
  numeric_version(paste(m[2], m[3], sep = "."))
}

#' @export
format.rk8s_version <- function(x, ...) {
  gen <- minor_release(x$generated)
  srv <- x$server_release
  out <- c("<Kubernetes versions>",
           paste0("  server:    ", x$server %||% "-"),
           paste0("  generated: ", x$generated, " (typed classes such as V1Pod)"))
  same_major <- !is.null(srv) && !is.null(gen) &&
    unlist(srv)[1] == unlist(gen)[1]
  n <- if (same_major) unlist(srv)[2] - unlist(gen)[2] else 0L
  if (n > 0) {
    out <- c(out, paste0(
      "  The cluster is ", n, " release", if (n > 1) "s", " newer than the ",
      "typed classes. The verbs reach\n  everything it serves; typed classes ",
      "lack its newest fields as members."))
  }
  out
}

#' @export
print.rk8s_version <- function(x, ...) {
  cat(format(x), sep = "\n")
  invisible(x)
}
