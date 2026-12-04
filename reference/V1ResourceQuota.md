# V1ResourceQuota

ResourceQuota sets aggregate quota restrictions enforced per namespace

## Constructor


    V1ResourceQuota$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1ResourceQuota$from_list(list(...))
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

  [V1ResourceQuotaSpec](https://ian-flores.github.io/rk8s/reference/V1ResourceQuotaSpec.md).

- `status`:

  [V1ResourceQuotaStatus](https://ian-flores.github.io/rk8s/reference/V1ResourceQuotaStatus.md).
