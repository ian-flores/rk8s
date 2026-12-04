# V1LinuxContainerUser

LinuxContainerUser represents user identity information in Linux
containers

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1LinuxContainerUser$new(gid = NULL, supplemental_groups = NULL,
      uid = NULL)
    x <- V1LinuxContainerUser$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `gid`:

  Integer. Required.

- `supplemental_groups`:

  List of integers.

- `uid`:

  Integer. Required.
