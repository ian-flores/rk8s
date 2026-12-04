# V1PersistentVolumeSpec

PersistentVolumeSpec is the specification of a persistent volume.

## Constructor


    V1PersistentVolumeSpec$new(access_modes = NULL,
      aws_elastic_block_store = NULL, azure_disk = NULL, azure_file = NULL,
      capacity = NULL, cephfs = NULL, cinder = NULL, claim_ref = NULL,
      csi = NULL, fc = NULL, flex_volume = NULL, flocker = NULL,
      gce_persistent_disk = NULL, glusterfs = NULL, host_path = NULL,
      iscsi = NULL, local = NULL, mount_options = NULL, nfs = NULL,
      node_affinity = NULL, persistent_volume_reclaim_policy = NULL,
      photon_persistent_disk = NULL, portworx_volume = NULL, quobyte = NULL,
      rbd = NULL, scale_io = NULL, storage_class_name = NULL,
      storageos = NULL, volume_attributes_class_name = NULL,
      volume_mode = NULL, vsphere_volume = NULL)
    x <- V1PersistentVolumeSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `access_modes`:

  List of strings.

- `aws_elastic_block_store`:

  [V1AWSElasticBlockStoreVolumeSource](https://ian-flores.github.io/rk8s/reference/V1AWSElasticBlockStoreVolumeSource.md).

- `azure_disk`:

  [V1AzureDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1AzureDiskVolumeSource.md).

- `azure_file`:

  [V1AzureFilePersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1AzureFilePersistentVolumeSource.md).

- `capacity`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `cephfs`:

  [V1CephFSPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1CephFSPersistentVolumeSource.md).

- `cinder`:

  [V1CinderPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1CinderPersistentVolumeSource.md).

- `claim_ref`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `csi`:

  [V1CSIPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1CSIPersistentVolumeSource.md).

- `fc`:

  [V1FCVolumeSource](https://ian-flores.github.io/rk8s/reference/V1FCVolumeSource.md).

- `flex_volume`:

  [V1FlexPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1FlexPersistentVolumeSource.md).

- `flocker`:

  [V1FlockerVolumeSource](https://ian-flores.github.io/rk8s/reference/V1FlockerVolumeSource.md).

- `gce_persistent_disk`:

  [V1GCEPersistentDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1GCEPersistentDiskVolumeSource.md).

- `glusterfs`:

  [V1GlusterfsPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1GlusterfsPersistentVolumeSource.md).

- `host_path`:

  [V1HostPathVolumeSource](https://ian-flores.github.io/rk8s/reference/V1HostPathVolumeSource.md).

- `iscsi`:

  [V1ISCSIPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ISCSIPersistentVolumeSource.md).

- `local`:

  [V1LocalVolumeSource](https://ian-flores.github.io/rk8s/reference/V1LocalVolumeSource.md).

- `mount_options`:

  List of strings.

- `nfs`:

  [V1NFSVolumeSource](https://ian-flores.github.io/rk8s/reference/V1NFSVolumeSource.md).

- `node_affinity`:

  [V1VolumeNodeAffinity](https://ian-flores.github.io/rk8s/reference/V1VolumeNodeAffinity.md).

- `persistent_volume_reclaim_policy`:

  String.

- `photon_persistent_disk`:

  [V1PhotonPersistentDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1PhotonPersistentDiskVolumeSource.md).

- `portworx_volume`:

  [V1PortworxVolumeSource](https://ian-flores.github.io/rk8s/reference/V1PortworxVolumeSource.md).

- `quobyte`:

  [V1QuobyteVolumeSource](https://ian-flores.github.io/rk8s/reference/V1QuobyteVolumeSource.md).

- `rbd`:

  [V1RBDPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1RBDPersistentVolumeSource.md).

- `scale_io`:

  [V1ScaleIOPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ScaleIOPersistentVolumeSource.md).

- `storage_class_name`:

  String.

- `storageos`:

  [V1StorageOSPersistentVolumeSource](https://ian-flores.github.io/rk8s/reference/V1StorageOSPersistentVolumeSource.md).

- `volume_attributes_class_name`:

  String.

- `volume_mode`:

  String.

- `vsphere_volume`:

  [V1VsphereVirtualDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1VsphereVirtualDiskVolumeSource.md).
