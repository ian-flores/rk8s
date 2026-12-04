# V1VolumeHealthCondition

VolumeHealthCondition represents an adverse health condition reported
for a volume.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1VolumeHealthCondition$new(message = NULL, reason = NULL,
      status = NULL)
    x <- V1VolumeHealthCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `message`:

  String.

- `reason`:

  String. Required.

- `status`:

  String. Required.
