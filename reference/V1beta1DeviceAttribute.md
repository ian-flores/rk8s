# V1beta1DeviceAttribute

DeviceAttribute must have exactly one field set.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceAttribute$new(bool = NULL, bools = NULL, int = NULL,
      ints = NULL, string = NULL, strings = NULL, version = NULL,
      versions = NULL)
    x <- V1beta1DeviceAttribute$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `bool`:

  Logical.

- `bools`:

  List of logical values.

- `int`:

  Integer.

- `ints`:

  List of integers.

- `string`:

  String.

- `strings`:

  List of strings.

- `version`:

  String.

- `versions`:

  List of strings.
