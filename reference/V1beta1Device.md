# V1beta1Device

Device represents one individual hardware instance that can be selected
based on its attributes. Besides the name, exactly one field must be
set.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1Device$new(basic = NULL, name = NULL)
    x <- V1beta1Device$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `basic`:

  [V1beta1BasicDevice](https://ian-flores.github.io/rk8s/reference/V1beta1BasicDevice.md).

- `name`:

  String. Required.
