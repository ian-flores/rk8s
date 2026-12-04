# V1ModifyVolumeStatus

ModifyVolumeStatus represents the status object of
ControllerModifyVolume operation

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1ModifyVolumeStatus$new(status = NULL,
      target_volume_attributes_class_name = NULL)
    x <- V1ModifyVolumeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `status`:

  String. Required.

- `target_volume_attributes_class_name`:

  String.
