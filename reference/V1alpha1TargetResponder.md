# V1alpha1TargetResponder

TargetResponder allows you to specify the responder reacting to the
Eviction. Responders should observe and communicate through the Eviction
API (see .state) to help with the graceful eviction of a target (e.g.
termination of a pod).

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1TargetResponder$new(name = NULL, priority = NULL, state = NULL)
    x <- V1alpha1TargetResponder$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `priority`:

  Integer. Required.

- `state`:

  String. Required.
