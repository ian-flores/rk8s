# V1StatusCause

StatusCause provides more information about an api.Status failure,
including cases when multiple errors are encountered.

## Constructor


    V1StatusCause$new(field = NULL, message = NULL, reason = NULL)
    x <- V1StatusCause$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `field`:

  String.

- `message`:

  String.

- `reason`:

  String.
