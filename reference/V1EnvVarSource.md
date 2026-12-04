# V1EnvVarSource

EnvVarSource represents a source for the value of an EnvVar.

## Constructor


    V1EnvVarSource$new(config_map_key_ref = NULL, field_ref = NULL,
      file_key_ref = NULL, resource_field_ref = NULL, secret_key_ref = NULL)
    x <- V1EnvVarSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config_map_key_ref`:

  [V1ConfigMapKeySelector](https://ian-flores.github.io/rk8s/reference/V1ConfigMapKeySelector.md).

- `field_ref`:

  [V1ObjectFieldSelector](https://ian-flores.github.io/rk8s/reference/V1ObjectFieldSelector.md).

- `file_key_ref`:

  [V1FileKeySelector](https://ian-flores.github.io/rk8s/reference/V1FileKeySelector.md).

- `resource_field_ref`:

  [V1ResourceFieldSelector](https://ian-flores.github.io/rk8s/reference/V1ResourceFieldSelector.md).

- `secret_key_ref`:

  [V1SecretKeySelector](https://ian-flores.github.io/rk8s/reference/V1SecretKeySelector.md).
