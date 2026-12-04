# V1Volume

Volume represents a named volume in a pod that may be accessed by any
container in the pod.

## Constructor


    V1Volume$new(aws_elastic_block_store = NULL, azure_disk = NULL,
      azure_file = NULL, cephfs = NULL, cinder = NULL, config_map = NULL,
      csi = NULL, downward_api = NULL, empty_dir = NULL, ephemeral = NULL,
      fc = NULL, flex_volume = NULL, flocker = NULL,
      gce_persistent_disk = NULL, git_repo = NULL, glusterfs = NULL,
      host_path = NULL, image = NULL, iscsi = NULL, name = NULL, nfs = NULL,
      persistent_volume_claim = NULL, photon_persistent_disk = NULL,
      portworx_volume = NULL, projected = NULL, quobyte = NULL, rbd = NULL,
      scale_io = NULL, secret = NULL, storageos = NULL,
      vsphere_volume = NULL)
    x <- V1Volume$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `aws_elastic_block_store`:

  [V1AWSElasticBlockStoreVolumeSource](https://ian-flores.github.io/rk8s/reference/V1AWSElasticBlockStoreVolumeSource.md).

- `azure_disk`:

  [V1AzureDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1AzureDiskVolumeSource.md).

- `azure_file`:

  [V1AzureFileVolumeSource](https://ian-flores.github.io/rk8s/reference/V1AzureFileVolumeSource.md).

- `cephfs`:

  [V1CephFSVolumeSource](https://ian-flores.github.io/rk8s/reference/V1CephFSVolumeSource.md).

- `cinder`:

  [V1CinderVolumeSource](https://ian-flores.github.io/rk8s/reference/V1CinderVolumeSource.md).

- `config_map`:

  [V1ConfigMapVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ConfigMapVolumeSource.md).

- `csi`:

  [V1CSIVolumeSource](https://ian-flores.github.io/rk8s/reference/V1CSIVolumeSource.md).

- `downward_api`:

  [V1DownwardAPIVolumeSource](https://ian-flores.github.io/rk8s/reference/V1DownwardAPIVolumeSource.md).

- `empty_dir`:

  [V1EmptyDirVolumeSource](https://ian-flores.github.io/rk8s/reference/V1EmptyDirVolumeSource.md).

- `ephemeral`:

  [V1EphemeralVolumeSource](https://ian-flores.github.io/rk8s/reference/V1EphemeralVolumeSource.md).

- `fc`:

  [V1FCVolumeSource](https://ian-flores.github.io/rk8s/reference/V1FCVolumeSource.md).

- `flex_volume`:

  [V1FlexVolumeSource](https://ian-flores.github.io/rk8s/reference/V1FlexVolumeSource.md).

- `flocker`:

  [V1FlockerVolumeSource](https://ian-flores.github.io/rk8s/reference/V1FlockerVolumeSource.md).

- `gce_persistent_disk`:

  [V1GCEPersistentDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1GCEPersistentDiskVolumeSource.md).

- `git_repo`:

  [V1GitRepoVolumeSource](https://ian-flores.github.io/rk8s/reference/V1GitRepoVolumeSource.md).

- `glusterfs`:

  [V1GlusterfsVolumeSource](https://ian-flores.github.io/rk8s/reference/V1GlusterfsVolumeSource.md).

- `host_path`:

  [V1HostPathVolumeSource](https://ian-flores.github.io/rk8s/reference/V1HostPathVolumeSource.md).

- `image`:

  [V1ImageVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ImageVolumeSource.md).

- `iscsi`:

  [V1ISCSIVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ISCSIVolumeSource.md).

- `name`:

  String. Required.

- `nfs`:

  [V1NFSVolumeSource](https://ian-flores.github.io/rk8s/reference/V1NFSVolumeSource.md).

- `persistent_volume_claim`:

  [V1PersistentVolumeClaimVolumeSource](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaimVolumeSource.md).

- `photon_persistent_disk`:

  [V1PhotonPersistentDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1PhotonPersistentDiskVolumeSource.md).

- `portworx_volume`:

  [V1PortworxVolumeSource](https://ian-flores.github.io/rk8s/reference/V1PortworxVolumeSource.md).

- `projected`:

  [V1ProjectedVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ProjectedVolumeSource.md).

- `quobyte`:

  [V1QuobyteVolumeSource](https://ian-flores.github.io/rk8s/reference/V1QuobyteVolumeSource.md).

- `rbd`:

  [V1RBDVolumeSource](https://ian-flores.github.io/rk8s/reference/V1RBDVolumeSource.md).

- `scale_io`:

  [V1ScaleIOVolumeSource](https://ian-flores.github.io/rk8s/reference/V1ScaleIOVolumeSource.md).

- `secret`:

  [V1SecretVolumeSource](https://ian-flores.github.io/rk8s/reference/V1SecretVolumeSource.md).

- `storageos`:

  [V1StorageOSVolumeSource](https://ian-flores.github.io/rk8s/reference/V1StorageOSVolumeSource.md).

- `vsphere_volume`:

  [V1VsphereVirtualDiskVolumeSource](https://ian-flores.github.io/rk8s/reference/V1VsphereVirtualDiskVolumeSource.md).
