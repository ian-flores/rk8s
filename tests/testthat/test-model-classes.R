test_that("each generated class is built under its own name", {
  ns <- asNamespace("rk8s")
  names <- c(names(rk8s:::.gen_models), names(rk8s:::.gen_apis))
  expect_gt(length(names), 900)
  built <- vapply(names, function(n) get(n, envir = ns)$classname, character(1))
  expect_identical(unname(built), names)
})

test_that("model classes are exported and usable", {
  expect_s3_class(rk8s::V1Pod, "R6ClassGenerator")
  pod <- rk8s::V1Pod$from_list(list(
    metadata = list(name = "web"),
    spec = list(containers = list(list(name = "web", image = "nginx",
                                       env = list(list(name = "A", value = "1")))))
  ))
  expect_s3_class(pod$metadata, "V1ObjectMeta")
  expect_s3_class(pod$spec$containers[[1]], "V1Container")
  expect_s3_class(pod$spec$containers[[1]]$env[[1]], "V1EnvVar")
  expect_null(pod$.unknown)
  expect_identical(pod$spec$containers[[1]]$to_list()$env[[1]]$value, "1")
})

test_that("model constructors take the fields as named arguments", {
  # `env` is also a local name in the shared constructor; make sure the
  # field wins.
  c1 <- V1Container$new(name = "web", env = list(V1EnvVar$new(name = "A", value = "1")))
  expect_identical(c1$to_list(),
                   list(env = list(list(name = "A", value = "1")), name = "web"))
  expect_error(V1Container$new(nme = "web"), "unused argument")
  expect_identical(V1Container$required_fields, "name")
  expect_identical(IntOrString$from_list(8080L)$to_list(), 8080L)
})

test_that("API methods pass their arguments to call_api", {
  calls <- list()
  client <- list(call_api = function(...) calls[[length(calls) + 1]] <<- list(...))
  api <- CoreV1Api$new(api_client = client)

  api$read_namespaced_pod("web", "default", pretty = "true")
  expect_identical(calls[[1]]$resource_path, "/api/v1/namespaces/{namespace}/pods/{name}")
  expect_identical(calls[[1]]$path_params, list(name = "web", namespace = "default"))
  expect_identical(calls[[1]]$query_params$pretty, "true")
  expect_identical(calls[[1]]$response_type, "V1Pod")

  pod <- V1Pod$new(metadata = V1ObjectMeta$new(name = "web"))
  api$create_namespaced_pod("default", pod)
  expect_identical(calls[[2]]$body, list(metadata = list(name = "web")))
  expect_identical(calls[[2]]$method, "POST")

  api$patch_namespaced_pod("web", "default", list(a = 1),
                           content_type = "application/merge-patch+json")
  expect_identical(calls[[3]]$content_type, "application/merge-patch+json")

  expect_error(api$read_namespaced_pod("web"), "namespace")
  expect_named(formals(api$read_namespaced_pod)[1:2], c("name", "namespace"))
})

test_that("arrays and maps of plain values stay arrays and objects", {
  c1 <- V1Container$new(name = "a", command = "sleep", args = c("1", "2"))
  json <- jsonlite::toJSON(c1$to_list(), auto_unbox = TRUE)
  expect_match(json, '"command":["sleep"]', fixed = TRUE)
  expect_match(json, '"args":["1","2"]', fixed = TRUE)

  meta <- V1ObjectMeta$new(name = "web", labels = c(app = "web", tier = "fe"))
  json <- jsonlite::toJSON(meta$to_list(), auto_unbox = TRUE)
  expect_match(json, '"labels":{"app":"web","tier":"fe"}', fixed = TRUE)

  # Values read from the API are lists already and pass through unchanged.
  x <- list(name = "web", labels = list(app = "web"), finalizers = list("a"))
  expect_identical(V1ObjectMeta$from_list(x)$to_list()[names(x)], x)
})
