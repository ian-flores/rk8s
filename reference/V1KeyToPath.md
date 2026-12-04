# V1KeyToPath

Maps a string key to a path within a volume.

## Constructor


    V1KeyToPath$new(key = NULL, mode = NULL, path = NULL, user = NULL)
    x <- V1KeyToPath$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `key`:

  String. Required.

- `mode`:

  Integer.

- `path`:

  String. Required.

- `user`:

  Integer.
