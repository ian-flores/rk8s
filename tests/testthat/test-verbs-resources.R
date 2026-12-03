body_of <- function(r) jsonlite::fromJSON(r$body, simplifyVector = FALSE)
last_req <- function(f, method = NULL) {
  rs <- f$requests()
  if (!is.null(method)) rs <- Filter(function(r) r$method == method, rs)
  rs[[length(rs)]]
}

# --- B1: one-element arrays ---------------------------------------------------

test_that("YAML one-element sequences stay arrays on the wire", {
  f <- local_verbs_api()
  kube_apply(f$k, '
apiVersion: v1
kind: Pod
metadata:
  name: one
spec:
  containers:
  - name: c
    image: busybox
    command: ["sh"]
    args:
    - -c
')
  r <- last_req(f, "PATCH")
  expect_match(r$body, '"command":["sh"]', fixed = TRUE)
  expect_match(r$body, '"args":["-c"]', fixed = TRUE)
  expect_match(r$body, '"containers":[{', fixed = TRUE)
})

test_that("R manifests: list() and I() give arrays, length>1 vectors too", {
  f <- local_verbs_api()
  kube_apply(f$k, list(
    apiVersion = "v1", kind = "Pod", metadata = list(name = "r"),
    spec = list(containers = list(list(
      name = "c", image = "busybox",
      command = list("sh"), args = I("-c"), env = list(),
      ports = c(80L, 443L))))))
  r <- last_req(f, "PATCH")
  expect_match(r$body, '"command":["sh"]', fixed = TRUE)
  expect_match(r$body, '"args":["-c"]', fixed = TRUE)
  expect_match(r$body, '"ports":[80,443]', fixed = TRUE)
})

test_that("create_from_yaml keeps one-element sequences as arrays", {
  f <- local_verbs_api()
  create_from_yaml(f$client, yaml_string = '
apiVersion: v1
kind: ConfigMap
metadata: {name: x, finalizers: ["a/b"]}
')
  expect_match(last_req(f, "POST")$body, '"finalizers":["a/b"]', fixed = TRUE)
})

# --- B2: namespace = NULL -----------------------------------------------------

test_that("namespace = NULL lists across all namespaces", {
  f <- local_verbs_api()
  f$seed("v1", "pods", fake_pod("a", "default"), fake_pod("b", "kube-system"))
  all <- kube_get(f$k, "pods", namespace = NULL)
  expect_setequal(vapply(all$items, function(i) i$metadata$name, ""), c("a", "b"))
  expect_equal(last_req(f)$path, "/api/v1/pods")
  one <- kube_list(f$k, "pods")
  expect_equal(length(one$items), 1)
  expect_equal(last_req(f)$path, "/api/v1/namespaces/default/pods")
  kube_list(f$k, "pods", namespace = NULL)
  expect_equal(last_req(f)$path, "/api/v1/pods")
})

test_that("single-object calls with namespace = NULL use the session namespace", {
  f <- local_verbs_api()
  f$seed("v1", "pods", fake_pod("a", "team"))
  f$k$namespace <- "team"
  expect_equal(kube_get(f$k, "pod/a", namespace = NULL)$metadata$name, "a")
  expect_equal(last_req(f)$path, "/api/v1/namespaces/team/pods/a")
})

test_that("DynamicResource single-object calls error on NULL namespace without a default", {
  f <- local_verbs_api()
  pods <- DynamicClient$new(f$client)$resource("v1", "Pod")
  expect_error(pods$get("a"), class = "rk8s_namespace_required")
  expect_error(pods$get("a"), "namespaced")
  # list with NULL is all namespaces, never "default"
  pods$list()
  expect_equal(last_req(f)$path, "/api/v1/pods")
})

# --- M9: apiVersion/kind on items ------------------------------------------

test_that("list items carry apiVersion and kind; data frame kind is the item kind", {
  f <- local_verbs_api()
  f$seed("apps/v1", "deployments",
         list(apiVersion = "apps/v1", kind = "Deployment",
              metadata = list(name = "web", namespace = "default", uid = "u1")))
  l <- kube_list(f$k, "deployments")
  expect_equal(l$items[[1]]$kind, "Deployment")
  expect_equal(l$items[[1]]$apiVersion, "apps/v1")
  expect_equal(as.data.frame(l)$kind, "Deployment")
  # set_owner on an item now builds a full ownerReference
  child <- list(metadata = list(name = "c", namespace = "default"))
  child <- set_owner(child, l$items[[1]])
  ref <- child$metadata$ownerReferences[[1]]
  expect_equal(ref$kind, "Deployment")
  expect_equal(ref$apiVersion, "apps/v1")
})

test_that("as.data.frame drops the List suffix when items have no kind", {
  lst <- structure(list(kind = "PodList", items = list(
    list(metadata = list(name = "a")))), class = c("rk8s_list", "list"))
  expect_equal(as.data.frame(lst)$kind, "Pod")
  empty <- structure(list(kind = "PodList", items = list()),
                     class = c("rk8s_list", "list"))
  expect_equal(nrow(as.data.frame(empty)), 0)
  expect_true("name" %in% names(as.data.frame(empty)))
})

# --- M16: discovery resolution ------------------------------------------------

test_that("bare names resolve through discovery: plural, singular, short, Kind, plural.group", {
  f <- local_verbs_api()
  f$seed("example.com/v1", "sites",
         list(apiVersion = "example.com/v1", kind = "Site",
              metadata = list(name = "s1", namespace = "default")))
  for (ref in c("sites", "site", "st", "Site", "sites.example.com")) {
    expect_equal(f$k$resource(ref)$info$kind, "Site", info = ref)
  }
  expect_equal(f$k$resource("leases")$info$api_version, "coordination.k8s.io/v1")
  expect_equal(f$k$resource("deployments.apps")$info$kind, "Deployment")
  expect_equal(kube_get(f$k, "sites")$items[[1]]$metadata$name, "s1")
  expect_equal(kube_get(f$k, "st/s1")$metadata$name, "s1")
})

test_that("unknown names raise rk8s_unknown_resource with close matches", {
  f <- local_verbs_api()
  err <- tryCatch(f$k$resource("sitez"), error = function(e) e)
  expect_s3_class(err, "rk8s_unknown_resource")
  expect_s3_class(err, "rk8s_error")
  expect_true("sites" %in% err$suggestions)
  expect_match(conditionMessage(err), "Did you mean")
  expect_false(grepl("KIND_ALIASES", conditionMessage(err)))
  err2 <- tryCatch(f$k$resource("apps/v1:Deploymnt"), error = function(e) e)
  expect_s3_class(err2, "rk8s_unknown_resource")
  expect_true("Deployment" %in% err2$suggestions)
  err3 <- tryCatch(f$k$resource("nope.io/v1:Thing"), error = function(e) e)
  expect_s3_class(err3, "rk8s_unknown_resource")
  expect_match(conditionMessage(err3), "not served")
})

test_that("group/version:Kind/name references parse and resolve", {
  p <- rk8s:::parse_ref("apps/v1:Deployment/coredns")
  expect_equal(p$api_version_kind, list(apiVersion = "apps/v1", kind = "Deployment"))
  expect_equal(p$name, "coredns")
  expect_equal(rk8s:::parse_ref("v1:Pod/x")$name, "x")
  expect_equal(rk8s:::parse_ref("deployments.apps/web"),
               list(alias = "deployments.apps", name = "web"))
  f <- local_verbs_api()
  f$seed("apps/v1", "deployments",
         list(metadata = list(name = "coredns", namespace = "default")))
  expect_equal(kube_get(f$k, "apps/v1:Deployment/coredns")$metadata$name, "coredns")
  # case-insensitive kind and plural after the colon
  expect_equal(f$k$resource("apps/v1:deployments")$info$kind, "Deployment")
})

test_that("kube_resources returns a discovery data frame", {
  f <- local_verbs_api()
  r <- kube_resources(f$k)
  expect_s3_class(r, "data.frame")
  expect_named(r, c("name", "short_names", "kind", "group", "version",
                    "namespaced", "verbs"))
  expect_true(all(c("pods", "deployments", "sites", "leases") %in% r$name))
  expect_false(any(grepl("/", r$name)))
  expect_equal(r$group[r$name == "pods"], "")
  expect_equal(r$short_names[r$name == "deployments"], "deploy")
  expect_false(r$namespaced[r$name == "namespaces"])
})

# --- M14: kube_create, kube_patch, missing_ok ---------------------------------

test_that("kube_create POSTs and hints at kube_apply on AlreadyExists", {
  f <- local_verbs_api()
  cm <- list(apiVersion = "v1", kind = "ConfigMap",
             metadata = list(name = "demo"), data = list(a = "1"))
  out <- withVisible(kube_create(f$k, cm))
  expect_false(out$visible)
  expect_s3_class(out$value, "rk8s_object")
  expect_equal(last_req(f)$path, "/api/v1/namespaces/default/configmaps")
  expect_error(kube_create(f$k, cm), "kube_apply", class = "rk8s_api_error")
})

test_that("kube_patch sends merge, strategic and json patches", {
  f <- local_verbs_api()
  f$seed("apps/v1", "deployments",
         list(metadata = list(name = "web", namespace = "default"),
              spec = list(replicas = 1L)))
  out <- withVisible(kube_patch(f$k, "deployment/web",
                                patch = list(spec = list(replicas = 2L))))
  expect_false(out$visible)
  expect_equal(out$value$spec$replicas, 2L)
  expect_equal(last_req(f)$type, "application/merge-patch+json")
  # patch given positionally after a ref with an embedded name
  kube_patch(f$k, "deployment/web", list(spec = list(replicas = 4L)))
  expect_equal(kube_get(f$k, "deployment/web")$spec$replicas, 4L)
  kube_patch(f$k, "deployment", "web", list(metadata = list(labels = list(a = "b"))),
             type = "strategic")
  expect_equal(last_req(f, "PATCH")$type, "application/strategic-merge-patch+json")
  res <- kube_patch(f$k, "deployment/web", type = "json",
                    patch = list(op = "replace", path = "/spec/replicas", value = 3L))
  r <- last_req(f, "PATCH")
  expect_equal(r$type, "application/json-patch+json")
  expect_match(r$body, '^\\[\\{"op"')
  expect_equal(res$spec$replicas, 3L)
})

test_that("kube_get(missing_ok = TRUE) returns NULL on 404 only", {
  f <- local_verbs_api()
  expect_null(kube_get(f$k, "configmap/nope", missing_ok = TRUE))
  expect_error(kube_get(f$k, "configmap/nope"), class = "rk8s_api_error")
})

# --- m1: kube_scale -----------------------------------------------------------

test_that("kube_scale(k, 'deployment/web', 3) scales; non-scalable kinds error", {
  f <- local_verbs_api()
  f$seed("apps/v1", "deployments",
         list(metadata = list(name = "web", namespace = "default"),
              spec = list(replicas = 1L)))
  out <- withVisible(kube_scale(f$k, "deployment/web", 3))
  expect_false(out$visible)
  expect_equal(out$value$spec$replicas, 3L)
  r <- last_req(f, "PATCH")
  expect_equal(r$path, "/apis/apps/v1/namespaces/default/deployments/web/scale")
  # old style with named replicas still works
  kube_scale(f$k, "deployment", "web", replicas = 5)
  expect_equal(body_of(last_req(f, "PATCH"))$spec$replicas, 5L)
  expect_error(kube_scale(f$k, "daemonset/x", 2), "no scale subresource")
  expect_error(kube_scale(f$k, "deployment", "web", 3), "must be a single")
  # a CRD with a scale subresource works
  f$seed("example.com/v1", "sites", list(metadata = list(name = "s", namespace = "default")))
  expect_equal(kube_scale(f$k, "site/s", 2)$spec$replicas, 2L)
})

# --- m2: kube_logs ------------------------------------------------------------

test_that("kube_logs accepts pod refs and workload refs", {
  f <- local_verbs_api()
  f$seed("v1", "pods",
         fake_pod("web-1", labels = list(app = "web"), ready = FALSE),
         fake_pod("web-2", labels = list(app = "web"), ready = TRUE),
         fake_pod("other", labels = list(app = "db"), ready = TRUE))
  f$seed("apps/v1", "deployments",
         list(metadata = list(name = "web", namespace = "default"),
              spec = list(selector = list(matchLabels = list(app = "web")))))
  expect_match(kube_logs(f$k, "pod/other"), "log of other")
  expect_match(kube_logs(f$k, "other"), "log of other")
  expect_message(out <- kube_logs(f$k, "deployment/web"), "web-2")
  expect_match(out, "log of web-2")
  sel <- Filter(function(r) r$path == "/api/v1/namespaces/default/pods", f$requests())
  expect_match(sel[[1]]$query, "labelSelector=app%3Dweb")
})

test_that("kube_logs(follow = TRUE) feeds on_line callbacks and can stop", {
  f <- local_verbs_api()
  f$seed("v1", "pods", fake_pod("p"))
  lines <- character()
  kube_logs(f$k, "p", follow = TRUE, on_line = function(l) {
    lines <<- c(lines, l); TRUE
  })
  expect_equal(lines, c("log of p", "line 2"))
  lines <- character()
  kube_logs(f$k, "p", follow = TRUE, on_line = function(l) {
    lines <<- c(lines, l); FALSE
  })
  expect_equal(lines, "log of p")
  expect_error(kube_logs(f$k, "missing", follow = TRUE, on_line = identity),
               "pod not found", class = "rk8s_api_error")
})

test_that("label_selector_of handles matchExpressions and plain maps", {
  expect_equal(rk8s:::label_selector_of(list(matchLabels = list(a = "1"),
    matchExpressions = list(list(key = "t", operator = "In", values = list("x", "y")),
                            list(key = "z", operator = "DoesNotExist")))),
    "a=1,t in (x,y),!z")
  expect_equal(rk8s:::label_selector_of(list(app = "web")), "app=web")
  expect_null(rk8s:::label_selector_of(NULL))
})

# --- m3: rk8s_object, visibility, print ---------------------------------------

test_that("verbs return rk8s_object; mutators are invisible; print hides managedFields", {
  f <- local_verbs_api()
  f$seed("v1", "configmaps",
         list(apiVersion = "v1", kind = "ConfigMap",
              metadata = list(name = "c", namespace = "default",
                              managedFields = list(list(manager = "secret-sauce")))))
  obj <- kube_get(f$k, "cm/c")
  expect_s3_class(obj, "rk8s_object")
  out <- capture.output(print(obj))
  expect_match(out[1], "<ConfigMap> default/c")
  expect_false(any(grepl("secret-sauce", out)))
  a <- withVisible(kube_apply(f$k, list(apiVersion = "v1", kind = "ConfigMap",
                                         metadata = list(name = "n"))))
  expect_false(a$visible)
  expect_s3_class(a$value, "rk8s_object")
  d <- withVisible(kube_delete(f$k, "cm/c"))
  expect_false(d$visible)
  expect_s3_class(d$value, "rk8s_object")
  expect_equal(d$value$kind, "Status")
  multi <- kube_apply(f$k, '
apiVersion: v1
kind: ConfigMap
metadata: {name: m1}
---
apiVersion: v1
kind: ConfigMap
metadata: {name: m2}
')
  expect_length(multi, 2)
  expect_s3_class(multi[[2]], "rk8s_object")
})

test_that("rk8s_object manifests serialize like plain lists", {
  x <- structure(list(a = list("sh")), class = c("rk8s_object", "list"))
  expect_equal(as.character(jsonlite::toJSON(x, auto_unbox = TRUE)), '{"a":["sh"]}')
})

# --- m4: print.Kube -----------------------------------------------------------

test_that("printing a Kube shows context, server, namespace and user", {
  cfg <- Configuration$new(host = "https://k.example:6443", context_name = "kind-x")
  k <- Kube$new(ApiClient$new(cfg), namespace = "team")
  k$user <- "kind-x-admin"
  out <- capture.output(print(k))
  expect_equal(out[1], "<Kube>")
  expect_true(any(grepl("context: +kind-x$", out)))
  expect_true(any(grepl("server: +https://k.example:6443", out)))
  expect_true(any(grepl("namespace: +team", out)))
  expect_true(any(grepl("user: +kind-x-admin", out)))
  expect_false(any(grepl("clone|.__enclos_env__", out)))
})

# --- m8: ConfigMap / Secret data coercion -------------------------------------

test_that("ConfigMap/Secret data values are coerced to strings", {
  f <- local_verbs_api()
  kube_apply(f$k, list(apiVersion = "v1", kind = "ConfigMap",
                       metadata = list(name = "c"),
                       data = list(enabled = TRUE, n = 3L, x = 1.5, big = 1e6,
                                   s = "str")))
  b <- body_of(last_req(f, "PATCH"))
  expect_identical(b$data, list(enabled = "true", n = "3", x = "1.5",
                                big = "1000000", s = "str"))
  kube_apply(f$k, '
apiVersion: v1
kind: Secret
metadata: {name: s}
stringData:
  flag: yes
  off: no
')
  b <- body_of(last_req(f, "PATCH"))
  expect_identical(b$stringData$flag, "true")
  expect_identical(b$stringData$off, "false")
  # YAML 1.1 boolean words stay strings as keys; booleans elsewhere stay logical
  y <- rk8s:::yaml_load_k8s("on: yes\nn: [no]\nspec: {hostNetwork: true}")
  expect_identical(names(y), c("on", "n", "spec"))
  expect_identical(y$on, TRUE)
  expect_identical(y$n, list(FALSE))
  expect_identical(y$spec$hostNetwork, TRUE)
  expect_error(kube_apply(f$k, list(apiVersion = "v1", kind = "ConfigMap",
                                    metadata = list(name = "c"),
                                    data = list(a = NA))),
               "data\\$a is NA")
  # other kinds are left alone
  d <- rk8s:::coerce_config_data(list(apiVersion = "v1", kind = "Pod",
                                      data = list(a = TRUE)))
  expect_identical(d$data$a, TRUE)
})

# --- m12: selectors -----------------------------------------------------------

test_that("label/field selectors accept named lists and named vectors", {
  expect_equal(rk8s:::selector_string(list(app = "web", tier = "fe")), "app=web,tier=fe")
  expect_equal(rk8s:::selector_string(c(app = "web")), "app=web")
  expect_equal(rk8s:::selector_string("app=web"), "app=web")
  expect_equal(rk8s:::selector_string(c("a=1", "b!=2")), "a=1,b!=2")
  expect_error(rk8s:::selector_string(list("web")), "named")
  f <- local_verbs_api()
  f$seed("v1", "pods", fake_pod("a", labels = list(app = "web")), fake_pod("b"))
  l <- kube_list(f$k, "pods", label_selector = list(app = "web"),
                 field_selector = c(`status.phase` = "Running"))
  expect_equal(length(l$items), 1)
  q <- last_req(f)$query
  expect_match(q, "labelSelector=app%3Dweb")
  expect_match(q, "fieldSelector=status.phase%3DRunning")
})

# --- m13: apply conflict hint -------------------------------------------------

test_that("a 409 apply conflict mentions force = TRUE; force sends force=true", {
  f <- local_verbs_api()
  f$conflict("c")
  cm <- list(apiVersion = "v1", kind = "ConfigMap", metadata = list(name = "c"))
  err <- tryCatch(kube_apply(f$k, cm), error = function(e) e)
  expect_s3_class(err, "rk8s_api_error")
  expect_match(conditionMessage(err), "force = TRUE")
  kube_apply(f$k, cm, force = TRUE)
  expect_match(last_req(f, "PATCH")$query, "force=true")
})

test_that("an object from kube_get() can be applied and created again", {
  api <- local_verbs_api()
  api$seed("v1", "configmaps", list(apiVersion = "v1", kind = "ConfigMap",
    metadata = list(name = "c", namespace = "default", resourceVersion = "7",
                    uid = "u-1", managedFields = list(list(
                      manager = "kubectl", operation = "Apply", apiVersion = "v1",
                      fieldsType = "FieldsV1", fieldsV1 = list(a = 1)))),
    data = list(a = "1")))
  obj <- kube_get(api$k, "configmap/c")
  expect_false(is.null(obj$metadata$managedFields))
  obj$data$a <- "2"
  kube_apply(api$k, obj)
  copy <- obj
  copy$metadata$name <- "c2"
  kube_create(api$k, copy)
  bodies <- lapply(Filter(function(r) r$method %in% c("PATCH", "POST"),
                          api$requests()),
                   function(r) jsonlite::fromJSON(r$body, simplifyVector = FALSE))
  expect_length(bodies, 2L)
  # The API server refuses managedFields in an apply ("must be nil") and a
  # resourceVersion in a create.
  expect_null(bodies[[1]]$metadata$managedFields)
  expect_equal(bodies[[1]]$metadata$resourceVersion, "7")   # kept: a precondition
  expect_null(bodies[[2]]$metadata$managedFields)
  expect_null(bodies[[2]]$metadata$resourceVersion)
  expect_null(bodies[[2]]$metadata$uid)
})
