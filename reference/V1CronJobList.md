# V1CronJobList

CronJobList is a collection of cron jobs.

## Constructor


    V1CronJobList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1CronJobList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1CronJob](https://ian-flores.github.io/rk8s/reference/V1CronJob.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
