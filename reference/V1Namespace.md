# V1Namespace

Namespace provides a scope for Names. Use of multiple namespaces is
optional.

## Constructor


    V1Namespace$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1Namespace$from_list(list(...))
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

  [V1NamespaceSpec](https://ian-flores.github.io/rk8s/reference/V1NamespaceSpec.md).

- `status`:

  [V1NamespaceStatus](https://ian-flores.github.io/rk8s/reference/V1NamespaceStatus.md).
