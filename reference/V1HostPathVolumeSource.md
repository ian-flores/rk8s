# V1HostPathVolumeSource

Represents a host path mapped into a pod. Host path volumes do not
support ownership management or SELinux relabeling.

## Constructor


    V1HostPathVolumeSource$new(path = NULL, type = NULL)
    x <- V1HostPathVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `path`:

  String. Required.

- `type`:

  String.
