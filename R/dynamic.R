#' Dynamic (untyped) Kubernetes client
#'
#' Discovers the API surface at runtime (GVR -> REST path) via `/api` and
#' `/apis/*` discovery endpoints and exposes CRUD for any resource, including
#' CustomResourceDefinitions. Mirrors `kubernetes.dynamic.DynamicClient` in the
#' Python client and `dynamic.Interface` in client-go.
#'
#' Discovery is cached on first access; call `$invalidate_cache()` after
#' installing a CRD.
#'
#' `$resource()` returns a `DynamicResource` with these methods:
#' * `list(namespace = NULL, label_selector, field_selector, ..., page_size)`:
#'   every page of the collection, combined. `namespace = NULL` lists across
#'   all namespaces. Each item has `apiVersion` and `kind` filled in.
#' * `get(name, namespace)`, `create(body, namespace)`,
#'   `replace(name, body, namespace)`, `patch(name, body, namespace,
#'   patch_type)`, `delete(name, namespace, body)`: single-object calls. On a
#'   namespaced resource a `NULL` namespace falls back to the resource's
#'   `default_namespace` field (set by [kube()] sessions to the session
#'   namespace) and otherwise is an error.
#' * `watch(namespace = NULL, callback, ...)`: a [Watch]; `NULL` watches all
#'   namespaces.
#'
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' client <- new_client_from_config(sample)
#' dc <- DynamicClient$new(client)
#'
#' \dontrun{
#' # Resources are looked up through API discovery, which needs a cluster.
#' # Built-in:
#' pods <- dc$resource("v1", "Pod")
#' pods$list(namespace = "kube-system")
#'
#' # CustomResource:
#' foos <- dc$resource("example.com/v1", "Foo")
#' foos$get("my-foo", namespace = "default")
#'
#' # By name, the way kubectl resolves them:
#' dc$resolve("deploy")
#' }
#' @export
DynamicClient <- R6::R6Class(
  "DynamicClient",
  public = list(
    #' @field client The underlying [ApiClient].
    client = NULL,

    #' @description
    #' @param client An [ApiClient].
    initialize = function(client) {
      self$client <- client
    },

    #' @description Look up a resource by apiVersion+kind. Returns a
    #'   `DynamicResource` object with `get/list/create/patch/replace/delete`
    #'   methods.
    #' @param api_version E.g. "v1", "apps/v1", "example.com/v1".
    #' @param kind E.g. "Pod", "Deployment", "MyCustomResource". Matched
    #'   exactly first, then case-insensitively against the kind and the
    #'   plural name.
    resource = function(api_version, kind) {
      info <- private$discover(api_version, kind)
      DynamicResource$new(self$client, info)
    },

    #' @description Every resource the server offers, at each API group's
    #'   preferred version (what `kubectl api-resources` shows). Subresources
    #'   such as `pods/log` are left out.
    #' @param refresh If `TRUE`, re-run discovery instead of using the cache.
    #' @return A list of entries with `name`, `singular_name`, `short_names`,
    #'   `kind`, `group`, `version`, `api_version`, `namespaced`, `verbs`.
    api_resources = function(refresh = FALSE) {
      if (isTRUE(refresh)) self$invalidate_cache()
      if (!is.null(private$.all)) return(private$.all)
      gvs <- character()
      core <- tryCatch(self$client$call_api("/api", method = "GET"),
                       error = function(e) NULL)
      gvs <- c(gvs, unlist(core$versions %||% list("v1")))
      groups <- self$client$call_api("/apis", method = "GET")
      for (g in groups$groups %||% list()) {
        pv <- g$preferredVersion$groupVersion %||% g$versions[[1]]$groupVersion
        if (!is.null(pv)) gvs <- c(gvs, pv)
      }
      out <- list()
      for (gv in gvs) {
        # An aggregated API that is down (503) must not break discovery of
        # everything else.
        doc <- tryCatch(private$gv_doc(gv), error = function(e) NULL)
        if (is.null(doc)) next
        parts <- split_gv(gv)
        for (r in doc$resources %||% list()) {
          if (grepl("/", r$name, fixed = TRUE)) next
          out[[length(out) + 1L]] <- list(
            name = r$name,
            singular_name = if (nzchar(r$singularName %||% ""))
              r$singularName else tolower(r$kind),
            short_names = unlist(r$shortNames %||% list()) %||% character(),
            kind = r$kind,
            group = parts$group,
            version = parts$version,
            api_version = gv,
            namespaced = isTRUE(r$namespaced),
            verbs = unlist(r$verbs %||% list()) %||% character()
          )
        }
      }
      private$.all <- out
      out
    },

    #' @description Resolve a name the way `kubectl` does: plural
    #'   (`"deployments"`), singular (`"deployment"`), short name
    #'   (`"deploy"`), kind (`"Deployment"`), or any of those qualified by
    #'   group (`"deployments.apps"`). Matching is case-insensitive and uses
    #'   discovery. Signals an `rk8s_unknown_resource` error with close
    #'   matches when nothing matches.
    #' @param name The name to resolve.
    #' @return `list(apiVersion, kind)`.
    resolve = function(name) {
      key <- tolower(trimws(as.character(name)))
      all <- self$api_resources()
      hit <- find_resource(all, key)
      if (is.null(hit)) {
        # A CRD installed after the first lookup: refresh once.
        all <- self$api_resources(refresh = TRUE)
        hit <- find_resource(all, key)
      }
      if (is.null(hit)) {
        cands <- unique(unlist(lapply(all, function(r)
          c(r$name, r$singular_name, r$short_names))))
        unknown_resource_stop(name, suggest_names(key, cands))
      }
      list(apiVersion = hit$api_version, kind = hit$kind)
    },

    #' @description Invalidate the discovery cache.
    invalidate_cache = function() {
      private$.discovery <- list()
      private$.all <- NULL
      invisible(self)
    }
  ),

  private = list(
    .discovery = list(),
    .all = NULL,

    gv_doc = function(api_version) {
      doc <- private$.discovery[[api_version]]
      if (is.null(doc)) {
        doc <- self$client$call_api(gv_base_path(api_version), method = "GET")
        private$.discovery[[api_version]] <- doc
      }
      doc
    },

    discover = function(api_version, kind) {
      doc <- tryCatch(private$gv_doc(api_version), rk8s_api_error = function(e) {
        status <- e$status %||% e$exception$status
        if (identical(as.integer(status), 404L)) {
          unknown_resource_stop(
            paste0(api_version, ":", kind), character(),
            sprintf(paste0("API version '%s' is not served by this cluster. ",
                           "Check the group/version (CRD not installed or ",
                           "not yet Established?)."), api_version),
            class = "rk8s_not_found")
        }
        stop(e)
      })
      mains <- Filter(function(r) !grepl("/", r$name, fixed = TRUE),
                      doc$resources %||% list())
      res <- NULL
      for (r in mains) if (identical(r$kind, kind)) { res <- r; break }
      if (is.null(res)) {
        k <- tolower(kind)
        for (r in mains) {
          if (tolower(r$kind) == k || r$name == k ||
              identical(r$singularName, k)) { res <- r; break }
        }
      }
      if (is.null(res)) {
        unknown_resource_stop(
          paste0(api_version, ":", kind),
          suggest_names(tolower(kind),
                        vapply(mains, function(r) r$kind, ""),
                        transform = tolower),
          sprintf("Kind '%s' is not served at %s.", kind, api_version))
      }
      subs <- vapply(doc$resources %||% list(), function(r) r$name, "")
      subs <- sub(paste0("^", res$name, "/"), "",
                  subs[startsWith(subs, paste0(res$name, "/"))])
      list(
        api_version = api_version,
        kind = res$kind,
        name = res$name,
        namespaced = isTRUE(res$namespaced),
        verbs = res$verbs %||% list(),
        subresources = subs,
        base_path = gv_base_path(api_version)
      )
    }
  )
)

# Not exported; obtained via DynamicClient$resource(). Documented in
# ?DynamicClient.
DynamicResource <- R6::R6Class(
  "DynamicResource",
  public = list(
    client = NULL,
    info = NULL,
    # Namespace used by single-object calls on a namespaced resource when
    # none is given. kube() sessions set this to the session namespace.
    default_namespace = NULL,

    initialize = function(client, info, default_namespace = NULL) {
      self$client <- client
      self$info <- info
      self$default_namespace <- default_namespace
    },

    # Fetches every page (`limit`/`continue`, `page_size` items at a time)
    # and returns one combined list. Pass `limit` yourself to get a single
    # page back, including `metadata$continue`. `namespace = NULL` lists
    # across all namespaces.
    list = function(namespace = NULL, label_selector = NULL,
                     field_selector = NULL, ..., page_size = 500L) {
      path <- private$collection_path(namespace)
      q <- drop_nulls(list(labelSelector = selector_string(label_selector),
                            fieldSelector = selector_string(field_selector), ...))
      if (!is.null(q$limit) || is.null(page_size)) {
        return(private$fill_items(
          self$client$call_api(path, "GET", query_params = q)))
      }
      items <- list()
      cont <- NULL
      repeat {
        q$limit <- as.integer(page_size)
        q[["continue"]] <- cont
        page <- self$client$call_api(path, "GET", query_params = drop_nulls(q))
        items <- c(items, page$items %||% list())
        cont <- page$metadata[["continue"]]
        if (is.null(cont) || !nzchar(cont)) break
      }
      page$items <- items
      page$metadata[["continue"]] <- NULL
      page$metadata$remainingItemCount <- NULL
      private$fill_items(page)
    },

    get = function(name, namespace = NULL) {
      self$client$call_api(private$item_path(name, namespace), "GET")
    },

    create = function(body, namespace = NULL) {
      ns <- namespace %||% body$metadata$namespace
      self$client$call_api(private$collection_path(private$ns_for(ns)), "POST",
                           body = body)
    },

    replace = function(name, body, namespace = NULL) {
      self$client$call_api(private$item_path(name, namespace), "PUT",
                           body = body)
    },

    patch = function(name, body, namespace = NULL,
                      patch_type = "application/merge-patch+json") {
      self$client$call_api(private$item_path(name, namespace), "PATCH",
                           body = body, content_type = patch_type)
    },

    delete = function(name, namespace = NULL, body = NULL) {
      self$client$call_api(private$item_path(name, namespace), "DELETE",
                           body = body)
    },

    # `namespace = NULL` watches all namespaces.
    watch = function(namespace = NULL, callback, resource_version = NULL,
                      timeout_seconds = NULL, label_selector = NULL,
                      field_selector = NULL, on_error = c("stop", "warn")) {
      w <- Watch$new()
      q <- drop_nulls(list(labelSelector = selector_string(label_selector),
                            fieldSelector = selector_string(field_selector)))
      w$stream(self$client,
               resource_path = private$collection_path(namespace),
               query_params = q,
               callback = callback,
               timeout_seconds = timeout_seconds,
               resource_version = resource_version,
               on_error = match.arg(on_error))
      w
    }
  ),

  private = list(
    # NULL namespace = every namespace (cluster-wide collection path).
    collection_path = function(namespace) {
      if (isTRUE(self$info$namespaced) && !is.null(namespace)) {
        sprintf("%s/namespaces/%s/%s", self$info$base_path,
                path_segment(namespace, "namespace"), self$info$name)
      } else {
        sprintf("%s/%s", self$info$base_path, self$info$name)
      }
    },
    ns_for = function(namespace) {
      if (!isTRUE(self$info$namespaced)) return(NULL)
      ns <- namespace %||% self$default_namespace
      if (is.null(ns) || !nzchar(ns)) {
        rk8s_stop(sprintf(
          "%s is namespaced: pass `namespace` (NULL only means all namespaces for list and watch).",
          self$info$name), class = "rk8s_namespace_required")
      }
      ns
    },
    item_path = function(name, namespace) {
      if (is.null(name) || !nzchar(name)) {
        rk8s_stop("A resource name is required.")
      }
      paste0(private$collection_path(private$ns_for(namespace)), "/",
             path_segment(name))
    },
    # The API server leaves apiVersion and kind off list items; put them back
    # so items can be passed to kube_patch_status(), set_owner(), etc.
    fill_items = function(page) {
      if (is.list(page) && length(page$items)) {
        page$items <- lapply(page$items, function(it) {
          if (is.null(it$apiVersion)) it$apiVersion <- self$info$api_version
          if (is.null(it$kind)) it$kind <- self$info$kind
          it
        })
      }
      page
    }
  )
)

# --- internal helpers ----------------------------------------------------------

gv_base_path <- function(api_version) {
  if (identical(api_version, "v1")) "/api/v1" else paste0("/apis/", api_version)
}

split_gv <- function(gv) {
  if (grepl("/", gv, fixed = TRUE)) {
    p <- strsplit(gv, "/", fixed = TRUE)[[1]]
    list(group = p[1], version = p[2])
  } else {
    list(group = "", version = gv)
  }
}

# First discovery entry matching `key` (lower case): plural, singular, short
# name, kind, or "<any of those>.<group>". Discovery order is the server's
# group priority order, so core and built-in groups win ties like kubectl.
find_resource <- function(all, key) {
  names_of <- function(r) c(r$name, r$singular_name, r$short_names, tolower(r$kind))
  for (r in all) if (key %in% names_of(r)) return(r)
  if (grepl(".", key, fixed = TRUE)) {
    nm <- sub("\\..*$", "", key)
    grp <- sub("^[^.]*\\.", "", key)
    for (r in all) {
      if (identical(tolower(r$group), grp) && nm %in% names_of(r)) return(r)
    }
    # "deployments.v1.apps"
    if (grepl("^[^.]+\\.[^.]+\\.", key)) {
      ver <- sub("\\..*$", "", grp)
      grp2 <- sub("^[^.]*\\.", "", grp)
      for (r in all) {
        if (identical(tolower(r$group), grp2) && identical(r$version, ver) &&
            nm %in% names_of(r)) return(r)
      }
    }
  }
  NULL
}

# Up to three candidates closest to `key` by edit distance (at most 3 edits,
# or a prefix match).
suggest_names <- function(key, candidates, transform = identity) {
  candidates <- unique(candidates[nzchar(candidates)])
  if (!length(candidates)) return(character())
  d <- as.vector(utils::adist(key, transform(candidates)))
  pre <- startsWith(transform(candidates), key) & nchar(key) >= 2
  keep <- d <= 3 | pre
  if (!any(keep)) return(character())
  ord <- order(ifelse(pre, 0, d)[keep])
  utils::head(candidates[keep][ord], 3)
}

unknown_resource_stop <- function(ref, suggestions = character(), detail = NULL,
                                  class = NULL) {
  msg <- detail %||% sprintf("Unknown resource '%s'.", ref)
  if (length(suggestions)) {
    msg <- paste0(msg, " Did you mean: ",
                  paste0("\"", suggestions, "\"", collapse = ", "), "?")
  } else {
    msg <- paste0(msg, " See kube_resources(k) for what the cluster serves,",
                  " or pass \"group/version:Kind\".")
  }
  rk8s_stop(msg, class = c("rk8s_unknown_resource", class),
            ref = ref, suggestions = suggestions)
}

# Base-R condition helper (see the shared rk8s condition classes).
rk8s_stop <- function(message, class = NULL, ...) {
  rk8s_abort(message, class, ...)
}

# A label/field selector as the API wants it: "k=v,k2=v2". Accepts a string,
# a named character vector, or a named list.
selector_string <- function(x) {
  if (is.null(x)) return(NULL)
  if (is.list(x) || (is.character(x) && !is.null(names(x)))) {
    nms <- names(x)
    if (is.null(nms) || any(!nzchar(nms))) {
      rk8s_stop("A selector list must be named, e.g. list(app = \"web\").")
    }
    vals <- vapply(x, function(v) {
      if (length(v) != 1 || is.na(v)) {
        rk8s_stop("Each selector value must be a single non-NA value.")
      }
      if (is.logical(v)) tolower(as.character(v)) else as.character(v)
    }, "")
    return(paste0(nms, "=", vals, collapse = ","))
  }
  paste(as.character(x), collapse = ",")
}
