# V1VolumeAttachment

VolumeAttachment captures the intent to attach or detach the specified
volume to/from the specified node.

## Details

VolumeAttachment objects are non-namespaced.

## Constructor


    V1VolumeAttachment$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1VolumeAttachment$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1VolumeAttachmentSpec](https://ian-flores.github.io/rk8s/reference/V1VolumeAttachmentSpec.md).
  Required.

- `status`:

  [V1VolumeAttachmentStatus](https://ian-flores.github.io/rk8s/reference/V1VolumeAttachmentStatus.md).
