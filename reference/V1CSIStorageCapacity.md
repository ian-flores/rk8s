# V1CSIStorageCapacity

CSIStorageCapacity stores the result of one CSI GetCapacity call. For a
given StorageClass, this describes the available capacity in a
particular topology segment. This can be used when considering where to
instantiate new PersistentVolumes.

## Details

For example this can express things like: - StorageClass "standard" has
"1234 GiB" available in "topology.kubernetes.io/zone=us-east1" -
StorageClass "localssd" has "10 GiB" available in
"kubernetes.io/hostname=knode-abc123"

The following three cases all imply that no capacity is available for a
certain combination: - no object exists with suitable topology and
storage class name - such an object exists, but the capacity is unset -
such an object exists, but the capacity is zero

The producer of these objects can decide which approach is more
suitable.

They are consumed by the kube-scheduler when a CSI driver opts into
capacity-aware scheduling with CSIDriverSpec.StorageCapacity. The
scheduler compares the MaximumVolumeSize against the requested size of
pending volumes to filter out unsuitable nodes. If MaximumVolumeSize is
unset, it falls back to a comparison against the less precise Capacity.
If that is also unset, the scheduler assumes that capacity is
insufficient and tries some other node.

## Constructor


    V1CSIStorageCapacity$new(api_version = NULL, capacity = NULL,
      kind = NULL, maximum_volume_size = NULL, metadata = NULL,
      node_topology = NULL, storage_class_name = NULL)
    x <- V1CSIStorageCapacity$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `capacity`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `kind`:

  String.

- `maximum_volume_size`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `node_topology`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `storage_class_name`:

  String. Required.
