# V1alpha3DeviceTaint

The device this taint is attached to has the "effect" on any claim which
does not tolerate the taint and, through the claim, to pods using the
claim.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1alpha3DeviceTaint$new(effect = NULL, key = NULL, time_added = NULL,
      value = NULL)
    x <- V1alpha3DeviceTaint$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `effect`:

  String. Required.

- `key`:

  String. Required.

- `time_added`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `value`:

  String.
