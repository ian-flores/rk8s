# V1LeaseSpec

LeaseSpec is a specification of a Lease.

## Constructor


    V1LeaseSpec$new(acquire_time = NULL, holder_identity = NULL,
      lease_duration_seconds = NULL, lease_transitions = NULL,
      preferred_holder = NULL, renew_time = NULL, strategy = NULL)
    x <- V1LeaseSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `acquire_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).

- `holder_identity`:

  String.

- `lease_duration_seconds`:

  Integer.

- `lease_transitions`:

  Integer.

- `preferred_holder`:

  String.

- `renew_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).

- `strategy`:

  String.
