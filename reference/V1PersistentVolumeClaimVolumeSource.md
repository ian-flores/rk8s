# V1PersistentVolumeClaimVolumeSource

PersistentVolumeClaimVolumeSource references the user's PVC in the same
namespace. This volume finds the bound PV and mounts that volume for the
pod. A PersistentVolumeClaimVolumeSource is, essentially, a wrapper
around another type of volume that is owned by someone else (the
system).

## Constructor


    V1PersistentVolumeClaimVolumeSource$new(claim_name = NULL,
      read_only = NULL)
    x <- V1PersistentVolumeClaimVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `claim_name`:

  String. Required.

- `read_only`:

  Logical.
