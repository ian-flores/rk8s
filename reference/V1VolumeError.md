# V1VolumeError

VolumeError captures an error encountered during a volume operation.

## Constructor


    V1VolumeError$new(error_code = NULL, message = NULL, time = NULL)
    x <- V1VolumeError$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `error_code`:

  Integer.

- `message`:

  String.

- `time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
