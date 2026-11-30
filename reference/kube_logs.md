# Pod logs

Pod logs

## Usage

``` r
kube_logs(
  k,
  pod,
  namespace = k$namespace,
  container = NULL,
  tail = NULL,
  follow = FALSE,
  previous = FALSE,
  since_seconds = NULL,
  on_line = NULL
)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- pod:

  A pod name (`"web-7d9f-abc"`), a pod reference (`"pod/web-7d9f-abc"`),
  or a workload reference (`"deployment/web"`, `"statefulset/db"`,
  `"job/batch-1"`, ...). For a workload, its label selector picks the
  pod: the first ready pod, else the first one listed; a message says
  which.

- namespace:

  Namespace.

- container:

  Optional container name (required for multi-container pods).

- tail:

  Optional integer; only the last N lines.

- follow:

  If `TRUE`, stream until the pod exits or the connection drops.

- previous:

  If `TRUE`, fetch logs from a previously-terminated container.

- since_seconds:

  Only return logs newer than this many seconds.

- on_line:

  With `follow = TRUE`, a callback `function(line)` called for each
  complete log line instead of printing it; return `FALSE` to stop
  following. `NULL` (default) writes the stream to the console.

## Value

Without `follow`, the log text as one character string. With
`follow = TRUE`, invisible `NULL` once the stream ends.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
cat(kube_logs(k, "nginx-abc", namespace = "default", tail = 50))
cat(kube_logs(k, "deployment/web", tail = 20))
kube_logs(k, "deployment/web", follow = TRUE, on_line = function(line) {
  message(line)
  !grepl("ready", line)
})
} # }
```
