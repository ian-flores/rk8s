# The typed classes come from one Kubernetes release, the cluster may run
# another. Objects read from the cluster must survive the typed classes
# unchanged, including fields the classes don't know, or a read-modify-write
# would drop them.

canon <- function(x) {
  if (!is.list(x)) return(x)
  if (!is.null(names(x))) x <- x[order(names(x))]
  lapply(x, canon)
}

test_that("the cluster and generated versions are reported", {
  v <- kube_version(kube())
  message("\n", paste(format(v), collapse = "\n"))
  expect_false(is.null(v$server_release))
  expect_identical(v$generated, rk8s:::K8S_SPEC_VERSION)
})

test_that("typed classes round-trip this cluster's objects unchanged", {
  k <- kube(namespace = "default")
  cases <- list(
    list("/api/v1/namespaces/kube-system/pods", V1Pod),
    list("/apis/apps/v1/namespaces/kube-system/deployments", V1Deployment),
    list("/apis/apps/v1/namespaces/kube-system/daemonsets", V1DaemonSet),
    list("/api/v1/nodes", V1Node),
    list("/api/v1/namespaces/default/services", V1Service))
  n <- 0L
  for (case in cases) {
    items <- k$client$call_api(case[[1]], method = "GET")$items
    for (it in items) {
      back <- case[[2]]$from_list(it)$to_list()
      expect_identical(canon(back), canon(rk8s:::drop_nulls_deep(it)),
                       label = paste(case[[1]], it$metadata$name))
      n <- n + 1L
    }
  }
  expect_gt(n, 5L)
})

test_that("a typed read-modify-write keeps the whole spec", {
  k <- kube(namespace = "default")
  name <- paste0("rk8s-skew-", as.integer(Sys.time()))
  kube_apply(k, list(
    apiVersion = "apps/v1", kind = "Deployment",
    metadata = list(name = name),
    spec = list(replicas = 0L,
                selector = list(matchLabels = list(app = name)),
                template = list(
                  metadata = list(labels = list(app = name)),
                  spec = list(containers = list(list(name = "c",
                                                     image = "busybox:1.36")))))))
  withr::defer(kube_delete(k, "deployment", name))
  apps <- AppsV1Api$new(k$client)
  # The controller writes status right after creation, so the first replace
  # can meet a newer resourceVersion (409); re-read and try again, as any
  # read-modify-write must.
  for (attempt in 1:5) {
    before <- k$client$call_api(
      "/apis/apps/v1/namespaces/default/deployments/{name}",
      path_params = list(name = name))
    d <- V1Deployment$from_list(before)
    d$metadata$labels <- list(edited = "yes")
    done <- tryCatch({
      apps$replace_namespaced_deployment(name = name, namespace = "default",
                                         body = d)
      TRUE
    }, rk8s_conflict = function(e) FALSE)
    if (done) break
    Sys.sleep(0.5)
  }
  expect_true(done)
  after <- k$client$call_api(
    "/apis/apps/v1/namespaces/default/deployments/{name}",
    path_params = list(name = name))
  expect_identical(after$metadata$labels$edited, "yes")
  expect_identical(canon(after$spec), canon(before$spec))
})
