# V1CustomResourceDefinition

CustomResourceDefinition represents a resource that should be exposed on
the API server. Its name MUST be in the format
\<.spec.name\>.\<.spec.group\>.

## Constructor


    V1CustomResourceDefinition$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1CustomResourceDefinition$from_list(list(...))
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

  [V1CustomResourceDefinitionSpec](https://ian-flores.github.io/rk8s/reference/V1CustomResourceDefinitionSpec.md).
  Required.

- `status`:

  [V1CustomResourceDefinitionStatus](https://ian-flores.github.io/rk8s/reference/V1CustomResourceDefinitionStatus.md).
