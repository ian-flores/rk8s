# V1HTTPGetAction

HTTPGetAction describes an action based on HTTP Get requests.

## Constructor


    V1HTTPGetAction$new(host = NULL, http_headers = NULL, path = NULL,
      port = NULL, protocol = NULL, scheme = NULL)
    x <- V1HTTPGetAction$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `host`:

  String.

- `http_headers`:

  List of
  [V1HTTPHeader](https://ian-flores.github.io/rk8s/reference/V1HTTPHeader.md).

- `path`:

  String.

- `port`:

  [IntOrString](https://ian-flores.github.io/rk8s/reference/IntOrString.md).
  Required.

- `protocol`:

  String.

- `scheme`:

  String.
