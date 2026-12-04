# V1ContainerUser

ContainerUser represents user identity information

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1ContainerUser$new(linux = NULL)
    x <- V1ContainerUser$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `linux`:

  [V1LinuxContainerUser](https://ian-flores.github.io/rk8s/reference/V1LinuxContainerUser.md).
