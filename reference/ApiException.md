# Kubernetes API exception

Kubernetes API exception

Kubernetes API exception

## Details

Object describing a non-2xx response from the Kubernetes API. Carries
the HTTP status code, reason phrase, response headers, and parsed body
(a `metav1.Status` object when the server returned one).

API calls (typed methods and `kube_*` verbs) raise `rk8s_api_error`
conditions with a more specific class per status (`rk8s_not_found`,
`rk8s_conflict`, ...); the condition's `$exception` field is an
`ApiException`. See
[rk8s-conditions](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md)
for every class and its fields.

## Public fields

- `status`:

  Integer HTTP status code.

- `reason`:

  HTTP reason phrase.

- `headers`:

  Named list of response headers.

- `body`:

  Raw response body (character).

- `status_obj`:

  Parsed `metav1.Status`, or `NULL` if body wasn't JSON.

## Methods

### Public methods

- [`ApiException$new()`](#method-ApiException-new)

- [`ApiException$format()`](#method-ApiException-format)

- [`ApiException$clone()`](#method-ApiException-clone)

------------------------------------------------------------------------

### Method `new()`

Construct an ApiException.

#### Usage

    ApiException$new(
      status = NA_integer_,
      reason = NA_character_,
      headers = list(),
      body = ""
    )

#### Arguments

- `status`:

  HTTP status code.

- `reason`:

  HTTP reason phrase.

- `headers`:

  Named list of headers.

- `body`:

  Response body (character or raw).

------------------------------------------------------------------------

### Method [`format()`](https://rdrr.io/r/base/format.html)

Render a human-readable message.

#### Usage

    ApiException$format()

------------------------------------------------------------------------

### Method `clone()`

The objects of this class are cloneable with this method.

#### Usage

    ApiException$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# What a failed request carries:
e <- ApiException$new(
  status = 404L, reason = "Not Found",
  body = '{"kind": "Status", "reason": "NotFound", "message": "pod web not found"}'
)
e$status
#> [1] 404
e$status_obj$message
#> [1] "pod web not found"

if (FALSE) { # \dontrun{
# Needs a cluster to talk to:
tryCatch(
  CoreV1Api$new(new_client_from_config())$read_namespaced_pod(
    name = "does-not-exist", namespace = "default"),
  rk8s_not_found = function(e) NULL,
  rk8s_api_error = function(e) {
    message("API error: ", e$status, " ", e$reason)
  }
)
} # }
```
