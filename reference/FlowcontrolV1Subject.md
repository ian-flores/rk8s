# FlowcontrolV1Subject

Subject matches the originator of a request, as identified by the
request authentication system. There are three ways of matching an
originator; by user, group, or service account.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    FlowcontrolV1Subject$new(group = NULL, kind = NULL,
      service_account = NULL, user = NULL)
    x <- FlowcontrolV1Subject$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `group`:

  [V1GroupSubject](https://ian-flores.github.io/rk8s/reference/V1GroupSubject.md).

- `kind`:

  String. Required.

- `service_account`:

  [V1ServiceAccountSubject](https://ian-flores.github.io/rk8s/reference/V1ServiceAccountSubject.md).

- `user`:

  [V1UserSubject](https://ian-flores.github.io/rk8s/reference/V1UserSubject.md).
