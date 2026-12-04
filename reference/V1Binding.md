# V1Binding

Binding ties one object to another; for example, a pod is bound to a
node by a scheduler.

## Constructor


    V1Binding$new(api_version = NULL, kind = NULL, metadata = NULL,
      target = NULL)
    x <- V1Binding$from_list(list(...))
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

- `target`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).
  Required.
