# V1alpha1EvictionRequestSpec

EvictionRequestSpec is a specification of an EvictionRequest.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionRequestSpec$new(intent = NULL, requester = NULL,
      target = NULL)
    x <- V1alpha1EvictionRequestSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `intent`:

  String. Required.

- `requester`:

  String. Required.

- `target`:

  [V1alpha1EvictionRequestTarget](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionRequestTarget.md).
  Required.
