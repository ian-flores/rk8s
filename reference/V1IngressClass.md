# V1IngressClass

IngressClass represents the class of the Ingress, referenced by the
Ingress Spec. The \`ingressclass.kubernetes.io/is-default-class\`
annotation can be used to indicate that an IngressClass should be
considered default. When a single IngressClass resource has this
annotation set to true, new Ingress resources without a class specified
will be assigned this default class.

## Constructor


    V1IngressClass$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1IngressClass$from_list(list(...))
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

  [V1IngressClassSpec](https://ian-flores.github.io/rk8s/reference/V1IngressClassSpec.md).
