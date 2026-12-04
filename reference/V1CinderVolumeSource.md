# V1CinderVolumeSource

Represents a cinder volume resource in Openstack. A Cinder volume must
exist before mounting to a container. The volume must also be in the
same region as the kubelet. Cinder volumes support ownership management
and SELinux relabeling.

## Constructor


    V1CinderVolumeSource$new(fs_type = NULL, read_only = NULL,
      secret_ref = NULL, volume_id = NULL)
    x <- V1CinderVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `read_only`:

  Logical.

- `secret_ref`:

  [V1LocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1LocalObjectReference.md).

- `volume_id`:

  String. Required.
