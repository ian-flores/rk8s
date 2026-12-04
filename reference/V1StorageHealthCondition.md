# V1StorageHealthCondition

StorageHealthCondition represents an adverse health condition reported
by a CSI driver for its storage backend on a node.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1StorageHealthCondition$new(access_mode = NULL,
      last_transition_time = NULL, message = NULL, reason = NULL,
      status = NULL, volume_mode = NULL)
    x <- V1StorageHealthCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `access_mode`:

  String.

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `reason`:

  String. Required.

- `status`:

  String. Required.

- `volume_mode`:

  String.
