# V1alpha1Mutation

Mutation specifies the CEL expression which is used to apply the
Mutation.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha1Mutation$new(apply_configuration = NULL, json_patch = NULL,
      patch_type = NULL)
    x <- V1alpha1Mutation$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `apply_configuration`:

  [V1alpha1ApplyConfiguration](https://ian-flores.github.io/rk8s/reference/V1alpha1ApplyConfiguration.md).

- `json_patch`:

  [V1alpha1JSONPatch](https://ian-flores.github.io/rk8s/reference/V1alpha1JSONPatch.md).

- `patch_type`:

  String. Required.
