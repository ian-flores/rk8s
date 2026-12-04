# V1Job

Job represents the configuration of a single job.

## Constructor


    V1Job$new(api_version = NULL, kind = NULL, metadata = NULL, spec = NULL,
      status = NULL)
    x <- V1Job$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1JobSpec](https://ian-flores.github.io/rk8s/reference/V1JobSpec.md).

- `status`:

  [V1JobStatus](https://ian-flores.github.io/rk8s/reference/V1JobStatus.md).
