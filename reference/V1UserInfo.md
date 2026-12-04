# V1UserInfo

UserInfo holds the information about the user needed to implement the
user.Info interface.

## Constructor


    V1UserInfo$new(extra = NULL, groups = NULL, uid = NULL, username = NULL)
    x <- V1UserInfo$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `extra`:

  Named list of list of stringss.

- `groups`:

  List of strings.

- `uid`:

  String.

- `username`:

  String.
