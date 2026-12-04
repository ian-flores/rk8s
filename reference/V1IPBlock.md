# V1IPBlock

IPBlock describes a particular CIDR (Ex.
"192.168.1.0/24","2001:db8::/64") that is allowed to the pods matched by
a NetworkPolicySpec's podSelector. The except entry describes CIDRs that
should not be included within this rule.

## Constructor


    V1IPBlock$new(cidr = NULL, except = NULL)
    x <- V1IPBlock$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `cidr`:

  String. Required.

- `except`:

  List of strings.
