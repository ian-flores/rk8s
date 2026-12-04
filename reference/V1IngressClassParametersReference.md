# V1IngressClassParametersReference

IngressClassParametersReference identifies an API object. This can be
used to specify a cluster or namespace-scoped resource.

## Constructor


    V1IngressClassParametersReference$new(api_group = NULL, kind = NULL,
      name = NULL, namespace = NULL, scope = NULL)
    x <- V1IngressClassParametersReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_group`:

  String.

- `kind`:

  String. Required.

- `name`:

  String. Required.

- `namespace`:

  String.

- `scope`:

  String.
