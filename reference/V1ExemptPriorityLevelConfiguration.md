# V1ExemptPriorityLevelConfiguration

ExemptPriorityLevelConfiguration describes the configurable aspects of
the handling of exempt requests. In the mandatory exempt configuration
object the values in the fields here can be modified by authorized
users, unlike the rest of the \`spec\`.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1ExemptPriorityLevelConfiguration$new(lendable_percent = NULL,
      nominal_concurrency_shares = NULL)
    x <- V1ExemptPriorityLevelConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `lendable_percent`:

  Integer.

- `nominal_concurrency_shares`:

  Integer.
