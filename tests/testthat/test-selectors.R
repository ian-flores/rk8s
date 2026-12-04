# Selectors given as named vectors or lists are turned into "k=v,k2=v2"
# everywhere, including informers and controllers.

list_selectors <- function(api) {
  reqs <- Filter(function(r) identical(r$method, "GET") &&
                   grepl("/pods$", r$path), api$requests())
  vapply(reqs, function(r) {
    q <- utils::URLdecode(gsub("+", " ", r$query %||% "", fixed = TRUE))
    sub("^.*labelSelector=([^&]*).*$", "\\1", q)
  }, "")
}

test_that("kube_informer() takes a named vector or list as label_selector", {
  api <- local_verbs_api()
  inf <- kube_informer(api$k, "pods", namespace = "default",
                       label_selector = c(app = "web", tier = "fe"))
  inf$start()
  inf$close()
  inf2 <- kube_informer(api$k, "pods", namespace = "default",
                        label_selector = list(app = "web"))
  inf2$start()
  inf2$close()
  expect_equal(unique(list_selectors(api)), c("app=web,tier=fe", "app=web"))
})

test_that("Manager$controller() takes a named list as label_selector", {
  api <- local_verbs_api()
  mgr <- Manager$new(api$k)
  mgr$controller("pods", function(req) NULL, namespace = "default",
                 label_selector = list(app = "web", tier = "fe"))
  mgr$start()
  mgr$close()
  expect_equal(unique(list_selectors(api)), "app=web,tier=fe")
})
