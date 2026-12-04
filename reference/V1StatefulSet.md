# V1StatefulSet

StatefulSet represents a set of pods with consistent identities.
Identities are defined as: - Network: A single stable DNS and
hostname. - Storage: As many VolumeClaims as requested.

## Details

The StatefulSet guarantees that a given network identity will always map
to the same storage identity.

## Constructor


    V1StatefulSet$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1StatefulSet$from_list(list(...))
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

- `spec`:

  [V1StatefulSetSpec](https://ian-flores.github.io/rk8s/reference/V1StatefulSetSpec.md).
  Required.

- `status`:

  [V1StatefulSetStatus](https://ian-flores.github.io/rk8s/reference/V1StatefulSetStatus.md).
