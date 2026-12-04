# V1beta2DeviceConstraint

DeviceConstraint must have exactly one field set besides Requests.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceConstraint$new(distinct_attribute = NULL,
      match_attribute = NULL, requests = NULL)
    x <- V1beta2DeviceConstraint$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `distinct_attribute`:

  String.

- `match_attribute`:

  String.

- `requests`:

  List of strings.
