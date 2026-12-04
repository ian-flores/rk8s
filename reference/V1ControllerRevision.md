# V1ControllerRevision

ControllerRevision implements an immutable snapshot of state data.
Clients are responsible for serializing and deserializing the objects
that contain their internal state. Once a ControllerRevision has been
successfully created, it can not be updated. The API Server will fail
validation of all requests that attempt to mutate the Data field.
ControllerRevisions may, however, be deleted. Note that, due to its use
by both the DaemonSet and StatefulSet controllers for update and
rollback, this object is beta. However, it may be subject to name and
representation changes in future releases, and clients should not depend
on its stability. It is primarily for internal use by controllers.

## Constructor


    V1ControllerRevision$new(api_version = NULL, data = NULL, kind = NULL,
      metadata = NULL, revision = NULL)
    x <- V1ControllerRevision$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `data`:

  [RawExtension](https://ian-flores.github.io/rk8s/reference/RawExtension.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `revision`:

  Integer.
