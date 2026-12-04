# V1SecretEnvSource

SecretEnvSource selects a Secret to populate the environment variables
with.

## Details

The contents of the target Secret's Data field will represent the
key-value pairs as environment variables.

## Constructor


    V1SecretEnvSource$new(name = NULL, optional = NULL)
    x <- V1SecretEnvSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String.

- `optional`:

  Logical.
