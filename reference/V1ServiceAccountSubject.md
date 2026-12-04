# V1ServiceAccountSubject

ServiceAccountSubject holds detailed information for
service-account-kind subject.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1ServiceAccountSubject$new(name = NULL, namespace = NULL)
    x <- V1ServiceAccountSubject$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `namespace`:

  String. Required.
