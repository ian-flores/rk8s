# V1beta1ParamKind

ParamKind is a tuple of Group Kind and Version.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1beta1ParamKind$new(api_version = NULL, kind = NULL)
    x <- V1beta1ParamKind$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.
