# V1EvictionResponder

EvictionResponder allows you to specify the responder reacting to an
Eviction. Responders should observe and communicate through the Eviction
Resource API to help with the graceful eviction of a target (e.g.
termination of a pod).

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1EvictionResponder$new(name = NULL, priority = NULL)
    x <- V1EvictionResponder$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `priority`:

  Integer. Required.
