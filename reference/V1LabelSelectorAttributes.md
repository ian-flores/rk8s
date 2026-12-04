# V1LabelSelectorAttributes

LabelSelectorAttributes indicates a label limited access. Webhook
authors are encouraged to \* ensure rawSelector and requirements are not
both set \* consider the requirements field if set \* not try to parse
or consider the rawSelector field if set. This is to avoid another
CVE-2022-2880 (i.e. getting different systems to agree on how exactly to
parse a query is not something we want), see
https://www.oxeye.io/resources/golang-parameter-smuggling-attack for
more details. For the \*SubjectAccessReview endpoints of the
kube-apiserver: \* If rawSelector is empty and requirements are empty,
the request is not limited. \* If rawSelector is present and
requirements are empty, the rawSelector will be parsed and limited if
the parsing succeeds. \* If rawSelector is empty and requirements are
present, the requirements should be honored \* If rawSelector is present
and requirements are present, the request is invalid.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1LabelSelectorAttributes$new(raw_selector = NULL, requirements = NULL)
    x <- V1LabelSelectorAttributes$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `raw_selector`:

  String.

- `requirements`:

  List of
  [V1LabelSelectorRequirement](https://ian-flores.github.io/rk8s/reference/V1LabelSelectorRequirement.md).
