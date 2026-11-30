# A generic in-memory fake of the Kubernetes API for the kube_* verbs and
# DynamicClient: discovery for core/v1, apps/v1, coordination.k8s.io/v1 and a
# CRD group example.com/v1 (sites, with a scale subresource, and widgets,
# without), plus collection / item GET, POST, PATCH (apply, merge, json,
# strategic), DELETE, scale, and pod logs. Like the real server, list items
# come back without apiVersion/kind. Every request is recorded
# (method, path, query, content type, raw body) and readable at /_ctl/state;
# /_ctl/seed adds objects and /_ctl/conflict makes the next non-forced apply
# of a name fail with 409.

verbs_api_app <- function() {
  app <- webfakes::new_app()
  st <- new.env()
  st$objects <- list()
  st$rv <- 1L
  st$requests <- list()
  st$conflict <- character()
  app$locals$st <- st

  json <- function(res, obj, status = 200L) {
    res$set_status(status)
    res$set_type("application/json")
    res$send(as.character(jsonlite::toJSON(obj, auto_unbox = TRUE, null = "null",
                                           digits = NA)))
  }
  status_obj <- function(code, reason, msg) {
    list(kind = "Status", apiVersion = "v1", status = "Failure",
         message = msg, reason = reason, code = code)
  }
  raw_body <- function(req) {
    b <- req$.body %||% req$body
    if (is.null(b) || !length(b)) "" else rawToChar(b)
  }
  res_entry <- function(name, kind, namespaced = TRUE, short = NULL,
                        singular = tolower(kind)) {
    e <- list(name = name, singularName = singular, namespaced = namespaced,
              kind = kind, verbs = I(c("get", "list", "watch", "create",
                                       "patch", "delete")))
    if (!is.null(short)) e$shortNames <- I(short)
    e
  }
  sub_entry <- function(name, kind) {
    list(name = name, singularName = "", namespaced = TRUE, kind = kind,
         verbs = I(c("get", "patch")))
  }
  disco <- list(
    "v1" = list(
      res_entry("pods", "Pod", short = "po"), sub_entry("pods/log", "Pod"),
      res_entry("configmaps", "ConfigMap", short = "cm"),
      res_entry("secrets", "Secret"),
      res_entry("namespaces", "Namespace", namespaced = FALSE, short = "ns")),
    "apps/v1" = list(
      res_entry("deployments", "Deployment", short = "deploy"),
      sub_entry("deployments/scale", "Scale"),
      res_entry("daemonsets", "DaemonSet", short = "ds")),
    "coordination.k8s.io/v1" = list(res_entry("leases", "Lease")),
    "example.com/v1" = list(
      res_entry("sites", "Site", short = "st"),
      sub_entry("sites/scale", "Scale"),
      res_entry("widgets", "Widget", namespaced = FALSE))
  )
  kind_of <- function(gv, plural) {
    for (r in disco[[gv]]) if (identical(r$name, plural)) return(r$kind)
    NULL
  }
  merge_into <- function(a, b) {
    if (!is.list(a) || !is.list(b) || is.null(names(b))) return(b)
    for (n in names(b)) {
      if (is.null(b[[n]])) a[[n]] <- NULL else a[[n]] <- merge_into(a[[n]], b[[n]])
    }
    a
  }
  matches <- function(obj, sel) {
    if (is.null(sel) || !nzchar(sel)) return(TRUE)
    for (p in strsplit(sel, ",", fixed = TRUE)[[1]]) {
      kv <- strsplit(p, "=", fixed = TRUE)[[1]]
      if (!identical(obj$metadata$labels[[kv[1]]], kv[2])) return(FALSE)
    }
    TRUE
  }

  app$post("/_ctl/seed", function(req, res) {
    st <- req$app$locals$st
    for (o in jsonlite::fromJSON(raw_body(req), simplifyVector = FALSE)) {
      key <- paste(o$.gv, o$.plural, o$metadata$namespace %||% "", o$metadata$name,
                   sep = "|")
      o$.gv <- NULL; o$.plural <- NULL
      st$objects[[key]] <- o
    }
    json(res, list(ok = TRUE))
  })
  app$post("/_ctl/conflict", function(req, res) {
    st <- req$app$locals$st
    st$conflict <- c(st$conflict, raw_body(req))
    json(res, list(ok = TRUE))
  })
  app$get("/_ctl/state", function(req, res) {
    st <- req$app$locals$st
    json(res, list(requests = st$requests, objects = st$objects))
  })

  app$get("/api", function(req, res) json(res, list(versions = I("v1"))))
  app$get("/apis", function(req, res) {
    gs <- lapply(c("apps/v1", "coordination.k8s.io/v1", "example.com/v1"), function(gv) {
      g <- sub("/.*", "", gv)
      list(name = g, versions = list(list(groupVersion = gv, version = "v1")),
           preferredVersion = list(groupVersion = gv, version = "v1"))
    })
    json(res, list(kind = "APIGroupList", groups = gs))
  })

  app$all(webfakes::new_regexp("^/apis?/"), function(req, res) {
    st <- req$app$locals$st
    path <- req$path
    method <- toupper(req$method)
    body <- raw_body(req)
    st$requests[[length(st$requests) + 1L]] <- list(
      method = method, path = path, query = req$query_string,
      type = req$get_header("Content-Type") %||% "", body = body)
    segs <- strsplit(sub("^/", "", path), "/", fixed = TRUE)[[1]]
    if (segs[1] == "api") { gv <- segs[2]; rest <- segs[-(1:2)] }
    else { gv <- paste(segs[2], segs[3], sep = "/"); rest <- segs[-(1:3)] }
    if (is.null(disco[[gv]])) {
      return(json(res, status_obj(404L, "NotFound", "the server could not find the requested resource"), 404L))
    }
    if (!length(rest)) {
      return(json(res, list(kind = "APIResourceList", groupVersion = gv,
                            resources = disco[[gv]])))
    }
    ns <- ""
    if (rest[1] == "namespaces" && length(rest) >= 3) {
      ns <- rest[2]; rest <- rest[-(1:2)]
    }
    plural <- rest[1]; name <- if (length(rest) >= 2) rest[2] else NULL
    sub <- if (length(rest) >= 3) rest[3] else NULL
    kind <- kind_of(gv, plural)
    if (is.null(kind)) return(json(res, status_obj(404L, "NotFound", "no such resource"), 404L))
    key <- paste(gv, plural, ns, name %||% "", sep = "|")
    q <- req$query

    if (is.null(name)) {
      if (method == "GET") {
        prefix <- paste0(gv, "|", plural, "|")
        nms <- as.character(names(st$objects))
        keys <- nms[startsWith(nms, prefix)]
        items <- list()
        for (kk in sort(keys)) {
          o <- st$objects[[kk]]
          if (nzchar(ns) && !identical(o$metadata$namespace, ns)) next
          if (!matches(o, q$labelSelector)) next
          o$apiVersion <- NULL; o$kind <- NULL
          items[[length(items) + 1L]] <- o
        }
        return(json(res, list(kind = paste0(kind, "List"), apiVersion = gv,
                              metadata = list(resourceVersion = as.character(st$rv)),
                              items = I(items))))
      }
      if (method == "POST") {
        b <- jsonlite::fromJSON(body, simplifyVector = FALSE)
        if (nzchar(ns)) b$metadata$namespace <- ns
        key <- paste(gv, plural, ns, b$metadata$name, sep = "|")
        if (!is.null(st$objects[[key]])) {
          return(json(res, status_obj(409L, "AlreadyExists",
                                      paste0(plural, " \"", b$metadata$name, "\" already exists")), 409L))
        }
        st$rv <- st$rv + 1L
        b$metadata$resourceVersion <- as.character(st$rv)
        b$metadata$creationTimestamp <- "2026-01-01T00:00:00Z"
        st$objects[[key]] <- b
        return(json(res, b, 201L))
      }
    }

    obj <- st$objects[[key]]
    if (identical(sub, "log")) {
      if (is.null(obj)) return(json(res, status_obj(404L, "NotFound", "pod not found"), 404L))
      res$set_type("text/plain")
      return(res$send(paste0("log of ", name, "\nline 2\n")))
    }
    if (identical(sub, "scale")) {
      if (is.null(obj)) return(json(res, status_obj(404L, "NotFound", "not found"), 404L))
      b <- jsonlite::fromJSON(body, simplifyVector = FALSE)
      obj$spec$replicas <- b$spec$replicas
      st$objects[[key]] <- obj
      return(json(res, list(kind = "Scale", apiVersion = "autoscaling/v1",
                            metadata = list(name = name, namespace = ns),
                            spec = list(replicas = b$spec$replicas))))
    }
    if (method == "GET") {
      if (is.null(obj)) {
        return(json(res, status_obj(404L, "NotFound",
                                    paste0(plural, " \"", name, "\" not found")), 404L))
      }
      return(json(res, obj))
    }
    if (method == "DELETE") {
      if (is.null(obj)) return(json(res, status_obj(404L, "NotFound", "not found"), 404L))
      st$objects[[key]] <- NULL
      return(json(res, list(kind = "Status", apiVersion = "v1", status = "Success")))
    }
    if (method == "PATCH") {
      ct <- req$get_header("Content-Type") %||% ""
      b <- jsonlite::fromJSON(body, simplifyVector = FALSE)
      if (grepl("apply-patch", ct, fixed = TRUE)) {
        if (name %in% st$conflict && !identical(q$force, "true")) {
          return(json(res, status_obj(409L, "Conflict",
                                      "Apply failed with 1 conflict: conflict with \"kubectl\""), 409L))
        }
        new <- b
      } else {
        if (is.null(obj)) return(json(res, status_obj(404L, "NotFound", "not found"), 404L))
        if (grepl("json-patch", ct, fixed = TRUE)) {
          new <- obj
          for (op in b) {
            p <- strsplit(sub("^/", "", op$path), "/", fixed = TRUE)[[1]]
            new[[p]] <- op$value
          }
        } else {
          new <- merge_into(obj, b)
        }
      }
      if (nzchar(ns)) new$metadata$namespace <- ns
      st$rv <- st$rv + 1L
      new$metadata$resourceVersion <- as.character(st$rv)
      st$objects[[key]] <- new
      return(json(res, new))
    }
    json(res, status_obj(405L, "MethodNotAllowed", "nope"), 405L)
  })
  app
}

environment(verbs_api_app) <- list2env(
  list(`%||%` = function(x, y) if (is.null(x)) y else x),
  parent = baseenv()
)

# Start the fake for the calling test. Returns a Kube session `k` (namespace
# "default") plus `seed(...)`, `conflict(name)`, `requests()`, `objects()`.
local_verbs_api <- function(.env = parent.frame()) {
  testthat::skip_if_not_installed("webfakes")
  proc <- webfakes::new_app_process(
    verbs_api_app(),
    opts = webfakes::server_opts(num_threads = 2, enable_keep_alive = FALSE)
  )
  withr::defer(proc$stop(), envir = .env)
  base <- sub("/$", "", proc$url())
  post <- function(path, obj) {
    req <- httr2::request(paste0(base, path))
    req <- httr2::req_body_raw(req, as.character(jsonlite::toJSON(
      obj, auto_unbox = TRUE, null = "null")), type = "application/json")
    invisible(httr2::req_perform(req))
  }
  state <- function() {
    httr2::resp_body_json(httr2::req_perform(
      httr2::request(paste0(base, "/_ctl/state"))))
  }
  client <- ApiClient$new(Configuration$new(host = base))
  list(
    url = base, client = client,
    k = Kube$new(client, namespace = "default"),
    # seed(gv, plural, obj, ...) adds objects as stored by the server.
    seed = function(gv, plural, ...) {
      objs <- lapply(list(...), function(o) c(o, list(.gv = gv, .plural = plural)))
      post("/_ctl/seed", objs)
    },
    conflict = function(name) {
      req <- httr2::request(paste0(base, "/_ctl/conflict"))
      httr2::req_perform(httr2::req_body_raw(req, name, type = "text/plain"))
      invisible()
    },
    requests = function() state()$requests,
    objects = function() state()$objects
  )
}

fake_pod <- function(name, ns = "default", labels = NULL, ready = FALSE) {
  list(apiVersion = "v1", kind = "Pod",
       metadata = list(name = name, namespace = ns, labels = labels,
                       creationTimestamp = "2026-01-01T00:00:00Z"),
       status = list(phase = "Running", conditions = list(
         list(type = "Ready", status = if (ready) "True" else "False"))))
}
