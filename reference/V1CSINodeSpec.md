# V1CSINodeSpec

CSINodeSpec holds information about the specification of all CSI drivers
installed on a node

## Constructor


    V1CSINodeSpec$new(drivers = NULL)
    x <- V1CSINodeSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `drivers`:

  List of
  [V1CSINodeDriver](https://ian-flores.github.io/rk8s/reference/V1CSINodeDriver.md).
  Required.
