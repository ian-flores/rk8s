# ApiextensionsV1WebhookClientConfig

WebhookClientConfig contains the information to make a TLS connection
with the webhook.

## Constructor


    ApiextensionsV1WebhookClientConfig$new(ca_bundle = NULL, service = NULL,
      url = NULL)
    x <- ApiextensionsV1WebhookClientConfig$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `ca_bundle`:

  String.

- `service`:

  [ApiextensionsV1ServiceReference](https://ian-flores.github.io/rk8s/reference/ApiextensionsV1ServiceReference.md).

- `url`:

  String.
