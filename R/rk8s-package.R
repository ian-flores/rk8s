#' rk8s: a client for the Kubernetes API
#'
#' rk8s talks to a Kubernetes cluster from R. It has three layers:
#'
#' * Verbs on a [kube()] session for everyday work: [kube_get()],
#'   [kube_apply()], [kube_create()], [kube_patch()], [kube_delete()],
#'   [kube_scale()], [kube_logs()], [kube_watch()], [kube_exec()] and
#'   [kube_port_forward()]. They take manifests as YAML or R lists, and
#'   resolve resource names (custom resources included) through API
#'   discovery; see [kube_resources()].
#' * Building blocks for controllers: [Watch], [Informer], [WorkQueue],
#'   [run_as_leader()], and a [Manager] that runs reconcile functions.
#'   [use_operator()] writes an operator project to start from.
#' * Typed API classes (`CoreV1Api`, ...) and model classes (`V1Pod`, ...)
#'   generated from the Kubernetes 1.37 OpenAPI specification, with method
#'   names matching the official Python client; see [rk8s_models]. API
#'   groups they don't cover are reachable through the verbs and
#'   [DynamicClient].
#'
#' Connection settings come from a kubeconfig ([load_kube_config()]) or the
#' in-cluster ServiceAccount ([load_incluster_config()]). Errors are classed
#' conditions; see [rk8s-conditions].
#'
#' The generated files (`R/gen_*.R`) are written by `tools/gen/generate.R`
#' in the source repository; edit the generator, not those files.
#'
#' @keywords internal
"_PACKAGE"
