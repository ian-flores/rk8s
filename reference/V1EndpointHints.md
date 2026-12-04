# V1EndpointHints

EndpointHints provides hints describing how an endpoint should be
consumed.

## Constructor


    V1EndpointHints$new(for_nodes = NULL, for_zones = NULL)
    x <- V1EndpointHints$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `for_nodes`:

  List of
  [V1ForNode](https://ian-flores.github.io/rk8s/reference/V1ForNode.md).

- `for_zones`:

  List of
  [V1ForZone](https://ian-flores.github.io/rk8s/reference/V1ForZone.md).
