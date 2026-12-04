# V1alpha3TypedLocalObjectReference

TypedLocalObjectReference allows to reference typed object inside the
same namespace.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3TypedLocalObjectReference$new(api_group = NULL, kind = NULL,
      name = NULL)
    x <- V1alpha3TypedLocalObjectReference$from_list(list(...))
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
