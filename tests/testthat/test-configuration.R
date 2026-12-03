test_that("Configuration stores fields and bearer_token() reads token_file", {
  cfg <- Configuration$new(host = "https://x:6443", api_key = list(authorization = "Bearer abc"))
  expect_equal(cfg$bearer_token(), "abc")

  tf <- tempfile()
  writeLines("  tok-from-file  ", tf)
  cfg2 <- Configuration$new(host = "https://x", token_file = tf)
  expect_equal(cfg2$bearer_token(), "tok-from-file")
})

test_that("printing a Configuration never shows secrets", {
  cfg <- Configuration$new(host = "https://k8s.example:6443",
                           username = "admin", password = "hunter2-SECRET",
                           api_key = list(authorization = "Bearer tok-SECRET"),
                           proxy = "http://user:proxy-SECRET@proxy:3128")
  cfg$auth_provider <- list(name = "oidc", config = list(
    `id-token` = "idtok-SECRET", `refresh-token` = "refresh-SECRET",
    `client-secret` = "client-SECRET"))
  cfg$exec <- list(command = "aws", env = list(list(name = "AWS_SECRET",
                                                    value = "aws-SECRET")))
  out <- utils::capture.output(print(cfg))
  expect_false(any(grepl("SECRET", out)))
  expect_true(any(grepl("https://k8s.example:6443", out, fixed = TRUE)))
  expect_true(any(grepl("basic auth as admin, password <redacted>", out,
                        fixed = TRUE)))
  expect_true(any(grepl("bearer token <redacted>", out, fixed = TRUE)))
  expect_true(any(grepl("exec plugin aws", out, fixed = TRUE)))
  expect_true(any(grepl("http://<redacted>@proxy:3128", out, fixed = TRUE)))
  expect_identical(format(cfg), cfg$format())
})
