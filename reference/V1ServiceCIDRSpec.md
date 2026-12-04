# V1ServiceCIDRSpec

ServiceCIDRSpec define the CIDRs the user wants to use for allocating
ClusterIPs for Services.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1ServiceCIDRSpec$new(cidrs = NULL)
    x <- V1ServiceCIDRSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `cidrs`:

  List of strings.
