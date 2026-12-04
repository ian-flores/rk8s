# V1PodDNSConfig

PodDNSConfig defines the DNS parameters of a pod in addition to those
generated from DNSPolicy.

## Constructor


    V1PodDNSConfig$new(nameservers = NULL, options = NULL, searches = NULL)
    x <- V1PodDNSConfig$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `nameservers`:

  List of strings.

- `options`:

  List of
  [V1PodDNSConfigOption](https://ian-flores.github.io/rk8s/reference/V1PodDNSConfigOption.md).

- `searches`:

  List of strings.
