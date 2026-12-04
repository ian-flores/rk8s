# V1EnvFromSource

EnvFromSource represents the source of a set of ConfigMaps or Secrets

## Constructor


    V1EnvFromSource$new(config_map_ref = NULL, prefix = NULL,
      secret_ref = NULL)
    x <- V1EnvFromSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config_map_ref`:

  [V1ConfigMapEnvSource](https://ian-flores.github.io/rk8s/reference/V1ConfigMapEnvSource.md).

- `prefix`:

  String.

- `secret_ref`:

  [V1SecretEnvSource](https://ian-flores.github.io/rk8s/reference/V1SecretEnvSource.md).
