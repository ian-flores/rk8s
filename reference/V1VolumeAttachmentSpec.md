# V1VolumeAttachmentSpec

VolumeAttachmentSpec is the specification of a VolumeAttachment request.

## Constructor


    V1VolumeAttachmentSpec$new(attacher = NULL, node_name = NULL,
      source = NULL)
    x <- V1VolumeAttachmentSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `attacher`:

  String. Required.

- `node_name`:

  String. Required.

- `source`:

  [V1VolumeAttachmentSource](https://ian-flores.github.io/rk8s/reference/V1VolumeAttachmentSource.md).
  Required.
