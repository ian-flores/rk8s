# V1Mutation

Mutation specifies the CEL expression which is used to apply the
Mutation.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1Mutation$new(apply_configuration = NULL, json_patch = NULL,
      patch_type = NULL)
    x <- V1Mutation$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `apply_configuration`:

  [V1ApplyConfiguration](https://ian-flores.github.io/rk8s/reference/V1ApplyConfiguration.md).

- `json_patch`:

  [V1JSONPatch](https://ian-flores.github.io/rk8s/reference/V1JSONPatch.md).

- `patch_type`:

  String. Required.
