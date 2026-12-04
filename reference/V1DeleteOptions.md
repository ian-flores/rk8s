# V1DeleteOptions

DeleteOptions may be provided when deleting an API object.

## Constructor


    V1DeleteOptions$new(api_version = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      kind = NULL, orphan_dependents = NULL, preconditions = NULL,
      propagation_policy = NULL)
    x <- V1DeleteOptions$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `dry_run`:

  List of strings.

- `grace_period_seconds`:

  Integer.

- `ignore_store_read_error_with_cluster_breaking_potential`:

  Logical.

- `kind`:

  String.

- `orphan_dependents`:

  Logical.

- `preconditions`:

  [V1Preconditions](https://ian-flores.github.io/rk8s/reference/V1Preconditions.md).

- `propagation_policy`:

  String.
