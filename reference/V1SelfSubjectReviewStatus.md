# V1SelfSubjectReviewStatus

SelfSubjectReviewStatus is filled by the kube-apiserver and sent back to
a user.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1SelfSubjectReviewStatus$new(user_info = NULL)
    x <- V1SelfSubjectReviewStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `user_info`:

  [V1UserInfo](https://ian-flores.github.io/rk8s/reference/V1UserInfo.md).
