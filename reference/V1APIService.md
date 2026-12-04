# V1APIService

APIService represents a server for a particular GroupVersion. Name must
be "version.group".

## Constructor


    V1APIService$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1APIService$from_list(list(...))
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

  [V1APIServiceSpec](https://ian-flores.github.io/rk8s/reference/V1APIServiceSpec.md).

- `status`:

  [V1APIServiceStatus](https://ian-flores.github.io/rk8s/reference/V1APIServiceStatus.md).
