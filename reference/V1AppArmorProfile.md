# V1AppArmorProfile

AppArmorProfile defines a pod or container's AppArmor settings.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1AppArmorProfile$new(localhost_profile = NULL, type = NULL)
    x <- V1AppArmorProfile$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `localhost_profile`:

  String.

- `type`:

  String. Required.
