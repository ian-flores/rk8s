# V1StatusDetails

StatusDetails is a set of additional properties that MAY be set by the
server to provide additional information about a response. The Reason
field of a Status object defines what attributes will be set. Clients
must ignore fields that do not match the defined type of each attribute,
and should assume that any attribute may be empty, invalid, or under
defined.

## Constructor


    V1StatusDetails$new(causes = NULL, group = NULL, kind = NULL,
      name = NULL, retry_after_seconds = NULL, uid = NULL)
    x <- V1StatusDetails$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `causes`:

  List of
  [V1StatusCause](https://ian-flores.github.io/rk8s/reference/V1StatusCause.md).

- `group`:

  String.

- `kind`:

  String.

- `name`:

  String.

- `retry_after_seconds`:

  Integer.

- `uid`:

  String.
