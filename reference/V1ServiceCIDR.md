# V1ServiceCIDR

ServiceCIDR defines a range of IP addresses using CIDR format (e.g.
192.168.0.0/24 or 2001:db2::/64). This range is used to allocate
ClusterIPs to Service objects.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1ServiceCIDR$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1ServiceCIDR$from_list(list(...))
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

  [V1ServiceCIDRSpec](https://ian-flores.github.io/rk8s/reference/V1ServiceCIDRSpec.md).

- `status`:

  [V1ServiceCIDRStatus](https://ian-flores.github.io/rk8s/reference/V1ServiceCIDRStatus.md).
