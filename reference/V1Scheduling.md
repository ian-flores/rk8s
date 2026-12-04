# V1Scheduling

Scheduling specifies the scheduling constraints for nodes supporting a
RuntimeClass.

## Constructor


    V1Scheduling$new(node_selector = NULL, tolerations = NULL)
    x <- V1Scheduling$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `node_selector`:

  Named list of strings.

- `tolerations`:

  List of
  [V1Toleration](https://ian-flores.github.io/rk8s/reference/V1Toleration.md).
