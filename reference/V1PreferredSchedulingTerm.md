# V1PreferredSchedulingTerm

An empty preferred scheduling term matches all objects with implicit
weight 0 (i.e. it's a no-op). A null preferred scheduling term matches
no objects (i.e. is also a no-op).

## Constructor


    V1PreferredSchedulingTerm$new(preference = NULL, weight = NULL)
    x <- V1PreferredSchedulingTerm$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `preference`:

  [V1NodeSelectorTerm](https://ian-flores.github.io/rk8s/reference/V1NodeSelectorTerm.md).
  Required.

- `weight`:

  Integer. Required.
