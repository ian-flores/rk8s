# V1ContainerRestartRule

ContainerRestartRule describes how a container exit is handled.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1ContainerRestartRule$new(action = NULL, exit_codes = NULL)
    x <- V1ContainerRestartRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `action`:

  String. Required.

- `exit_codes`:

  [V1ContainerRestartRuleOnExitCodes](https://ian-flores.github.io/rk8s/reference/V1ContainerRestartRuleOnExitCodes.md).
