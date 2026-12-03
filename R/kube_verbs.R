#' Get one or many Kubernetes resources
#'
#' If `name` is given (or embedded in `ref` as `"kind/name"`), returns a
#' single object. Otherwise lists the collection, fetching every page
#' (`limit`/`continue`) so large collections come back whole; [kube_list()]
#' pages the same way.
#'
#' @param k A [Kube] session.
#' @param ref Resource reference: a resource name (`"pods"`, `"po"`,
#'   `"deployments.apps"`, a CRD plural), `"kind/name"`, or explicit
#'   `"apiVersion:Kind"` / `"apiVersion:Kind/name"` / `c(apiVersion, Kind)`.
#'   See [kube()].
#' @param name Optional resource name (overrides any name in `ref`).
#' @param namespace Namespace (defaults to `k$namespace`). For a collection,
#'   `NULL` lists across all namespaces; for a single object, `NULL` uses
#'   `k$namespace`. Ignored for cluster-scoped resources.
#' @param label_selector,field_selector Optional selectors for list calls:
#'   a string (`"app=web,tier!=db"`), a named character vector, or a named
#'   list (`list(app = "web")`, sent as `app=web`).
#' @param ... Extra query parameters passed through to the API.
#' @param missing_ok If `TRUE`, fetching a single object that does not exist
#'   returns `NULL` instead of raising a not-found error.
#' @return One object (class `rk8s_object`) when fetching by name; otherwise
#'   the `*List` envelope (class `rk8s_list`) whose `items` each carry
#'   `apiVersion` and `kind`. Use [as.data.frame()] on a list for a table
#'   (namespace, name, kind, age, status); for a tibble, call
#'   `tibble::as_tibble(as.data.frame(x))`.
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_get(k, "pods", namespace = "default")
#' kube_get(k, "pods", namespace = NULL)          # all namespaces
#' kube_get(k, "pods", label_selector = list(app = "web"))
#' kube_get(k, "pod", "nginx-abc", namespace = "default")
#' kube_get(k, "deployment/nginx", namespace = "default")
#' kube_get(k, "apps/v1:Deployment/nginx", namespace = "default")
#' kube_get(k, "configmap/maybe", missing_ok = TRUE)   # NULL if absent
#' }
#' @export
kube_get <- function(k, ref, name = NULL, namespace = k$namespace,
                      label_selector = NULL, field_selector = NULL, ...,
                      missing_ok = FALSE) {
  rn <- k$resource_and_name(ref)
  res <- rn$resource
  nm  <- name %||% rn$name
  if (!is.null(nm)) {
    out <- tryCatch(
      res$get(name = nm, namespace = namespace),
      rk8s_api_error = function(e) {
        if (isTRUE(missing_ok) && identical(http_status(e), 404L)) return(NULL)
        stop(e)
      })
    if (is.null(out)) return(NULL)
    return(as_rk8s_object(out))
  }
  out <- res$list(namespace = namespace,
                  label_selector = label_selector,
                  field_selector = field_selector, ...)
  structure(out, class = c("rk8s_list", "list"))
}

#' List a resource (always; never returns a single object)
#'
#' Convenience wrapper over [kube_get()] that ignores any embedded name in
#' `ref`. Like [kube_get()], it fetches every page of the collection.
#'
#' @inheritParams kube_get
#' @param namespace Namespace (defaults to `k$namespace`); `NULL` lists
#'   across all namespaces.
#' @return The `*List` envelope (class `rk8s_list`); each item carries
#'   `apiVersion` and `kind`.
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_list(k, "deployments")
#' as.data.frame(kube_list(k, "pods", namespace = NULL))
#' }
#' @export
kube_list <- function(k, ref, namespace = k$namespace,
                       label_selector = NULL, field_selector = NULL, ...) {
  rn <- k$resource_and_name(ref)
  out <- rn$resource$list(namespace = namespace,
                           label_selector = label_selector,
                           field_selector = field_selector, ...)
  structure(out, class = c("rk8s_list", "list"))
}

#' List the resources the cluster serves
#'
#' Like `kubectl api-resources`: one row per resource at its group's
#' preferred version, from API discovery. Any `name`, entry of
#' `short_names`, or `kind` can be used as a resource reference in the
#' `kube_*` verbs.
#'
#' @param k A [Kube] session.
#' @param refresh If `TRUE`, re-run discovery (e.g. after installing a CRD).
#' @return A data frame with columns `name`, `short_names` (comma-separated),
#'   `kind`, `group` (`""` for the core group), `version`, `namespaced`
#'   (logical), and `verbs` (comma-separated).
#' @examples
#' \dontrun{
#' k <- kube()
#' r <- kube_resources(k)
#' r[r$group == "apps", ]
#' }
#' @export
kube_resources <- function(k, refresh = FALSE) {
  all <- k$dynamic$api_resources(refresh = refresh)
  col <- function(f, type) vapply(all, f, type)
  data.frame(
    name = col(function(r) r$name, ""),
    short_names = col(function(r) paste(r$short_names, collapse = ","), ""),
    kind = col(function(r) r$kind, ""),
    group = col(function(r) r$group, ""),
    version = col(function(r) r$version, ""),
    namespaced = col(function(r) isTRUE(r$namespaced), logical(1)),
    verbs = col(function(r) paste(r$verbs, collapse = ","), ""),
    stringsAsFactors = FALSE
  )
}

#' Server-side apply a manifest
#'
#' Accepts a YAML/JSON file path, a YAML/JSON string, an R `list`, or a
#' generated model (e.g. `V1Deployment`). Sends a PATCH with
#' `Content-Type: application/apply-patch+yaml`, which is Kubernetes
#' "server-side apply". Multi-document YAML is supported.
#'
#' YAML sequences always stay arrays, so `command: ["sh"]` works. In a
#' manifest built in R, a length-one vector is sent as a scalar: write
#' fields that Kubernetes expects as arrays with `list()` or `I()`, e.g.
#' `command = list("sh")` or `command = I("sh")`. Vectors of length two or
#' more are always sent as arrays.
#'
#' For a `v1` ConfigMap or Secret, every `data` and `stringData` value is
#' converted to a string before sending (`TRUE` -> `"true"`, `3` -> `"3"`;
#' YAML 1.1 `yes`/`no` read as logicals become `"true"`/`"false"`). In YAML
#' manifests, values that look like numbers keep their text exactly (`1.10`
#' stays `"1.10"`, `0755` stays `"0755"`). An `NA` value is an error naming
#' the key.
#'
#' @param k A [Kube] session.
#' @param manifest Path, string, list, or model object.
#' @param namespace Default namespace for documents that don't specify one.
#' @param field_manager Field manager (defaults to `k$field_manager`).
#' @param force If `TRUE`, take ownership of fields another field manager
#'   owns (server-side apply `force`) instead of failing with a 409
#'   conflict. Your values win; the other manager loses those fields.
#' An object read with [kube_get()] can be changed and applied back: its
#' `metadata$managedFields` (which server-side apply refuses) are dropped.
#' Its `resourceVersion` is kept, so the apply fails with a 409 conflict if
#' the object changed in the meantime; remove it to apply regardless.
#'
#' @return Invisibly, the server's version of the object (class
#'   `rk8s_object`), or a list of them when the manifest has several
#'   documents.
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_apply(k, "deployment.yaml")
#' kube_apply(k, list(
#'   apiVersion = "v1", kind = "ConfigMap",
#'   metadata = list(name = "demo"),
#'   data = list(hello = "world", enabled = TRUE)
#' ))
#' }
#' @export
kube_apply <- function(k, manifest, namespace = k$namespace,
                        field_manager = k$field_manager, force = FALSE) {
  docs <- prepare_docs(manifest, "kube_apply")
  out <- lapply(docs, function(doc) {
    if (is.null(doc$metadata$name)) {
      stop("kube_apply: every document needs apiVersion, kind, and metadata.name",
           call. = FALSE)
    }
    res <- k$dynamic$resource(api_version = doc$apiVersion, kind = doc$kind)
    item_path <- object_path(k, res$info, doc$metadata$namespace %||% namespace,
                             doc$metadata$name)
    q <- list(fieldManager = field_manager)
    if (isTRUE(force)) q$force <- "true"
    resp <- tryCatch(
      k$client$call_api(
        resource_path = item_path,
        method = "PATCH",
        query_params = q,
        body = doc,
        content_type = "application/apply-patch+yaml",
        accept = "application/json"
      ),
      rk8s_api_error = function(e) {
        if (identical(http_status(e), 409L)) {
          e$message <- paste0(
            conditionMessage(e),
            "\nAnother field manager owns some of these fields. Re-run with ",
            "force = TRUE to take ownership of them: your values win and the ",
            "other manager loses those fields.")
        }
        stop(e)
      })
    as_rk8s_object(resp)
  })
  invisible(one_or_many(out))
}

#' Create a resource
#'
#' POSTs each document of a manifest to its collection. Fails with a 409
#' (`AlreadyExists`) error when the object exists; use [kube_apply()] to
#' create-or-update. A copy of an object read with [kube_get()] can be
#' created: its `metadata$managedFields`, `resourceVersion` and `uid` are
#' dropped.
#'
#' @inheritParams kube_apply
#' @return Invisibly, the created object (class `rk8s_object`), or a list of
#'   them when the manifest has several documents.
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_create(k, list(
#'   apiVersion = "v1", kind = "ConfigMap",
#'   metadata = list(name = "demo"), data = list(a = "1")
#' ))
#' }
#' @export
kube_create <- function(k, manifest, namespace = k$namespace) {
  docs <- prepare_docs(manifest, "kube_create")
  out <- lapply(docs, function(doc) {
    res <- k$dynamic$resource(api_version = doc$apiVersion, kind = doc$kind)
    path <- collection_path(res$info, if (isTRUE(res$info$namespaced))
      doc$metadata$namespace %||% namespace %||% k$namespace)
    resp <- tryCatch(
      k$client$call_api(path, method = "POST", body = doc),
      rk8s_api_error = function(e) {
        if (identical(http_status(e), 409L)) {
          e$message <- paste0(conditionMessage(e),
                              "\nUse kube_apply() to update an existing object.")
        }
        stop(e)
      })
    as_rk8s_object(resp)
  })
  invisible(one_or_many(out))
}

#' Patch a resource
#'
#' @inheritParams kube_get
#' @param ref Resource reference; may embed the name (`"deployment/web"`).
#' @param patch The patch: an R list (serialized to JSON) or a JSON string.
#'   For `type = "json"`, a list of operations such as
#'   `list(list(op = "replace", path = "/spec/replicas", value = 2))`; a
#'   single operation may be given on its own.
#' @param type `"merge"` (JSON merge patch, RFC 7386; the default),
#'   `"strategic"` (strategic merge patch; built-in kinds only), or `"json"`
#'   (JSON patch, RFC 6902).
#' @param namespace Namespace (defaults to `k$namespace`).
#' @return Invisibly, the patched object (class `rk8s_object`).
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_patch(k, "deployment/web", patch = list(spec = list(replicas = 2)))
#' kube_patch(k, "deployment/web", type = "json",
#'            patch = list(op = "replace", path = "/spec/replicas", value = 3))
#' }
#' @export
kube_patch <- function(k, ref, name = NULL, patch,
                        type = c("merge", "strategic", "json"),
                        namespace = k$namespace) {
  # kube_patch(k, "deployment/web", list(...)): the patch landed in `name`.
  if (missing(patch) && is.list(name)) {
    patch <- name
    name <- NULL
  }
  if (missing(patch)) stop("kube_patch: `patch` is required", call. = FALSE)
  type <- match.arg(type)
  rn <- k$resource_and_name(ref)
  nm <- name %||% rn$name
  if (is.null(nm)) stop("kube_patch: a resource name is required", call. = FALSE)
  if (identical(type, "json") && is.list(patch) && "op" %in% names(patch)) {
    patch <- list(patch)
  }
  ct <- switch(type,
    merge = "application/merge-patch+json",
    strategic = "application/strategic-merge-patch+json",
    json = "application/json-patch+json")
  out <- rn$resource$patch(name = nm, body = patch, namespace = namespace,
                           patch_type = ct)
  invisible(as_rk8s_object(out))
}

#' Delete a resource
#'
#' @inheritParams kube_get
#' @param grace_period Optional override for the default termination grace,
#'   in seconds.
#' @param propagation_policy How dependents are deleted: `"Orphan"`,
#'   `"Background"`, or `"Foreground"`. `NULL` (the default) uses the server
#'   default for the resource (`"Background"` for most kinds).
#' @return Invisibly, an `rk8s_object`: the object (still present, with
#'   `metadata$deletionTimestamp` set, when finalizers or foreground
#'   deletion delay removal) or the server's `Status` (`kind = "Status"`)
#'   when it was removed at once.
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_delete(k, "deployment/nginx")
#' kube_delete(k, "job", "batch-1", propagation_policy = "Foreground")
#' }
#' @export
kube_delete <- function(k, ref, name = NULL, namespace = k$namespace,
                         grace_period = NULL, propagation_policy = NULL) {
  rn <- k$resource_and_name(ref)
  nm <- name %||% rn$name
  if (is.null(nm)) stop("kube_delete: a resource name is required", call. = FALSE)
  body <- drop_nulls(list(
    apiVersion = "v1", kind = "DeleteOptions",
    gracePeriodSeconds = if (!is.null(grace_period)) as.integer(grace_period),
    propagationPolicy = propagation_policy
  ))
  out <- rn$resource$delete(name = nm, namespace = namespace,
                            body = if (length(body) > 2) body else NULL)
  invisible(as_rk8s_object(out %||% list(kind = "Status", status = "Success")))
}

#' Scale a workload
#'
#' Sets `spec.replicas` through the `scale` subresource, which Deployments,
#' StatefulSets, ReplicaSets, ReplicationControllers and CRDs with a scale
#' subresource provide.
#'
#' @inheritParams kube_get
#' @param ref Resource reference; may embed the name (`"deployment/web"`).
#' @param replicas New replica count.
#' @param name Resource name, when not embedded in `ref`.
#' @return Invisibly, the updated `Scale` object (class `rk8s_object`).
#' @examples
#' \dontrun{
#' k <- kube()
#' kube_scale(k, "deployment/web", 3)
#' kube_scale(k, "statefulset", replicas = 0, name = "db")
#' }
#' @export
kube_scale <- function(k, ref, replicas, name = NULL, namespace = k$namespace) {
  if (!missing(replicas) && is.character(replicas) && length(replicas) == 1 &&
      grepl("^[0-9]+$", replicas)) {
    replicas <- as.integer(replicas)
  }
  if (missing(replicas) || !is.numeric(replicas) || length(replicas) != 1 ||
      is.na(replicas) || replicas < 0) {
    stop("kube_scale: `replicas` must be a single non-negative number. Usage: ",
         "kube_scale(k, \"deployment/web\", 3) or ",
         "kube_scale(k, \"deployment\", replicas = 3, name = \"web\").",
         call. = FALSE)
  }
  rn <- k$resource_and_name(ref)
  nm <- name %||% rn$name
  if (is.null(nm)) stop("kube_scale: a resource name is required", call. = FALSE)
  info <- rn$resource$info
  if (!("scale" %in% (info$subresources %||% character()))) {
    stop(sprintf("kube_scale: %s has no scale subresource, so it cannot be scaled.",
                 info$name), call. = FALSE)
  }
  scale_path <- paste0(object_path(k, info, namespace, nm), "/scale")
  body <- list(spec = list(replicas = as.integer(replicas)))
  out <- k$client$call_api(
    resource_path = scale_path,
    method = "PATCH",
    body = body,
    content_type = "application/merge-patch+json"
  )
  invisible(as_rk8s_object(out))
}

#' Pod logs
#'
#' @param k A [Kube] session.
#' @param pod A pod name (`"web-7d9f-abc"`), a pod reference (`"pod/web-7d9f-abc"`),
#'   or a workload reference (`"deployment/web"`, `"statefulset/db"`,
#'   `"job/batch-1"`, ...). For a workload, its label selector picks the
#'   pod: the first ready pod, else the first one listed; a message says
#'   which.
#' @param namespace Namespace.
#' @param container Optional container name (required for multi-container pods).
#' @param tail Optional integer; only the last N lines.
#' @param follow If `TRUE`, stream until the pod exits or the connection drops.
#' @param previous If `TRUE`, fetch logs from a previously-terminated container.
#' @param since_seconds Only return logs newer than this many seconds.
#' @param on_line With `follow = TRUE`, a callback `function(line)` called
#'   for each complete log line instead of printing it; return `FALSE` to
#'   stop following. `NULL` (default) writes the stream to the console.
#' @return Without `follow`, the log text as one character string. With
#'   `follow = TRUE`, invisible `NULL` once the stream ends.
#' @examples
#' \dontrun{
#' k <- kube()
#' cat(kube_logs(k, "nginx-abc", namespace = "default", tail = 50))
#' cat(kube_logs(k, "deployment/web", tail = 20))
#' kube_logs(k, "deployment/web", follow = TRUE, on_line = function(line) {
#'   message(line)
#'   !grepl("ready", line)
#' })
#' }
#' @export
kube_logs <- function(k, pod, namespace = k$namespace, container = NULL,
                       tail = NULL, follow = FALSE, previous = FALSE,
                       since_seconds = NULL, on_line = NULL) {
  namespace <- namespace %||% k$namespace
  pod <- resolve_log_pod(k, pod, namespace)
  q <- drop_nulls(list(
    container = container,
    tailLines = if (!is.null(tail)) as.integer(tail) else NULL,
    sinceSeconds = if (!is.null(since_seconds)) as.integer(since_seconds) else NULL,
    previous = if (isTRUE(previous)) "true" else NULL,
    follow = if (isTRUE(follow)) "true" else NULL
  ))
  path <- sprintf("/api/v1/namespaces/%s/pods/%s/log",
                  path_segment(namespace, "namespace"), path_segment(pod))
  if (!isTRUE(follow)) {
    return(k$client$call_api(path, method = "GET", query_params = q,
                              accept = "text/plain", response_type = "text"))
  }
  if (!is.null(on_line) && !is.function(on_line)) {
    stop("kube_logs: `on_line` must be a function(line)", call. = FALSE)
  }
  # Split the byte stream into lines for on_line; keep a partial last line
  # until the rest of it arrives.
  pending <- ""
  stopped <- FALSE
  emit <- function(chunk) {
    txt <- rawToChar(chunk)
    if (is.null(on_line)) { cat(txt); return(TRUE) }
    txt <- paste0(pending, txt)
    parts <- strsplit(txt, "\n", fixed = TRUE)[[1]]
    if (!endsWith(txt, "\n")) {
      pending <<- parts[length(parts)]
      parts <- parts[-length(parts)]
    } else {
      pending <<- ""
    }
    for (line in parts) {
      if (identical(on_line(line), FALSE)) { stopped <<- TRUE; return(FALSE) }
    }
    TRUE
  }
  req <- k$client$call_api(path, method = "GET", query_params = q,
                            accept = "text/plain", stream = TRUE)
  follow_stream(req, emit)
  if (!stopped && !is.null(on_line) && nzchar(pending)) on_line(pending)
  invisible(NULL)
}

# Run a streaming GET through curl's multi interface so each chunk is handed
# to `emit` as soon as it arrives (a blocking connection read would wait for
# a full buffer). `emit` returns FALSE to stop. HTTP errors are raised like
# any other API error.
follow_stream <- function(req, emit) {
  h <- curl::new_handle()
  if (length(req$options)) curl::handle_setopt(h, .list = req$options)
  curl::handle_setheaders(h, .list = lapply(
    httr2::req_get_headers(req, redacted = "reveal"), as.character))
  curl::handle_setopt(h, url = req$url)
  pool <- curl::new_pool()
  st <- new.env()
  st$incoming <- list(); st$done <- FALSE; st$failure <- NULL
  st$err <- raw(0)
  curl::multi_add(h,
    data = function(x, ...) st$incoming[[length(st$incoming) + 1L]] <- x,
    done = function(res) st$done <- TRUE,
    fail = function(msg) st$failure <- msg,
    pool = pool)
  on.exit(try(curl::multi_cancel(h), silent = TRUE), add = TRUE)
  status <- function() as.integer(curl::handle_data(h)$status_code)
  repeat {
    curl::multi_run(timeout = 0.1, pool = pool)
    if (length(st$incoming)) {
      chunk <- do.call(c, st$incoming)
      st$incoming <- list()
      if (status() >= 400) {
        st$err <- c(st$err, chunk)
      } else if (!emit(chunk)) {
        break
      }
    }
    if (!is.null(st$failure)) {
      rk8s_stop(paste0("log stream failed: ", st$failure),
                class = "rk8s_connection_error", host = req$url)
    }
    if (isTRUE(st$done)) {
      if (status() >= 400) {
        api_stop(httr2::response(
          status_code = status(), url = req$url,
          headers = list(`Content-Type` = "application/json"), body = st$err))
      }
      break
    }
  }
  invisible(NULL)
}

#' Watch a resource
#'
#' Blocks, calling `on_event` for each change, until the callback returns
#' `FALSE`, `timeout_seconds` elapses, or the connection ends for good.
#'
#' @param k A [Kube] session.
#' @param ref Resource reference.
#' @param namespace Namespace (defaults to `k$namespace`). `NULL` watches all
#'   namespaces; ignored for cluster-scoped resources.
#' @param on_event Callback `function(type, object)`. Return `FALSE` to stop.
#' @param label_selector,field_selector Optional selectors (string, named
#'   character vector, or named list).
#' @param resource_version Starting resourceVersion.
#' @param timeout_seconds Wall-clock cap.
#' @param on_error `"stop"` (default): an error in `on_event` ends the watch
#'   and is re-raised. `"warn"`: it is reported as a warning and the watch
#'   continues.
#' @return Invisibly, the finished [Watch] object, to inspect `end_reason`
#'   (why it stopped) and `resource_version` (the last one seen, for
#'   resuming).
#' @examples
#' \dontrun{
#' k <- kube()
#' w <- kube_watch(k, "pods",
#'                 on_event = function(type, obj) {
#'                   message(type, " ", obj$metadata$name); TRUE
#'                 },
#'                 timeout_seconds = 30)
#' w$end_reason
#' }
#' @export
kube_watch <- function(k, ref, on_event, namespace = k$namespace,
                        label_selector = NULL, field_selector = NULL,
                        resource_version = NULL, timeout_seconds = NULL,
                        on_error = c("stop", "warn")) {
  on_error <- match.arg(on_error)
  rn <- k$resource_and_name(ref)
  path <- collection_path(rn$resource$info, namespace)
  w <- Watch$new()
  w$stream(
    client = k$client,
    resource_path = path,
    query_params = drop_nulls(list(
      labelSelector = selector_string(label_selector),
      fieldSelector = selector_string(field_selector))),
    callback = on_event,
    timeout_seconds = timeout_seconds,
    resource_version = resource_version,
    on_error = on_error
  )
  invisible(w)
}

# --- internal -----------------------------------------------------------------

http_status <- function(e) {
  s <- e$status %||% e$exception$status
  if (is.null(s)) NULL else as.integer(s)
}

as_rk8s_object <- function(x) {
  if (is.null(x) || !is.list(x)) return(x)
  if (inherits(x, "rk8s_object")) return(x)
  structure(x, class = c("rk8s_object", "list"))
}

one_or_many <- function(out) if (length(out) == 1L) out[[1]] else out

# Item path of a named object, using the session namespace when `namespace`
# is NULL on a namespaced resource.
object_path <- function(k, info, namespace, name) {
  if (isTRUE(info$namespaced)) {
    sprintf("%s/namespaces/%s/%s/%s", info$base_path,
            path_segment(namespace %||% k$namespace, "namespace"), info$name,
            path_segment(name))
  } else {
    sprintf("%s/%s/%s", info$base_path, info$name, path_segment(name))
  }
}

# Parse a manifest into documents, check apiVersion/kind, and coerce
# ConfigMap/Secret data to strings.
prepare_docs <- function(manifest, verb) {
  docs <- normalize_manifest(manifest)
  lapply(docs, function(doc) {
    if (inherits(doc, "rk8s_object")) doc <- unclass(doc)
    if (is.null(doc$apiVersion) || is.null(doc$kind)) {
      stop(verb, ": every document needs apiVersion and kind", call. = FALSE)
    }
    coerce_config_data(strip_server_fields(doc, verb))
  })
}

# An object read from the cluster (kube_get()) carries metadata the server
# owns. Server-side apply rejects a body with managedFields ("metadata.
# managedFields must be nil"), and create rejects a resourceVersion
# ("resourceVersion should not be set on objects to be created"), so drop
# those. An apply keeps resourceVersion: it makes the apply fail with a
# conflict if the object changed since it was read.
strip_server_fields <- function(doc, verb) {
  if (!is.list(doc$metadata)) return(doc)
  drop <- c("managedFields",
            if (identical(verb, "kube_create")) c("resourceVersion", "uid"))
  for (f in drop) doc$metadata[[f]] <- NULL
  doc
}

# ConfigMap and Secret `data` / `stringData` must be string -> string maps.
coerce_config_data <- function(doc) {
  if (!identical(doc$apiVersion, "v1") ||
      !(doc$kind %in% c("ConfigMap", "Secret"))) return(doc)
  for (field in c("data", "stringData")) {
    d <- doc[[field]]
    if (is.null(d) || !length(d)) next
    keys <- names(d)
    if (is.null(keys) || any(!nzchar(keys))) {
      stop(sprintf("%s %s: every value needs a key", doc$kind, field), call. = FALSE)
    }
    vals <- lapply(keys, function(key) {
      v <- d[[key]]
      if (is.list(v) && length(v) == 1L && !is.list(v[[1]])) v <- v[[1]]
      if (is.null(v) || is.list(v) || length(v) != 1L) {
        stop(sprintf("%s %s$%s must be a single string, not %s", doc$kind,
                     field, key, if (is.null(v)) "NULL" else
                       paste0("a length-", length(v), " ", class(v)[1])),
             call. = FALSE)
      }
      if (is.na(v)) {
        stop(sprintf("%s %s$%s is NA; give it a string value", doc$kind,
                     field, key), call. = FALSE)
      }
      if (is.logical(v)) tolower(as.character(v))
      else if (is.numeric(v)) format(v, scientific = FALSE, trim = TRUE, digits = 15)
      else as.character(v)
    })
    names(vals) <- keys
    doc[[field]] <- vals
  }
  doc
}

# YAML loader for manifests:
# * sequences always become lists, so a one-element sequence such as
#   `command: ["sh"]` is still sent as a JSON array;
# * YAML 1.1 booleans (yes/no/on/off/y/n) are logicals as values, but stay
#   strings as map keys (the yaml package would otherwise turn a key `off`
#   into "FALSE").
# * in a v1 ConfigMap or Secret, `data` and `stringData` values that look
#   like numbers keep their text: `1.10` stays "1.10" and `0755` stays
#   "0755" (read as numbers they would come back as "1.1" and "493").
yaml_load_k8s <- function(text) {
  # Hold back warnings (such as "out of integer range") until we know
  # whether the values they are about are kept as text.
  warns <- list()
  doc <- withCallingHandlers(yaml_parse_k8s(text), warning = function(w) {
    warns[[length(warns) + 1L]] <<- w
    invokeRestart("muffleWarning")
  })
  if (is.list(doc) && identical(doc$apiVersion, "v1") &&
      isTRUE(doc$kind %in% c("ConfigMap", "Secret")) &&
      (!is.null(doc$data) || !is.null(doc$stringData))) {
    as_text <- yaml_parse_k8s(text, numbers_as_text = TRUE)
    for (field in c("data", "stringData")) {
      if (!is.null(doc[[field]])) doc[[field]] <- as_text[[field]]
    }
  } else {
    for (w in warns) warning(w)
  }
  doc
}

yaml_parse_k8s <- function(text, numbers_as_text = FALSE) {
  mark <- function(x) structure(x, class = "rk8s_yaml_bool")
  handlers <- list(seq = function(x) as.list(x), "bool#yes" = mark,
                   "bool#no" = mark)
  if (numbers_as_text) {
    # The yaml package hands these handlers the scalar's text.
    for (tag in c("int", "int#hex", "int#oct", "int#base60", "float",
                  "float#fix", "float#exp", "float#base60", "float#nan",
                  "float#inf", "float#neginf")) {
      handlers[[tag]] <- function(x) x
    }
  }
  unmark_yaml_bools(yaml::yaml.load(text, handlers = handlers))
}

unmark_yaml_bools <- function(x) {
  if (inherits(x, "rk8s_yaml_bool")) {
    return(tolower(unclass(x)) %in% c("y", "yes", "true", "on"))
  }
  if (is.list(x)) {
    nms <- names(x)
    x <- lapply(x, unmark_yaml_bools)
    names(x) <- nms
  }
  x
}

# Accept any of: file path, YAML/JSON string, list (single doc), list-of-lists
# (multi-doc), or an R6 model with $to_list(). Always return a list of
# named-list documents, NULL-stripped.
normalize_manifest <- function(manifest) {
  if (inherits(manifest, "R6") && is.function(manifest$to_list)) {
    return(list(manifest$to_list()))
  }
  if (is.list(manifest)) {
    # If it looks like {apiVersion, kind, metadata, ...} treat as one doc.
    if (!is.null(manifest$apiVersion) && !is.null(manifest$kind)) {
      return(list(manifest))
    }
    # A list envelope from kube_get()/kube_list(): its items.
    if (inherits(manifest, "rk8s_list")) return(manifest$items)
    # Else assume list-of-docs.
    return(manifest)
  }
  if (is.character(manifest) && length(manifest) == 1) {
    text <- if (is_path(manifest))
      paste(readLines(manifest, warn = FALSE), collapse = "\n") else manifest
    parts <- split_yaml_docs(text)
    out <- lapply(parts, function(p) if (nzchar(trimws(p))) yaml_load_k8s(p) else NULL)
    return(Filter(Negate(is.null), out))
  }
  stop("don't know how to interpret `manifest` of class ",
       class(manifest)[1], call. = FALSE)
}

is_path <- function(s) {
  !grepl("\n", s, fixed = TRUE) && file.exists(s)
}

# Pod name for kube_logs(): a bare name, "pod/x", or a workload reference
# resolved through its label selector.
resolve_log_pod <- function(k, pod, namespace) {
  if (!is.character(pod) || length(pod) != 1 || !nzchar(pod)) {
    stop("kube_logs: `pod` must be a pod name or a reference such as ",
         "\"deployment/web\"", call. = FALSE)
  }
  if (!grepl("[/:]", pod)) return(pod)
  rn <- k$resource_and_name(pod)
  info <- rn$resource$info
  if (is.null(rn$name)) {
    stop("kube_logs: `", pod, "` names no object; use \"kind/name\"",
         call. = FALSE)
  }
  if (identical(info$kind, "Pod")) return(rn$name)
  obj <- rn$resource$get(name = rn$name, namespace = namespace)
  sel <- label_selector_of(obj$spec$selector)
  if (is.null(sel)) {
    stop(sprintf("kube_logs: %s/%s has no pod selector; pass a pod name",
                 info$kind, rn$name), call. = FALSE)
  }
  pods <- k$dynamic$resource("v1", "Pod")$list(namespace = namespace,
                                                label_selector = sel)$items
  pods <- Filter(function(p) is.null(p$metadata$deletionTimestamp), pods)
  if (!length(pods)) {
    stop(sprintf("kube_logs: no pods match %s/%s (selector %s)",
                 info$kind, rn$name, sel), call. = FALSE)
  }
  is_ready <- function(p) {
    any(vapply(p$status$conditions %||% list(), function(c)
      identical(c$type, "Ready") && identical(c$status, "True"), logical(1)))
  }
  ready <- Filter(is_ready, pods)
  chosen <- if (length(ready)) ready[[1]] else pods[[1]]
  message(sprintf("Using pod %s (%s of %d matching %s/%s)",
                  chosen$metadata$name,
                  if (length(ready)) "first ready" else "none ready, first",
                  length(pods), tolower(info$kind), rn$name))
  chosen$metadata$name
}

# A LabelSelector (matchLabels / matchExpressions) or a plain map selector
# (ReplicationController, Service) as a selector string; NULL if empty.
label_selector_of <- function(sel) {
  if (is.null(sel) || !length(sel)) return(NULL)
  if (is.null(sel$matchLabels) && is.null(sel$matchExpressions)) {
    return(selector_string(sel))
  }
  parts <- character()
  if (length(sel$matchLabels)) parts <- selector_string(sel$matchLabels)
  for (e in sel$matchExpressions %||% list()) {
    vals <- paste(unlist(e$values), collapse = ",")
    parts <- c(parts, switch(e$operator,
      In = sprintf("%s in (%s)", e$key, vals),
      NotIn = sprintf("%s notin (%s)", e$key, vals),
      Exists = e$key,
      DoesNotExist = paste0("!", e$key),
      NULL))
  }
  if (!length(parts)) NULL else paste(parts, collapse = ",")
}

#' @export
print.rk8s_list <- function(x, ...) {
  cat(sprintf("<%s> %d items (resourceVersion=%s)\n",
              x$kind %||% "List",
              length(x$items %||% list()),
              x$metadata$resourceVersion %||% ""))
  if (length(x$items)) {
    df <- as.data.frame(x)
    print(df, row.names = FALSE)
  }
  invisible(x)
}

#' @export
print.rk8s_object <- function(x, ...) {
  cat(sprintf("<%s> %s/%s\n",
              x$kind %||% "Object",
              x$metadata$namespace %||% "-",
              x$metadata$name %||% "-"))
  y <- unclass(x)
  if (is.list(y$metadata)) y$metadata$managedFields <- NULL
  utils::str(y, max.level = 2, give.attr = FALSE, no.list = TRUE)
  invisible(x)
}

#' @export
as.data.frame.rk8s_list <- function(x, ...) {
  items <- x$items %||% list()
  if (!length(items)) {
    return(data.frame(namespace = character(), name = character(),
                      kind = character(), age = character(),
                      status = character(), stringsAsFactors = FALSE))
  }
  list_kind <- if (!is.null(x$kind)) sub("List$", "", x$kind) else NA_character_
  rows <- lapply(items, function(it) {
    list(
      namespace = it$metadata$namespace %||% NA_character_,
      name      = it$metadata$name %||% NA_character_,
      kind      = it$kind %||% list_kind,
      age       = age_string(it$metadata$creationTimestamp),
      status    = first_status(it)
    )
  })
  do.call(rbind, lapply(rows, as.data.frame, stringsAsFactors = FALSE))
}

age_string <- function(ts) {
  if (is.null(ts) || !nzchar(ts)) return(NA_character_)
  t <- tryCatch(as.POSIXct(ts, format = "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"),
                error = function(e) NA)
  if (is.na(t)) return(NA_character_)
  s <- as.numeric(difftime(Sys.time(), t, units = "secs"))
  if (s < 60)        sprintf("%ds", round(s))
  else if (s < 3600) sprintf("%dm", round(s / 60))
  else if (s < 86400) sprintf("%dh", round(s / 3600))
  else                sprintf("%dd", round(s / 86400))
}

# Best-effort one-line status: pod phase, deployment ready replicas, etc.
first_status <- function(it) {
  s <- it$status
  if (is.null(s) || !is.list(s)) return(NA_character_)
  if (!is.null(s$phase)) return(s$phase)
  if (!is.null(s$readyReplicas) || !is.null(s$replicas)) {
    return(sprintf("%s/%s",
                    s$readyReplicas %||% 0L, s$replicas %||% 0L))
  }
  if (!is.null(s$conditions) && length(s$conditions)) {
    last <- s$conditions[[length(s$conditions)]]
    return(sprintf("%s=%s", last$type, last$status))
  }
  NA_character_
}
