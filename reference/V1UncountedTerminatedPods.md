# V1UncountedTerminatedPods

UncountedTerminatedPods holds UIDs of Pods that have terminated but
haven't been accounted in Job status counters.

## Constructor


    V1UncountedTerminatedPods$new(failed = NULL, succeeded = NULL)
    x <- V1UncountedTerminatedPods$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `failed`:

  List of strings.

- `succeeded`:

  List of strings.
