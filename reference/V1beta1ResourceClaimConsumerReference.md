# V1beta1ResourceClaimConsumerReference

ResourceClaimConsumerReference contains enough information to let you
locate the consumer of a ResourceClaim. The user must be a resource in
the same namespace as the ResourceClaim.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1ResourceClaimConsumerReference$new(api_group = NULL, name = NULL,
      resource = NULL, uid = NULL)
    x <- V1beta1ResourceClaimConsumerReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_group`:

  String.

- `name`:

  String. Required.

- `resource`:

  String. Required.

- `uid`:

  String. Required.
