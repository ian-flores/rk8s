# V1QueuingConfiguration

QueuingConfiguration holds the configuration parameters for queuing

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1QueuingConfiguration$new(hand_size = NULL, queue_length_limit = NULL,
      queues = NULL)
    x <- V1QueuingConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hand_size`:

  Integer.

- `queue_length_limit`:

  Integer.

- `queues`:

  Integer.
