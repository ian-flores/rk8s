# V1Pod

Pod is a collection of containers that can run on a host. This resource
is created by clients and scheduled onto hosts.

## Constructor


    V1Pod$new(api_version = NULL, kind = NULL, metadata = NULL, spec = NULL,
      status = NULL)
    x <- V1Pod$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1PodSpec](https://ian-flores.github.io/rk8s/reference/V1PodSpec.md).

- `status`:

  [V1PodStatus](https://ian-flores.github.io/rk8s/reference/V1PodStatus.md).
