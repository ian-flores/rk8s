# V1Status

Status is a return value for calls that don't return other objects.

## Constructor


    V1Status$new(api_version = NULL, code = NULL, details = NULL,
      kind = NULL, message = NULL, metadata = NULL, reason = NULL,
      status = NULL)
    x <- V1Status$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `code`:

  Integer.

- `details`:

  [V1StatusDetails](https://ian-flores.github.io/rk8s/reference/V1StatusDetails.md).

- `kind`:

  String.

- `message`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).

- `reason`:

  String.

- `status`:

  String.
