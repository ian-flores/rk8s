# V1CustomResourceSubresourceScale

CustomResourceSubresourceScale defines how to serve the scale
subresource for CustomResources.

## Constructor


    V1CustomResourceSubresourceScale$new(label_selector_path = NULL,
      spec_replicas_path = NULL, status_replicas_path = NULL)
    x <- V1CustomResourceSubresourceScale$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `label_selector_path`:

  String.

- `spec_replicas_path`:

  String. Required.

- `status_replicas_path`:

  String. Required.
