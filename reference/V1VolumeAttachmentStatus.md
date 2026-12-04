# V1VolumeAttachmentStatus

VolumeAttachmentStatus is the status of a VolumeAttachment request.

## Constructor


    V1VolumeAttachmentStatus$new(attach_error = NULL, attached = NULL,
      attachment_metadata = NULL, detach_error = NULL)
    x <- V1VolumeAttachmentStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `attach_error`:

  [V1VolumeError](https://ian-flores.github.io/rk8s/reference/V1VolumeError.md).

- `attached`:

  Logical. Required.

- `attachment_metadata`:

  Named list of strings.

- `detach_error`:

  [V1VolumeError](https://ian-flores.github.io/rk8s/reference/V1VolumeError.md).
