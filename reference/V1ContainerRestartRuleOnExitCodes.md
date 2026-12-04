# V1ContainerRestartRuleOnExitCodes

ContainerRestartRuleOnExitCodes describes the condition for handling an
exited container based on its exit codes.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1ContainerRestartRuleOnExitCodes$new(operator = NULL, values = NULL)
    x <- V1ContainerRestartRuleOnExitCodes$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `operator`:

  String. Required.

- `values`:

  List of integers.
