# V1Endpoint

Endpoint represents a single logical "backend" implementing a service.

## Constructor


    V1Endpoint$new(addresses = NULL, conditions = NULL,
      deprecated_topology = NULL, hints = NULL, hostname = NULL,
      node_name = NULL, target_ref = NULL, zone = NULL)
    x <- V1Endpoint$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `addresses`:

  List of strings. Required.

- `conditions`:

  [V1EndpointConditions](https://ian-flores.github.io/rk8s/reference/V1EndpointConditions.md).

- `deprecated_topology`:

  Named list of strings.

- `hints`:

  [V1EndpointHints](https://ian-flores.github.io/rk8s/reference/V1EndpointHints.md).

- `hostname`:

  String.

- `node_name`:

  String.

- `target_ref`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `zone`:

  String.
