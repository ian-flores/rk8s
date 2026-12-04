# V1IPAddress

IPAddress represents a single IP of a single IP Family. The object is
designed to be used by APIs that operate on IP addresses. The object is
used by the Service core API for allocation of IP addresses. An IP
address can be represented in different formats, to guarantee the
uniqueness of the IP, the name of the object is the IP address in
canonical format, four decimal digits separated by dots suppressing
leading zeros for IPv4 and the representation defined by RFC 5952 for
IPv6. Valid: 192.168.1.5 or 2001:db8::1 or
2001:db8:aaaa:bbbb:cccc:dddd:eeee:1 Invalid: 10.01.2.3 or
2001:db8:0:0:0::1

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1IPAddress$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1IPAddress$from_list(list(...))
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

  [V1IPAddressSpec](https://ian-flores.github.io/rk8s/reference/V1IPAddressSpec.md).
  Required.
