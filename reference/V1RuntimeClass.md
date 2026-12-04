# V1RuntimeClass

RuntimeClass defines a class of container runtime supported in the
cluster. The RuntimeClass is used to determine which container runtime
is used to run all containers in a pod. RuntimeClasses are manually
defined by a user or cluster provisioner, and referenced in the PodSpec.
The Kubelet is responsible for resolving the RuntimeClassName reference
before running the pod. For more details, see
https://kubernetes.io/docs/concepts/containers/runtime-class/

## Constructor


    V1RuntimeClass$new(api_version = NULL, handler = NULL, kind = NULL,
      metadata = NULL, overhead = NULL, scheduling = NULL)
    x <- V1RuntimeClass$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `handler`:

  String. Required.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `overhead`:

  [V1Overhead](https://ian-flores.github.io/rk8s/reference/V1Overhead.md).

- `scheduling`:

  [V1Scheduling](https://ian-flores.github.io/rk8s/reference/V1Scheduling.md).
