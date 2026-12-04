test_that("V1Pod round-trips through JSON with no lossy fields", {
  p <- V1Pod$new(
    api_version = "v1", kind = "Pod",
    metadata = V1ObjectMeta$new(name = "demo", namespace = "default",
                                 labels = list(app = "demo")),
    spec = V1PodSpec$new(
      containers = list(V1Container$new(name = "c", image = "nginx",
                                         command = list("nginx")))
    )
  )
  j <- jsonlite::toJSON(p$to_list(), auto_unbox = TRUE)
  p2 <- V1Pod$from_list(jsonlite::fromJSON(as.character(j), simplifyVector = FALSE))
  expect_identical(p$to_list(), p2$to_list())
  expect_identical(p2$metadata$name, "demo")
  expect_identical(p2$spec$containers[[1]]$image, "nginx")
})

test_that("Scalar wrappers (IntOrString, Quantity) serialize as bare values", {
  ru <- V1RollingUpdateDeployment$new(
    max_surge = IntOrString$new(value = "25%"),
    max_unavailable = IntOrString$new(value = 0L)
  )
  j <- as.character(jsonlite::toJSON(ru$to_list(), auto_unbox = TRUE))
  expect_equal(j, '{"maxSurge":"25%","maxUnavailable":0}')
})

test_that("JSON-schema $ref mangling preserves the wire key", {
  x <- V1JSONSchemaProps$new(`_ref` = "#/defs/Foo")
  j <- as.character(jsonlite::toJSON(x$to_list(), auto_unbox = TRUE))
  expect_equal(j, '{"$ref":"#/defs/Foo"}')
  x2 <- V1JSONSchemaProps$from_list(jsonlite::fromJSON(j, simplifyVector = FALSE))
  expect_identical(x2$`_ref`, "#/defs/Foo")
})

test_that("NULL fields are dropped from the serialized output", {
  p <- V1Pod$new(kind = "Pod")  # no metadata, spec, status, apiVersion
  j <- as.character(jsonlite::toJSON(p$to_list(), auto_unbox = TRUE))
  expect_equal(j, '{"kind":"Pod"}')
})

test_that("fields from a newer Kubernetes survive from_list() and to_list()", {
  x <- list(
    apiVersion = "v1", kind = "Pod", metadata = list(name = "p"),
    spec = list(
      containers = list(list(name = "c", image = "i",
                             futureField = list(a = 1L))),
      futureSpec = "on"),
    futureTop = list("x", "y"))
  p <- V1Pod$from_list(x)
  out <- p$to_list()
  expect_identical(out$futureTop, list("x", "y"))
  expect_identical(out$spec$futureSpec, "on")
  expect_identical(out$spec$containers[[1]]$futureField, list(a = 1L))
  # Known fields are unaffected, and editing one keeps the unknown ones.
  p$spec$containers[[1]]$image <- "j"
  out <- p$to_list()
  expect_identical(out$spec$containers[[1]]$image, "j")
  expect_identical(out$spec$containers[[1]]$futureField, list(a = 1L))
  json <- as.character(jsonlite::toJSON(out, auto_unbox = TRUE))
  back <- V1Pod$from_list(jsonlite::fromJSON(json, simplifyVector = FALSE))
  expect_identical(back$to_list(), out)
})

test_that("an object with no unknown fields keeps none", {
  p <- V1Pod$from_list(list(kind = "Pod", metadata = list(name = "p")))
  expect_null(p$`.unknown`)
  expect_null(p$metadata$`.unknown`)
  expect_identical(names(p$to_list()), c("kind", "metadata"))
})

test_that("empty objects stay objects", {
  json <- paste0('{"kind":"Pod","metadata":{"labels":{}},"spec":{"securityContext":{},',
                 '"containers":[{"name":"c","resources":{}}]}}')
  p <- V1Pod$from_list(jsonlite::fromJSON(json, simplifyVector = FALSE))
  out <- as.character(jsonlite::toJSON(p$to_list(), auto_unbox = TRUE))
  expect_match(out, '"securityContext":{}', fixed = TRUE)
  expect_match(out, '"resources":{}', fixed = TRUE)
  expect_match(out, '"labels":{}', fixed = TRUE)
  expect_equal(as.character(jsonlite::toJSON(V1PodSecurityContext$new()$to_list())), "{}")
})

test_that("unknown fields keep their explicit nulls on a round trip", {
  x <- jsonlite::fromJSON(
    '{"metadata":{"name":"p","newField":{"a":null,"b":1}},"futureTop":null,"spec":{"containers":[{"name":"c","image":"x"}]}}',
    simplifyVector = FALSE)
  out <- V1Pod$from_list(x)$to_list()
  json <- as.character(jsonlite::toJSON(out, auto_unbox = TRUE, null = "null"))
  expect_match(json, '"newField":{"a":null,"b":1}', fixed = TRUE)
  expect_match(json, '"futureTop":null', fixed = TRUE)
})
