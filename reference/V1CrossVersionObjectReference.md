# V1CrossVersionObjectReference

CrossVersionObjectReference contains enough information to let you
identify the referred resource.

## Constructor


    V1CrossVersionObjectReference$new(api_version = NULL, kind = NULL,
      name = NULL)
    x <- V1CrossVersionObjectReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String. Required.

- `name`:

  String. Required.
