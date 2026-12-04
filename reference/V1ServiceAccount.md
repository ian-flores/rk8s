# V1ServiceAccount

ServiceAccount binds together: \* a name, understood by users, and
perhaps by peripheral systems, for an identity \* a principal that can
be authenticated and authorized \* a set of secrets

## Constructor


    V1ServiceAccount$new(api_version = NULL,
      automount_service_account_token = NULL, image_pull_secrets = NULL,
      kind = NULL, metadata = NULL, secrets = NULL)
    x <- V1ServiceAccount$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `automount_service_account_token`:

  Logical.

- `image_pull_secrets`:

  List of
  [V1LocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1LocalObjectReference.md).

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `secrets`:

  List of
  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).
