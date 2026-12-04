# V1alpha1StorageVersion

Storage version of a specific resource.

## Constructor


    V1alpha1StorageVersion$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1alpha1StorageVersion$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).
  Required.

- `spec`:

  [V1alpha1StorageVersionSpec](https://ian-flores.github.io/rk8s/reference/V1alpha1StorageVersionSpec.md).

- `status`:

  [V1alpha1StorageVersionStatus](https://ian-flores.github.io/rk8s/reference/V1alpha1StorageVersionStatus.md).
