# V1AWSElasticBlockStoreVolumeSource

Represents a Persistent Disk resource in AWS.

## Details

An AWS EBS disk must exist before mounting to a container. The disk must
also be in the same AWS zone as the kubelet. An AWS EBS disk can only be
mounted as read/write once. AWS EBS volumes support ownership management
and SELinux relabeling.

## Constructor


    V1AWSElasticBlockStoreVolumeSource$new(fs_type = NULL, partition = NULL,
      read_only = NULL, volume_id = NULL)
    x <- V1AWSElasticBlockStoreVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `partition`:

  Integer.

- `read_only`:

  Logical.

- `volume_id`:

  String. Required.
