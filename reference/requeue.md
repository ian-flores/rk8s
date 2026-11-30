# Reconcile results

Return one of these from a
[Manager](https://ian-flores.github.io/rk8s/reference/Manager.md)
reconcile function. Returning `NULL` means the object is in the desired
state.

## Usage

``` r
requeue()

requeue_after(seconds)

# S3 method for class 'rk8s_requeue'
print(x, ...)
```

## Arguments

- seconds:

  Delay before the next reconcile: one non-negative number.

- x:

  A reconcile result (for
  [`print()`](https://rdrr.io/r/base/print.html)).

- ...:

  Unused.

## Value

A reconcile result, an object of class `rk8s_requeue`.

## Details

- `requeue()`: reconcile this object again soon, with per-key
  exponential backoff (for "not ready yet, try again").

- `requeue_after(seconds)`: reconcile it again after `seconds`, without
  backoff (for periodic checks).

## Examples

``` r
requeue()
#> <rk8s reconcile result> requeue with backoff
requeue_after(30)
#> <rk8s reconcile result> requeue after 30s
```
