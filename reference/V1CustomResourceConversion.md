# V1CustomResourceConversion

CustomResourceConversion describes how to convert different versions of
a CR.

## Constructor


    V1CustomResourceConversion$new(strategy = NULL, webhook = NULL)
    x <- V1CustomResourceConversion$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `strategy`:

  String. Required.

- `webhook`:

  [V1WebhookConversion](https://ian-flores.github.io/rk8s/reference/V1WebhookConversion.md).
