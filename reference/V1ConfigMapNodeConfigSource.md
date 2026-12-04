# V1ConfigMapNodeConfigSource

ConfigMapNodeConfigSource contains the information to reference a
ConfigMap as a config source for the Node. This API is deprecated since
1.22:
https://git.k8s.io/enhancements/keps/sig-node/281-dynamic-kubelet-configuration

## Constructor


    V1ConfigMapNodeConfigSource$new(kubelet_config_key = NULL, name = NULL,
      namespace = NULL, resource_version = NULL, uid = NULL)
    x <- V1ConfigMapNodeConfigSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `kubelet_config_key`:

  String. Required.

- `name`:

  String. Required.

- `namespace`:

  String. Required.

- `resource_version`:

  String.

- `uid`:

  String.
