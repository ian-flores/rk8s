kc_yaml <- '
apiVersion: v1
kind: Config
current-context: dev
clusters:
- name: c1
  cluster: {server: "https://1.2.3.4:6443"}
users:
- name: u1
  user: {token: tok}
contexts:
- name: dev
  context: {cluster: c1, user: u1, namespace: team}
- name: prod
  context: {cluster: c1, user: u1}
- name: no-cluster
  context: {cluster: missing, user: u1}
- name: no-user
  context: {cluster: c1, user: ghost}
'
local_kc <- function(text = kc_yaml, .env = parent.frame()) {
  path <- withr::local_tempfile(fileext = ".yaml", .local_envir = .env)
  writeLines(text, path)
  path
}

test_that("a missing kubeconfig file is a clear rk8s_config_error", {
  path <- file.path(tempdir(), "no-such-kubeconfig.yaml")
  e <- tryCatch(load_kube_config(path), error = function(e) e)
  expect_s3_class(e, "rk8s_config_error")
  expect_match(conditionMessage(e), "kubeconfig file '.*no-such-kubeconfig.yaml' does not exist")
  expect_false(grepl("normalizePath", conditionMessage(e)))
  expect_null(e$call)
})

test_that("no default kubeconfig says what to do", {
  withr::local_envvar(KUBECONFIG = "", HOME = withr::local_tempdir())
  e <- tryCatch(load_kube_config(), error = function(e) e)
  expect_s3_class(e, "rk8s_config_error")
  expect_match(conditionMessage(e), "No kubeconfig found")
})

test_that("malformed YAML names the file", {
  path <- local_kc("clusters: [unclosed\n  - : :")
  e <- tryCatch(load_kube_config(path), error = function(e) e)
  expect_s3_class(e, "rk8s_config_error")
  expect_match(conditionMessage(e), "Could not parse kubeconfig", fixed = TRUE)
  expect_match(conditionMessage(e), basename(path), fixed = TRUE)
  expect_equal(e$file, normalizePath(path))
})

test_that("an unknown context lists the available ones", {
  path <- local_kc()
  e <- tryCatch(load_kube_config(path, context = "staging"), error = function(e) e)
  expect_s3_class(e, "rk8s_config_error")
  expect_match(conditionMessage(e), "Context 'staging' not found")
  expect_match(conditionMessage(e), "'dev', 'prod'")
})

test_that("missing cluster and user entries are rk8s_config_error", {
  path <- local_kc()
  expect_error(load_kube_config(path, context = "no-cluster"),
               "Cluster 'missing' .*not found", class = "rk8s_config_error")
  expect_error(load_kube_config(path, context = "no-user"),
               "User 'ghost' .*not found", class = "rk8s_config_error")
})

test_that("list_kube_config_contexts() returns a data frame", {
  ctx <- list_kube_config_contexts(local_kc())
  expect_s3_class(ctx, "data.frame")
  expect_named(ctx, c("name", "cluster", "user", "namespace", "current"))
  expect_equal(ctx$name, c("dev", "prod", "no-cluster", "no-user"))
  expect_equal(ctx$namespace, c("team", NA, NA, NA))
  expect_equal(ctx$current, c(TRUE, FALSE, FALSE, FALSE))
})

test_that("not running in-cluster is an rk8s_config_error", {
  withr::local_envvar(KUBERNETES_SERVICE_HOST = "", KUBERNETES_SERVICE_PORT = "")
  expect_error(load_incluster_config(), class = "rk8s_config_error")
})
