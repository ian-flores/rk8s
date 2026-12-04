# V1SecretReference

SecretReference represents a Secret Reference. It has enough information
to retrieve secret in any namespace

## Constructor


    V1SecretReference$new(name = NULL, namespace = NULL)
    x <- V1SecretReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String.

- `namespace`:

  String.
