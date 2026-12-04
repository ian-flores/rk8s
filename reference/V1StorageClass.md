# V1StorageClass

StorageClass describes the parameters for a class of storage for which
PersistentVolumes can be dynamically provisioned.

## Details

StorageClasses are non-namespaced; the name of the storage class
according to etcd is in ObjectMeta.Name.

## Constructor


    V1StorageClass$new(allow_volume_expansion = NULL,
      allowed_topologies = NULL, api_version = NULL, kind = NULL,
      metadata = NULL, mount_options = NULL, parameters = NULL,
      provisioner = NULL, reclaim_policy = NULL, volume_binding_mode = NULL)
    x <- V1StorageClass$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allow_volume_expansion`:

  Logical.

- `allowed_topologies`:

  List of
  [V1TopologySelectorTerm](https://ian-flores.github.io/rk8s/reference/V1TopologySelectorTerm.md).

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `mount_options`:

  List of strings.

- `parameters`:

  Named list of strings.

- `provisioner`:

  String. Required.

- `reclaim_policy`:

  String.

- `volume_binding_mode`:

  String.
