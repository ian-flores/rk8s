# Watch a resource

Blocks, calling `on_event` for each change, until the callback returns
`FALSE`, `timeout_seconds` elapses, or the connection ends for good.

## Usage

``` r
kube_watch(
  k,
  ref,
  on_event,
  namespace = k$namespace,
  label_selector = NULL,
  field_selector = NULL,
  resource_version = NULL,
  timeout_seconds = NULL,
  on_error = c("stop", "warn")
)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- ref:

  Resource reference.

- on_event:

  Callback `function(type, object)`. Return `FALSE` to stop.

- namespace:

  Namespace (defaults to `k$namespace`). `NULL` watches all namespaces;
  ignored for cluster-scoped resources.

- label_selector, field_selector:

  Optional selectors (string, named character vector, or named list).

- resource_version:

  Starting resourceVersion.

- timeout_seconds:

  Wall-clock cap.

- on_error:

  `"stop"` (default): an error in `on_event` ends the watch and is
  re-raised. `"warn"`: it is reported as a warning and the watch
  continues.

## Value

Invisibly, the finished
[Watch](https://ian-flores.github.io/rk8s/reference/Watch.md) object, to
inspect `end_reason` (why it stopped) and `resource_version` (the last
one seen, for resuming).

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
w <- kube_watch(k, "pods",
                on_event = function(type, obj) {
                  message(type, " ", obj$metadata$name); TRUE
                },
                timeout_seconds = 30)
w$end_reason
} # }
```
