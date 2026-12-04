# V1IPAddressSpec

IPAddressSpec describe the attributes in an IP Address.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1IPAddressSpec$new(parent_ref = NULL)
    x <- V1IPAddressSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `parent_ref`:

  [V1ParentReference](https://ian-flores.github.io/rk8s/reference/V1ParentReference.md).
  Required.
