# V1alpha2LeaseCandidateSpec

LeaseCandidateSpec is a specification of a Lease.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha2LeaseCandidateSpec$new(binary_version = NULL,
      emulation_version = NULL, lease_name = NULL, ping_time = NULL,
      renew_time = NULL, strategy = NULL)
    x <- V1alpha2LeaseCandidateSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `binary_version`:

  String. Required.

- `emulation_version`:

  String.

- `lease_name`:

  String. Required.

- `ping_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).

- `renew_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).

- `strategy`:

  String. Required.
