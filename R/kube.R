#' Open a Kubernetes session
#'
#' Returns a `Kube` object: a thin wrapper over [ApiClient] and
#' [DynamicClient] for working with the cluster through plain R lists
#' instead of the typed `V1*` model classes:
#'
#' \preformatted{
#' k <- kube()                                   # ~/.kube/config
#' kube_get(k, "pods", namespace = "default")
#' kube_apply(k, "deployment.yaml")
#' kube_logs(k, "deployment/nginx", namespace = "default")
#' kube_delete(k, "deployment/nginx", namespace = "default")
#' kube_scale(k, "deployment/nginx", 5, namespace = "default")
#' kube_watch(k, "pods", on_event = function(type, obj)
#'              message(type, " ", obj$metadata$name))
#' }
#'
#' The typed classes (`V1Pod`, `CoreV1Api`, ...) and the [DynamicClient]
#' remain available; `Kube` is built on both.
#'
#' A resource reference (`ref`) can be:
#' * a resource name as `kubectl` accepts it: plural (`"pods"`), singular
#'   (`"pod"`), short name (`"po"`, `"deploy"`), or kind (`"Deployment"`),
#'   optionally qualified by group (`"deployments.apps"`). Names not in the
#'   built-in table, including custom resources, are resolved through API
#'   discovery; see [kube_resources()].
#' * any of those followed by `/name`: `"deployment/nginx"`
#' * `"apiVersion:Kind"`, optionally with `/name`: `"apps/v1:Deployment"`,
#'   `"apps/v1:Deployment/nginx"`
#' * a `c(apiVersion, Kind)` vector: `c("apps/v1", "Deployment")`
#'
#' An unknown name raises an `rk8s_unknown_resource` error listing close
#' matches.
#'
#' Namespaces: verbs default to the session namespace (`k$namespace`).
#' `namespace = NULL` means all namespaces for [kube_get()] / [kube_list()]
#' collections and [kube_watch()]; single-object calls use `k$namespace`.
#'
#' @param config_file Passed to [load_kube_config()].
#' @param context Passed to [load_kube_config()].
#' @param namespace Default namespace for verbs that take one. `NULL`
#'   (default) uses the kubeconfig context's namespace, falling back to
#'   `"default"`.
#' @param client Optional pre-built [ApiClient]. When given, `config_file`
#'   and `context` are ignored.
#' @param field_manager Field manager used by [kube_apply()] (defaults to
#'   `"rk8s"`).
#' @param timeout Total time limit in seconds for each ordinary
#'   (non-streaming) request, or `Inf` for none. `NULL` keeps the
#'   [Configuration] value (default 30). Watches, followed logs, exec and
#'   port-forward are not affected.
#' @param max_retries Retries for transient failures (see
#'   [rk8s-conditions]). `NULL` keeps the [Configuration] value (default 3).
#' @return A `Kube` object. Printing it shows the context, server,
#'   namespace and user.
#' @examples
#' # A sample kubeconfig shipped with the package. With no arguments,
#' # kube() reads $KUBECONFIG or ~/.kube/config.
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' k <- kube(config_file = sample)
#' k
#' kube(config_file = sample, context = "prod")
#' \dontrun{
#' # Needs a cluster to talk to:
#' kube_get(k, "pods")
#' }
#' @rdname Kube
#' @export
kube <- function(config_file = NULL, context = NULL, namespace = NULL,
                  client = NULL, field_manager = "rk8s",
                  timeout = NULL, max_retries = NULL) {
  user <- NULL
  if (is.null(client)) {
    cfg <- load_kube_config(config_file, context)
    client <- ApiClient$new(cfg)
    user <- kubeconfig_user(config_file, cfg$context_name)
  }
  if (!is.null(timeout)) client$configuration$timeout <- timeout
  if (!is.null(max_retries)) {
    client$configuration$max_retries <- as.integer(max_retries)
  }
  namespace <- namespace %||% client$configuration$namespace %||% "default"
  k <- Kube$new(client, namespace = namespace, field_manager = field_manager)
  k$user <- user
  k
}

#' Kube - high-level Kubernetes session
#'
#' Constructed via [kube()]. Carries an [ApiClient], a [DynamicClient],
#' a default namespace, and a table of built-in resource names.
#'
#' Usually you don't call `Kube` methods directly; use the `kube_*` verbs
#' which dispatch into here.
#'
#' @name Kube
#' @rdname Kube
#' @export
Kube <- R6::R6Class(
  "Kube",
  public = list(
    #' @field client The backing [ApiClient].
    client = NULL,
    #' @field dynamic The backing [DynamicClient].
    dynamic = NULL,
    #' @field namespace Default namespace.
    namespace = "default",
    #' @field field_manager Field manager used by `kube_apply()`.
    field_manager = "rk8s",
    #' @field user Kubeconfig user name of the context, when known.
    user = NULL,

    #' @description
    #' @param client An [ApiClient].
    #' @param namespace Default namespace.
    #' @param field_manager Field manager.
    initialize = function(client, namespace = "default",
                          field_manager = "rk8s") {
      self$client <- client
      self$dynamic <- DynamicClient$new(client)
      self$namespace <- namespace
      self$field_manager <- field_manager
    },

    #' @description Resolve a resource reference to a `DynamicResource`
    #'   whose single-object calls default to the session namespace.
    #' @param ref Resource reference (see [kube()]).
    resource = function(ref) {
      self$resource_and_name(ref)$resource
    },

    #' @description Parse a resource reference and return both the resource
    #'   and a name (if one was embedded as `"kind/name"`).
    #' @param ref Resource reference (see [kube()]).
    resource_and_name = function(ref) {
      r <- parse_ref(ref)
      gv <- private$gvk_for(r$alias %||% r$api_version_kind)
      res <- self$dynamic$resource(api_version = gv$apiVersion, kind = gv$kind)
      res$default_namespace <- self$namespace
      list(resource = res, name = r$name)
    },

    #' @description One-line-per-field summary (context, server, namespace,
    #'   user).
    #' @param ... Ignored.
    format = function(...) {
      cfg <- self$client$configuration
      c("<Kube>",
        paste0("  context:   ", cfg$context_name %||% "-"),
        paste0("  server:    ", cfg$host %||% "-"),
        paste0("  namespace: ", self$namespace %||% "-"),
        paste0("  user:      ", self$user %||% auth_kind(cfg)))
    },

    #' @description Print the summary from `$format()`.
    #' @param ... Ignored.
    print = function(...) {
      cat(self$format(), sep = "\n")
      invisible(self)
    }
  ),

  private = list(
    # Resolve a resource name (e.g. "po", "deployment", "sites") to
    # {apiVersion, kind}: built-in table first, then API discovery.
    gvk_for = function(x) {
      if (is.list(x) && !is.null(x$apiVersion) && !is.null(x$kind)) return(x)
      key <- tolower(as.character(x))
      hit <- KIND_ALIASES[[key]]
      if (!is.null(hit)) return(hit)
      self$dynamic$resolve(x)
    }
  )
)

# Name of the kubeconfig user behind `context`, or NULL.
kubeconfig_user <- function(config_file, context) {
  if (is.null(context)) return(NULL)
  tryCatch({
    ctxs <- list_kube_config_contexts(config_file)
    if (is.data.frame(ctxs)) {
      u <- ctxs$user[ctxs$name == context]
      return(if (length(u)) as.character(u[1]) else NULL)
    }
    for (c in ctxs$contexts %||% list()) {
      if (identical(c$name, context)) return(c$context$user)
    }
    NULL
  }, error = function(e) NULL)
}

auth_kind <- function(cfg) {
  if (!is.null(cfg$exec)) return("(exec plugin)")
  if (!is.null(cfg$cert_file)) return("(client certificate)")
  if (!is.null(cfg$token_file) || length(cfg$api_key)) return("(bearer token)")
  if (!is.null(cfg$username)) return(cfg$username)
  "-"
}

# Parse a resource reference. Returns a list with:
#   * alias                - a name like "pods" (if the user gave no apiVersion)
#   * api_version_kind     - list(apiVersion, kind) (if the user gave one)
#   * name                 - element after the last `/` of the type, if present
parse_ref <- function(ref) {
  if (is.null(ref)) stop("ref is NULL", call. = FALSE)
  if (is.list(ref) && !is.null(ref$apiVersion) && !is.null(ref$kind)) {
    return(list(api_version_kind = ref, name = NULL))
  }
  if (length(ref) == 2 && is.null(names(ref)) && is.character(ref)) {
    return(list(api_version_kind = list(apiVersion = ref[[1]], kind = ref[[2]]),
                name = NULL))
  }
  if (!is.character(ref) || length(ref) != 1 || is.na(ref) || !nzchar(ref)) {
    stop("A resource reference must be a single string such as \"pods\", ",
         "\"deployment/web\" or \"apps/v1:Deployment\".", call. = FALSE)
  }
  s <- ref
  # "group/version:Kind[/name]" only when the part before the first ":" is
  # a group/version: names such as "clusterrole/system:node" have colons too.
  gv_prefix <- "^([a-z0-9]([-a-z0-9.]*[a-z0-9])?/)?v[0-9]+((alpha|beta)[0-9]+)?:"
  if (grepl(gv_prefix, s)) {
    # "group/version:Kind" or "group/version:Kind/name"
    gv <- sub(":.*$", "", s)
    rest <- sub("^[^:]*:", "", s)
    name <- NULL
    if (grepl("/", rest, fixed = TRUE)) {
      name <- sub("^[^/]*/", "", rest)
      rest <- sub("/.*$", "", rest)
    }
    return(list(api_version_kind = list(apiVersion = gv, kind = rest),
                name = name))
  }
  name <- NULL
  if (grepl("/", s, fixed = TRUE)) {
    name <- sub("^[^/]*/", "", s)
    s <- sub("/.*$", "", s)
  }
  list(alias = s, name = name)
}

# Built-in resource names for the most-used resources, so common references
# need no discovery round-trip. Mirrors `kubectl api-resources` for the core
# API plus the common workload, networking and RBAC resources. The
# group-version is pinned to the stable choice; anything else resolves
# through discovery (DynamicClient$resolve()).
KIND_ALIASES <- local({
  e <- list()
  add <- function(a, ...) {
    out <- list(...)
    for (al in a) e[[al]] <<- out  # `<<-` so the outer `e` is mutated, not a
                                    # function-local copy.
  }

  # core/v1
  add(c("pod", "pods", "po"),                       apiVersion = "v1", kind = "Pod")
  add(c("service", "services", "svc"),              apiVersion = "v1", kind = "Service")
  add(c("namespace", "namespaces", "ns"),           apiVersion = "v1", kind = "Namespace")
  add(c("node", "nodes", "no"),                     apiVersion = "v1", kind = "Node")
  add(c("configmap", "configmaps", "cm"),           apiVersion = "v1", kind = "ConfigMap")
  add(c("secret", "secrets"),                       apiVersion = "v1", kind = "Secret")
  add(c("event", "events", "ev"),                   apiVersion = "v1", kind = "Event")
  add(c("endpoint", "endpoints", "ep"),             apiVersion = "v1", kind = "Endpoints")
  add(c("serviceaccount", "serviceaccounts", "sa"), apiVersion = "v1", kind = "ServiceAccount")
  add(c("persistentvolume", "persistentvolumes", "pv"),
      apiVersion = "v1", kind = "PersistentVolume")
  add(c("persistentvolumeclaim", "persistentvolumeclaims", "pvc"),
      apiVersion = "v1", kind = "PersistentVolumeClaim")
  add(c("resourcequota", "resourcequotas", "quota"), apiVersion = "v1", kind = "ResourceQuota")
  add(c("limitrange", "limitranges", "limits"),     apiVersion = "v1", kind = "LimitRange")
  add(c("replicationcontroller", "replicationcontrollers", "rc"),
      apiVersion = "v1", kind = "ReplicationController")

  # apps/v1
  add(c("deployment", "deployments", "deploy"),     apiVersion = "apps/v1", kind = "Deployment")
  add(c("statefulset", "statefulsets", "sts"),      apiVersion = "apps/v1", kind = "StatefulSet")
  add(c("daemonset", "daemonsets", "ds"),           apiVersion = "apps/v1", kind = "DaemonSet")
  add(c("replicaset", "replicasets", "rs"),         apiVersion = "apps/v1", kind = "ReplicaSet")

  # batch/v1
  add(c("job", "jobs"),                             apiVersion = "batch/v1", kind = "Job")
  add(c("cronjob", "cronjobs", "cj"),               apiVersion = "batch/v1", kind = "CronJob")

  # networking.k8s.io/v1
  add(c("ingress", "ingresses", "ing"),
      apiVersion = "networking.k8s.io/v1", kind = "Ingress")
  add(c("ingressclass", "ingressclasses"),
      apiVersion = "networking.k8s.io/v1", kind = "IngressClass")
  add(c("networkpolicy", "networkpolicies", "netpol"),
      apiVersion = "networking.k8s.io/v1", kind = "NetworkPolicy")

  # rbac.authorization.k8s.io/v1
  add(c("role", "roles"),
      apiVersion = "rbac.authorization.k8s.io/v1", kind = "Role")
  add(c("rolebinding", "rolebindings"),
      apiVersion = "rbac.authorization.k8s.io/v1", kind = "RoleBinding")
  add(c("clusterrole", "clusterroles"),
      apiVersion = "rbac.authorization.k8s.io/v1", kind = "ClusterRole")
  add(c("clusterrolebinding", "clusterrolebindings"),
      apiVersion = "rbac.authorization.k8s.io/v1", kind = "ClusterRoleBinding")

  # autoscaling/v2
  add(c("horizontalpodautoscaler", "horizontalpodautoscalers", "hpa"),
      apiVersion = "autoscaling/v2", kind = "HorizontalPodAutoscaler")

  # policy/v1
  add(c("poddisruptionbudget", "poddisruptionbudgets", "pdb"),
      apiVersion = "policy/v1", kind = "PodDisruptionBudget")

  # storage.k8s.io/v1
  add(c("storageclass", "storageclasses", "sc"),
      apiVersion = "storage.k8s.io/v1", kind = "StorageClass")

  # apiextensions.k8s.io/v1
  add(c("customresourcedefinition", "customresourcedefinitions", "crd"),
      apiVersion = "apiextensions.k8s.io/v1", kind = "CustomResourceDefinition")

  e
})
