# V1beta1DeviceToleration

The ResourceClaim this DeviceToleration is attached to tolerates any
taint that matches the triple \<key,value,effect\> using the matching
operator \<operator\>.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceToleration$new(effect = NULL, key = NULL, operator = NULL,
      toleration_seconds = NULL, value = NULL)
    x <- V1beta1DeviceToleration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `effect`:

  String.

- `key`:

  String.

- `operator`:

  String.

- `toleration_seconds`:

  Integer.

- `value`:

  String.
