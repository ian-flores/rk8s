# V1CSINodeDriver

CSINodeDriver holds information about the specification of one CSI
driver installed on a node

## Constructor


    V1CSINodeDriver$new(allocatable = NULL, name = NULL, node_id = NULL,
      topology_keys = NULL)
    x <- V1CSINodeDriver$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocatable`:

  [V1VolumeNodeResources](https://ian-flores.github.io/rk8s/reference/V1VolumeNodeResources.md).

- `name`:

  String. Required.

- `node_id`:

  String. Required.

- `topology_keys`:

  List of strings.
