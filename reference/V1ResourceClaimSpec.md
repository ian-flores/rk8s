# V1ResourceClaimSpec

ResourceClaimSpec defines what is being requested in a ResourceClaim and
how to configure it.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1ResourceClaimSpec$new(devices = NULL)
    x <- V1ResourceClaimSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `devices`:

  [V1DeviceClaim](https://ian-flores.github.io/rk8s/reference/V1DeviceClaim.md).
