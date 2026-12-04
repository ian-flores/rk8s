# V1beta1ResourceClaimSpec

ResourceClaimSpec defines what is being requested in a ResourceClaim and
how to configure it.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1ResourceClaimSpec$new(devices = NULL)
    x <- V1beta1ResourceClaimSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `devices`:

  [V1beta1DeviceClaim](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceClaim.md).
