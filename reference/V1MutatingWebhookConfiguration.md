# V1MutatingWebhookConfiguration

MutatingWebhookConfiguration describes the configuration of and
admission webhook that accept or reject and may change the object.

## Constructor


    V1MutatingWebhookConfiguration$new(api_version = NULL, kind = NULL,
      metadata = NULL, webhooks = NULL)
    x <- V1MutatingWebhookConfiguration$from_list(list(...))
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

- `webhooks`:

  List of
  [V1MutatingWebhook](https://ian-flores.github.io/rk8s/reference/V1MutatingWebhook.md).
