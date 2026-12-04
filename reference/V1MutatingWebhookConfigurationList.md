# V1MutatingWebhookConfigurationList

MutatingWebhookConfigurationList is a list of
MutatingWebhookConfiguration.

## Constructor


    V1MutatingWebhookConfigurationList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1MutatingWebhookConfigurationList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1MutatingWebhookConfiguration](https://ian-flores.github.io/rk8s/reference/V1MutatingWebhookConfiguration.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
