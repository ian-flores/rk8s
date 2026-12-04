# V1PodFailurePolicyOnExitCodesRequirement

PodFailurePolicyOnExitCodesRequirement describes the requirement for
handling a failed pod based on its container exit codes. In particular,
it lookups the .state.terminated.exitCode for each app container and
init container status, represented by the .status.containerStatuses and
.status.initContainerStatuses fields in the Pod status, respectively.
Containers completed with success (exit code 0) are excluded from the
requirement check.

## Constructor


    V1PodFailurePolicyOnExitCodesRequirement$new(container_name = NULL,
      operator = NULL, values = NULL)
    x <- V1PodFailurePolicyOnExitCodesRequirement$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_name`:

  String.

- `operator`:

  String. Required.

- `values`:

  List of integers. Required.
