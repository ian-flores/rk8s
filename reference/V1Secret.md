# V1Secret

Secret holds secret data of a certain type. The total bytes of the
values in the Data field must be less than MaxSecretSize bytes.

## Constructor


    V1Secret$new(api_version = NULL, data = NULL, immutable = NULL,
      kind = NULL, metadata = NULL, string_data = NULL, type = NULL)
    x <- V1Secret$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `data`:

  Named list of strings.

- `immutable`:

  Logical.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `string_data`:

  Named list of strings.

- `type`:

  String.
