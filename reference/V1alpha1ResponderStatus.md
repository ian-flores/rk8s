# V1alpha1ResponderStatus

ResponderStatus represents the last observed status of the eviction
process of the responder. It should be only updated by the designated
responder whose name is .name field.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1ResponderStatus$new(completion_time = NULL,
      expected_completion_time = NULL, heartbeat_time = NULL,
      message = NULL, name = NULL, start_time = NULL)
    x <- V1alpha1ResponderStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `completion_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `expected_completion_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `heartbeat_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `name`:

  String. Required.

- `start_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
