# Info

Info contains versioning information. how we'll want to distribute that
information.

## Constructor


    Info$new(build_date = NULL, compiler = NULL, emulation_major = NULL,
      emulation_minor = NULL, git_commit = NULL, git_tree_state = NULL,
      git_version = NULL, go_version = NULL, major = NULL,
      min_compatibility_major = NULL, min_compatibility_minor = NULL,
      minor = NULL, platform = NULL)
    x <- Info$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `build_date`:

  String. Required.

- `compiler`:

  String. Required.

- `emulation_major`:

  String.

- `emulation_minor`:

  String.

- `git_commit`:

  String. Required.

- `git_tree_state`:

  String. Required.

- `git_version`:

  String. Required.

- `go_version`:

  String. Required.

- `major`:

  String. Required.

- `min_compatibility_major`:

  String.

- `min_compatibility_minor`:

  String.

- `minor`:

  String. Required.

- `platform`:

  String. Required.
