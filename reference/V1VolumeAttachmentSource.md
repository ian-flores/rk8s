# V1VolumeAttachmentSource

VolumeAttachmentSource represents a volume that should be attached.
Right now only PersistentVolumes can be attached via external attacher,
in the future we may allow also inline volumes in pods. Exactly one
member can be set.

## Constructor


    V1VolumeAttachmentSource$new(inline_volume_spec = NULL,
      persistent_volume_name = NULL)
    x <- V1VolumeAttachmentSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `inline_volume_spec`:

  [V1PersistentVolumeSpec](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeSpec.md).

- `persistent_volume_name`:

  String.
