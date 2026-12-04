# V1HTTPIngressRuleValue

HTTPIngressRuleValue is a list of http selectors pointing to backends.
In the example: http://\<host\>/\<path\>?\<searchpart\> -\> backend
where where parts of the url correspond to RFC 3986, this resource will
be used to match against everything after the last '/' and before the
first '?' or '#'.

## Constructor


    V1HTTPIngressRuleValue$new(paths = NULL)
    x <- V1HTTPIngressRuleValue$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `paths`:

  List of
  [V1HTTPIngressPath](https://ian-flores.github.io/rk8s/reference/V1HTTPIngressPath.md).
  Required.
