# V1SeccompProfile

SeccompProfile defines a pod/container's seccomp profile settings. Only
one profile source may be set.

## Constructor


    V1SeccompProfile$new(localhost_profile = NULL, type = NULL)
    x <- V1SeccompProfile$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `localhost_profile`:

  String.

- `type`:

  String. Required.
