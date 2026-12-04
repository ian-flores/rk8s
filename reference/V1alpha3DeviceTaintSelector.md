# V1alpha3DeviceTaintSelector

DeviceTaintSelector defines which device(s) a DeviceTaintRule applies
to. The empty selector matches all devices. Without a selector, no
devices are matched.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1alpha3DeviceTaintSelector$new(device = NULL, driver = NULL,
      pool = NULL)
    x <- V1alpha3DeviceTaintSelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `device`:

  String.

- `driver`:

  String.

- `pool`:

  String.
