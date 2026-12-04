# V1CSIDriver

CSIDriver captures information about a Container Storage Interface (CSI)
volume driver deployed on the cluster. Kubernetes attach detach
controller uses this object to determine whether attach is required.
Kubelet uses this object to determine whether pod information needs to
be passed on mount. CSIDriver objects are non-namespaced.

## Constructor


    V1CSIDriver$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1CSIDriver$from_list(list(...))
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

  [V1CSIDriverSpec](https://ian-flores.github.io/rk8s/reference/V1CSIDriverSpec.md).
  Required.
