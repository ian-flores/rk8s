# V1Eviction

Eviction evicts a pod from its node subject to certain policies and
safety constraints. This is a subresource of Pod. A request to cause
such an eviction is created by POSTing to .../pods/\<pod
name\>/evictions.

## Constructor


    V1Eviction$new(api_version = NULL, delete_options = NULL, kind = NULL,
      metadata = NULL)
    x <- V1Eviction$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `delete_options`:

  [V1DeleteOptions](https://ian-flores.github.io/rk8s/reference/V1DeleteOptions.md).

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).
