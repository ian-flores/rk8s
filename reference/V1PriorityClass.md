# V1PriorityClass

PriorityClass defines mapping from a priority class name to the priority
integer value. The value can be any valid integer.

## Constructor


    V1PriorityClass$new(api_version = NULL, description = NULL,
      global_default = NULL, kind = NULL, metadata = NULL,
      preemption_policy = NULL, value = NULL)
    x <- V1PriorityClass$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `description`:

  String.

- `global_default`:

  Logical.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `preemption_policy`:

  String.

- `value`:

  Integer.
