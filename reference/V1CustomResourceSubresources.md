# V1CustomResourceSubresources

CustomResourceSubresources defines the status and scale subresources for
CustomResources.

## Constructor


    V1CustomResourceSubresources$new(scale = NULL, status = NULL)
    x <- V1CustomResourceSubresources$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `scale`:

  [V1CustomResourceSubresourceScale](https://ian-flores.github.io/rk8s/reference/V1CustomResourceSubresourceScale.md).

- `status`:

  [V1CustomResourceSubresourceStatus](https://ian-flores.github.io/rk8s/reference/V1CustomResourceSubresourceStatus.md).
