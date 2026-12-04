# V1TokenRequestSpec

TokenRequestSpec contains client provided parameters of a token request.

## Constructor


    V1TokenRequestSpec$new(attestations = NULL, audiences = NULL,
      bound_object_ref = NULL, expiration_seconds = NULL)
    x <- V1TokenRequestSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `attestations`:

  Named list of list of stringss.

- `audiences`:

  List of strings.

- `bound_object_ref`:

  [V1BoundObjectReference](https://ian-flores.github.io/rk8s/reference/V1BoundObjectReference.md).

- `expiration_seconds`:

  Integer.
