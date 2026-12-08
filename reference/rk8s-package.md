# rk8s: a client for the Kubernetes API

rk8s talks to a Kubernetes cluster from R. It has three layers:

## Details

- Verbs on a
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md)
  session for everyday work:
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md),
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md),
  [`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md),
  [`kube_patch()`](https://ian-flores.github.io/rk8s/reference/kube_patch.md),
  [`kube_delete()`](https://ian-flores.github.io/rk8s/reference/kube_delete.md),
  [`kube_scale()`](https://ian-flores.github.io/rk8s/reference/kube_scale.md),
  [`kube_logs()`](https://ian-flores.github.io/rk8s/reference/kube_logs.md),
  [`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md),
  [`kube_exec()`](https://ian-flores.github.io/rk8s/reference/kube_exec.md)
  and
  [`kube_port_forward()`](https://ian-flores.github.io/rk8s/reference/kube_port_forward.md).
  They take manifests as YAML or R lists, and resolve resource names
  (custom resources included) through API discovery; see
  [`kube_resources()`](https://ian-flores.github.io/rk8s/reference/kube_resources.md).

- Building blocks for controllers:
  [Watch](https://ian-flores.github.io/rk8s/reference/Watch.md),
  [Informer](https://ian-flores.github.io/rk8s/reference/Informer.md),
  [WorkQueue](https://ian-flores.github.io/rk8s/reference/WorkQueue.md),
  [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md),
  and a
  [Manager](https://ian-flores.github.io/rk8s/reference/Manager.md) that
  runs reconcile functions.
  [`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
  writes an operator project to start from.

- Typed API classes (`CoreV1Api`, ...) and model classes (`V1Pod`, ...)
  generated from the Kubernetes 1.37 OpenAPI specification, with method
  names matching the official Python client; see
  [rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md).
  API groups they don't cover are reachable through the verbs and
  [DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md).

Connection settings come from a kubeconfig
([`load_kube_config()`](https://ian-flores.github.io/rk8s/reference/load_kube_config.md))
or the in-cluster ServiceAccount
([`load_incluster_config()`](https://ian-flores.github.io/rk8s/reference/load_incluster_config.md)).
Errors are classed conditions; see
[rk8s-conditions](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md).

The generated files (`R/gen_*.R`) are written by `tools/gen/generate.R`
in the source repository; edit the generator, not those files.

## See also

Useful links:

- <https://ian-flores.github.io/rk8s/>

- <https://github.com/ian-flores/rk8s>

- Report bugs at <https://github.com/ian-flores/rk8s/issues>

## Author

**Maintainer**: Ian Flores Siaca <iflores.siaca@gmail.com> \[copyright
holder\]
