# V1SubjectAccessReviewSpec

SubjectAccessReviewSpec is a description of the access request. Exactly
one of resourceAttributes and nonResourceAttributes must be set

## Constructor


    V1SubjectAccessReviewSpec$new(extra = NULL, groups = NULL,
      non_resource_attributes = NULL, resource_attributes = NULL,
      uid = NULL, user = NULL)
    x <- V1SubjectAccessReviewSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `extra`:

  Named list of list of stringss.

- `groups`:

  List of strings.

- `non_resource_attributes`:

  [V1NonResourceAttributes](https://ian-flores.github.io/rk8s/reference/V1NonResourceAttributes.md).

- `resource_attributes`:

  [V1ResourceAttributes](https://ian-flores.github.io/rk8s/reference/V1ResourceAttributes.md).

- `uid`:

  String.

- `user`:

  String.
