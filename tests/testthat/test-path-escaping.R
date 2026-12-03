# Names and namespaces go into request paths as single, percent-encoded
# segments: a name from user input must not reach another endpoint or add
# query parameters.

test_that("path_segment() encodes and rejects what Kubernetes never allows", {
  expect_equal(path_segment("web-1"), "web-1")
  expect_equal(path_segment("system:node"), "system%3Anode")
  expect_equal(path_segment("a?b#c"), "a%3Fb%23c")
  for (bad in list("", ".", "..", "a/b", "../../x", NA_character_,
                   c("a", "b"), 1)) {
    expect_error(path_segment(bad, "namespace"), "Invalid namespace")
  }
})

test_that("names and namespaces cannot escape their path segment", {
  api <- local_verbs_api()
  k <- api$k
  expect_error(kube_get(k, "configmaps", name = "../../kube-system/secrets/x"),
               "Invalid name")
  expect_error(kube_get(k, "configmap/../../kube-system/secrets/x"),
               "Invalid name")
  expect_error(kube_get(k, "configmaps", name = "a", namespace = "../.."),
               "Invalid namespace")
  expect_error(kube_list(k, "configmaps", namespace = "a/b"),
               "Invalid namespace")
  expect_error(kube_delete(k, "configmaps", name = ".."), "Invalid name")
  expect_error(kube_logs(k, "web", namespace = "x/../y"), "Invalid namespace")
  expect_error(kube_patch(k, "configmaps", name = "a/b", patch = list(x = 1)),
               "Invalid name")

  # A "?" or "#" stays part of the name instead of starting a query.
  e <- tryCatch(kube_get(k, "configmaps", name = "cfg?dryRun=All"),
                rk8s_not_found = function(e) e)
  expect_s3_class(e, "rk8s_not_found")
  paths <- vapply(api$requests(), function(r) r$path, "")
  queries <- vapply(api$requests(), function(r) r$query %||% "", "")
  expect_false(any(grepl("kube-system|secrets", paths)))
  expect_false(any(grepl("dryRun", queries)))
  expect_true(any(grepl("configmaps/cfg?dryRun=All", paths, fixed = TRUE)))
})
