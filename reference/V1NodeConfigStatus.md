# V1NodeConfigStatus

NodeConfigStatus describes the status of the config assigned by
Node.Spec.ConfigSource.

## Constructor


    V1NodeConfigStatus$new(active = NULL, assigned = NULL, error = NULL,
      last_known_good = NULL)
    x <- V1NodeConfigStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `active`:

  [V1NodeConfigSource](https://ian-flores.github.io/rk8s/reference/V1NodeConfigSource.md).

- `assigned`:

  [V1NodeConfigSource](https://ian-flores.github.io/rk8s/reference/V1NodeConfigSource.md).

- `error`:

  String.

- `last_known_good`:

  [V1NodeConfigSource](https://ian-flores.github.io/rk8s/reference/V1NodeConfigSource.md).
