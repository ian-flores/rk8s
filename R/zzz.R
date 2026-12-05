#' Model classes
#'
#' Each Kubernetes object type has a model class, such as [V1Pod] or
#' [V1Deployment], generated from the Kubernetes OpenAPI specification.
#' Their fields use snake_case names (`api_version`, `restart_policy`);
#' `to_list()` converts back to the camelCase JSON keys the API uses.
#'
#' * `Class$new(...)` creates an object from its fields. Fields holding
#'   other objects take model objects too, and lists of them.
#' * `Class$from_list(x)` builds an object, and the objects inside it, from
#'   a list parsed from JSON or YAML.
#' * `x$to_list()` returns the list to send to the API. Unset fields are
#'   left out.
#' * `x$clone(deep = TRUE)` copies an object.
#'
#' Fields that the class doesn't know, because the cluster runs a newer
#' Kubernetes than the classes were generated from, are kept in
#' `x$.unknown` and written back by `to_list()`. Reading an object and
#' writing it back never drops them. [kube_version()] compares the two
#' releases.
#'
#' The typed API classes, such as `CoreV1Api`, return model objects. The
#' verbs ([kube_get()] and friends) return plain lists instead.
#'
#' @examples
#' pod <- V1Pod$new(
#'   metadata = V1ObjectMeta$new(name = "web"),
#'   spec = V1PodSpec$new(containers = list(
#'     V1Container$new(name = "web", image = "nginx:1.27")
#'   ))
#' )
#' str(pod$to_list())
#'
#' same <- V1Pod$from_list(pod$to_list())
#' same$spec$containers[[1]]$image
#' @name rk8s_models
NULL

#' API classes
#'
#' Each Kubernetes API group and version has a typed client class, such as
#' [CoreV1Api] or [AppsV1Api], generated from the Kubernetes OpenAPI
#' specification. Its methods are named after the operations of the
#' official Python client: `CoreV1Api$new()$list_namespaced_pod("default")`.
#'
#' Methods take these arguments:
#'
#' * Path parameters, such as `name` and `namespace`, come first and are
#'   required.
#' * `body`, for operations that send an object: a model object (such as
#'   a [V1Pod]) or a plain list in the API's JSON shape.
#' * Query parameters, in snake_case (`label_selector` is the
#'   `labelSelector` parameter of the Kubernetes API reference), default to
#'   `NULL`, which leaves them out of the request. A query parameter with
#'   the same name as a path parameter gets a `_query` suffix.
#' * `content_type`, for patch operations: the patch format, by default
#'   `"application/strategic-merge-patch+json"`;
#'   `"application/merge-patch+json"`, `"application/json-patch+json"` and
#'   `"application/apply-patch+yaml"` (server-side apply) also work.
#'
#' Methods return model objects, or the parsed response for operations
#' without a typed response. Errors are classed conditions; see
#' [rk8s-conditions]. The verbs ([kube_get()] and friends) cover most
#' everyday work with less ceremony.
#'
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' api <- CoreV1Api$new(ApiClient$new(load_kube_config(sample)))
#' \dontrun{
#' # Needs a cluster to talk to:
#' pods <- api$list_namespaced_pod("default", label_selector = "app=web")
#' }
#' @name rk8s_api_classes
NULL

# R6 methods are built inside functions and use `self`.
utils::globalVariables("self")

.onLoad <- function(libname, pkgname) {
  bind_generated_classes(topenv())
}
