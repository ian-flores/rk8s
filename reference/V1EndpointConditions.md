# V1EndpointConditions

EndpointConditions represents the current condition of an endpoint.

## Constructor


    V1EndpointConditions$new(ready = NULL, serving = NULL,
      terminating = NULL)
    x <- V1EndpointConditions$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `ready`:

  Logical.

- `serving`:

  Logical.

- `terminating`:

  Logical.
