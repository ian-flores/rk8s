# Model classes

Each Kubernetes object type has a model class, such as
[V1Pod](https://ian-flores.github.io/rk8s/reference/V1Pod.md) or
[V1Deployment](https://ian-flores.github.io/rk8s/reference/V1Deployment.md),
generated from the Kubernetes OpenAPI specification. Their fields use
snake_case names (`api_version`, `restart_policy`); `to_list()` converts
back to the camelCase JSON keys the API uses.

## Details

- `Class$new(...)` creates an object from its fields. Fields holding
  other objects take model objects too, and lists of them.

- `Class$from_list(x)` builds an object, and the objects inside it, from
  a list parsed from JSON or YAML.

- `x$to_list()` returns the list to send to the API. Unset fields are
  left out.

- `x$clone(deep = TRUE)` copies an object.

Fields that the class doesn't know, because the cluster runs a newer
Kubernetes than the classes were generated from, are kept in
`x$.unknown` and written back by `to_list()`. Reading an object and
writing it back never drops them.
[`kube_version()`](https://ian-flores.github.io/rk8s/reference/kube_version.md)
compares the two releases.

The typed API classes, such as `CoreV1Api`, return model objects. The
verbs
([`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
and friends) return plain lists instead.

## Examples

``` r
pod <- V1Pod$new(
  metadata = V1ObjectMeta$new(name = "web"),
  spec = V1PodSpec$new(containers = list(
    V1Container$new(name = "web", image = "nginx:1.27")
  ))
)
str(pod$to_list())
#> List of 2
#>  $ metadata:List of 1
#>   ..$ name: chr "web"
#>  $ spec    :List of 1
#>   ..$ containers:List of 1
#>   .. ..$ :List of 2
#>   .. .. ..$ image: chr "nginx:1.27"
#>   .. .. ..$ name : chr "web"

same <- V1Pod$from_list(pod$to_list())
same$spec$containers[[1]]$image
#> [1] "nginx:1.27"
```
