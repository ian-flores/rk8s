# V1ResourceHealth

ResourceHealth represents the health of a resource. It has the latest
device health information. This is a part of KEP
https://kep.k8s.io/4680.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1ResourceHealth$new(health = NULL, message = NULL, resource_id = NULL)
    x <- V1ResourceHealth$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `health`:

  String.

- `message`:

  String.

- `resource_id`:

  String. Required.
