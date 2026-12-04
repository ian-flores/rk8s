# V1beta1ParamRef

ParamRef describes how to locate the params to be used as input to
expressions of rules applied by a policy binding.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1beta1ParamRef$new(name = NULL, namespace = NULL,
      parameter_not_found_action = NULL, selector = NULL)
    x <- V1beta1ParamRef$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String.

- `namespace`:

  String.

- `parameter_not_found_action`:

  String.

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
