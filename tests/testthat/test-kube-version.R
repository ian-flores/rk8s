test_that("minor_release reads plain and vendor versions", {
  expect_equal(minor_release("v1.37.0"), numeric_version("1.37"))
  expect_equal(minor_release("v1.33.5-eks-1234abc"), numeric_version("1.33"))
  expect_equal(minor_release("1.31"), numeric_version("1.31"))
  expect_true(minor_release("v1.9.0") < minor_release("v1.10.0"))
  expect_null(minor_release(NA_character_))
  expect_null(minor_release("unversioned"))
  expect_null(minor_release(NULL))
})

test_that("the generated release is recorded", {
  expect_match(K8S_SPEC_VERSION, "^1\\.[0-9]+$")
})

test_that("printing says when the cluster is newer than the typed classes", {
  newer <- format(new_rk8s_version("v1.37.0", generated = "1.31"))
  expect_match(newer[2], "v1.37.0", fixed = TRUE)
  expect_match(paste(newer, collapse = " "), "6 releases newer")
  one <- paste(format(new_rk8s_version("v1.32.1", generated = "1.31")), collapse = " ")
  expect_match(one, "1 release newer", fixed = TRUE)
  for (v in c("v1.31.4", "v1.29.0", "weird")) {
    expect_no_match(paste(format(new_rk8s_version(v, generated = "1.31")),
                          collapse = " "), "newer")
  }
})

test_that("kube_version asks the server", {
  skip_if_not_installed("webfakes")
  app <- webfakes::new_app()
  app$get("/version", function(req, res) {
    res$send_json(list(major = "1", minor = "33+",
                       gitVersion = "v1.33.5-eks-1234abc",
                       platform = "linux/amd64"), auto_unbox = TRUE)
  })
  proc <- webfakes::local_app_process(app)
  k <- Kube$new(ApiClient$new(Configuration$new(host = sub("/$", "", proc$url()))),
                namespace = "default")
  v <- kube_version(k)
  expect_s3_class(v, "rk8s_version")
  expect_identical(v$server, "v1.33.5-eks-1234abc")
  expect_true(v$server_release >= "1.33")
  expect_identical(v$generated, K8S_SPEC_VERSION)
  expect_identical(v$platform, "linux/amd64")
  expect_output(print(v), "v1.33.5-eks-1234abc", fixed = TRUE)
  expect_error(kube_version(list()), "Kube session")
})
