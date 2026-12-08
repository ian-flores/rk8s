#' Load configuration from a kubeconfig file
#'
#' Mirrors `kubernetes.config.load_kube_config()` from the Python client.
#' Reads the kubeconfig YAML, selects a context, and returns a populated
#' [Configuration].
#'
#' Like `kubectl`, a `$KUBECONFIG` holding several paths (separated by `:`,
#' or `;` on Windows) is merged: for clusters, users and contexts the first
#' file that defines a name wins, `current-context` comes from the first file
#' that sets it, and relative paths resolve against the file they appear in.
#' Missing files in the list are ignored.
#'
#' Supported authentication: bearer `token` / `tokenFile`, client
#' certificates (file or inline data), basic auth, `exec` credential plugins
#' (including `provideClusterInfo`), and the `oidc` `auth-provider`
#' (the id-token is refreshed with the refresh-token when it expires). The
#' cluster's `proxy-url`, `tls-server-name` and `insecure-skip-tls-verify`
#' and the context's `namespace` are honoured.
#'
#' @param config_file Path to a kubeconfig. Defaults to `$KUBECONFIG` (merged
#'   as described above) or `~/.kube/config`.
#' @param context Context name. Defaults to the kubeconfig's `current-context`.
#' @param persist_config If `TRUE`, write refreshed OIDC tokens back to the
#'   kubeconfig file that defined the user (like the Python client). The
#'   default `FALSE` never modifies kubeconfig files.
#'
#' @return A [Configuration]. Problems with the kubeconfig (missing file,
#'   malformed YAML, unknown context, missing cluster or user entry) raise an
#'   `rk8s_config_error` condition; see [rk8s-conditions].
#' @examples
#' # A sample kubeconfig shipped with the package. With no file given,
#' # load_kube_config() reads $KUBECONFIG or ~/.kube/config.
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' cfg <- load_kube_config(sample)
#' cfg
#' cfg <- load_kube_config(sample, context = "prod")   # pick a context
#' client <- ApiClient$new(cfg)
#' @export
load_kube_config <- function(config_file = NULL, context = NULL,
                             persist_config = FALSE) {
  kc <- read_kubeconfig(resolve_kubeconfig_paths(config_file))
  load_kube_config_from_dict(kc, context = context,
                             persist_config = persist_config)
}

#' List contexts in a kubeconfig
#'
#' @inheritParams load_kube_config
#' @return A data frame with one row per context and columns `name`,
#'   `cluster`, `user`, `namespace` (character, `NA` when unset) and
#'   `current` (logical, `TRUE` for the kubeconfig's `current-context`).
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' ctx <- list_kube_config_contexts(sample)
#' ctx
#' ctx$name[ctx$current]
#' @export
list_kube_config_contexts <- function(config_file = NULL) {
  kc <- read_kubeconfig(resolve_kubeconfig_paths(config_file))
  ctxs <- kc$contexts %||% list()
  field <- function(f) vapply(ctxs, function(x) {
    v <- if (identical(f, "name")) x$name else x$context[[f]]
    if (is.null(v) || !length(v)) NA_character_ else as.character(v[[1]])
  }, character(1))
  name <- field("name")
  cur <- kc$`current-context`
  data.frame(
    name = name, cluster = field("cluster"), user = field("user"),
    namespace = field("namespace"),
    current = !is.na(name) & !is.null(cur) & name %in% cur,
    stringsAsFactors = FALSE
  )
}

#' Shorthand for loading config + constructing an [ApiClient].
#'
#' @inheritParams load_kube_config
#' @return An [ApiClient].
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' client <- new_client_from_config(sample)
#' core <- CoreV1Api$new(client)
#' \dontrun{
#' # Needs a cluster to talk to:
#' core$list_namespace()
#' }
#' @export
new_client_from_config <- function(config_file = NULL, context = NULL) {
  ApiClient$new(configuration = load_kube_config(config_file, context))
}

#' Load configuration from the in-cluster service account
#'
#' Uses the CA bundle and token mounted at
#' `/var/run/secrets/kubernetes.io/serviceaccount/` and the
#' `KUBERNETES_SERVICE_HOST`/`KUBERNETES_SERVICE_PORT` env vars, matching the
#' semantics of `kubernetes.config.load_incluster_config()` and client-go's
#' `rest.InClusterConfig()`.
#'
#' @return A [Configuration].
#' @examples
#' # Outside a pod there is no service account, and this is a config error:
#' cfg <- tryCatch(load_incluster_config(), rk8s_config_error = function(e) NULL)
#' if (!is.null(cfg)) client <- ApiClient$new(cfg)
#' @export
load_incluster_config <- function() {
  host <- Sys.getenv("KUBERNETES_SERVICE_HOST", unset = "")
  port <- Sys.getenv("KUBERNETES_SERVICE_PORT", unset = "")
  if (!nzchar(host) || !nzchar(port)) {
    config_error("Not running in-cluster: KUBERNETES_SERVICE_HOST / ",
                 "KUBERNETES_SERVICE_PORT are not set.")
  }
  sa_dir <- "/var/run/secrets/kubernetes.io/serviceaccount"
  token_file <- file.path(sa_dir, "token")
  ca_file <- file.path(sa_dir, "ca.crt")
  if (!file.exists(token_file) || !file.exists(ca_file)) {
    config_error("In-cluster service account token or CA missing at ", sa_dir,
                 file = sa_dir)
  }
  cfg <- Configuration$new(
    host = sprintf("https://%s", if (grepl(":", host, fixed = TRUE))
                     sprintf("[%s]:%s", host, port) else sprintf("%s:%s", host, port)),
    token_file = token_file,
    ssl_ca_cert = ca_file,
    verify_ssl = TRUE,
    context_name = "in-cluster"
  )
  ns_file <- file.path(sa_dir, "namespace")
  if (file.exists(ns_file)) {
    cfg$namespace <- trimws(readLines(ns_file, n = 1, warn = FALSE))
  }
  cfg
}

# ---- internal ----------------------------------------------------------------

resolve_kubeconfig_paths <- function(config_file) {
  if (!is.null(config_file)) {
    config_file <- path.expand(config_file)
    if (!file.exists(config_file)) {
      config_error(sprintf("kubeconfig file '%s' does not exist.", config_file),
                   file = config_file)
    }
    return(normalizePath(config_file))
  }
  env <- Sys.getenv("KUBECONFIG", unset = "")
  if (nzchar(env)) {
    paths <- strsplit(env, .Platform$path.sep, fixed = TRUE)[[1]]
    paths <- path.expand(paths[nzchar(paths)])
    paths <- unique(paths[file.exists(paths)])
    if (!length(paths)) {
      config_error("None of the files in KUBECONFIG exist: ", env)
    }
    return(normalizePath(paths))
  }
  default <- path.expand("~/.kube/config")
  if (!file.exists(default)) {
    config_error(sprintf(paste0(
      "No kubeconfig found: '%s' does not exist and KUBECONFIG is not set. ",
      "Pass `config_file`, set KUBECONFIG, or use load_incluster_config() ",
      "inside a cluster."), default), file = default)
  }
  normalizePath(default)
}

# Read and merge one or more kubeconfig files (client-go semantics: first
# definition of a name wins). Every cluster/user/context entry is tagged with
# the file it came from (`.origin`) so relative paths can be resolved and
# refreshed credentials written back to the right file.
read_kubeconfig <- function(paths) {
  merged <- list(clusters = list(), users = list(), contexts = list(),
                 `current-context` = NULL)
  for (p in paths) {
    kc <- tryCatch(yaml::read_yaml(p), error = function(e) {
      config_error(sprintf("Could not parse kubeconfig '%s': %s", p,
                           conditionMessage(e)), file = p)
    }) %||% list()
    if (!is.list(kc) || (length(kc) && is.null(names(kc)))) {
      config_error(sprintf(paste0(
        "kubeconfig '%s' is not a YAML mapping (expected keys such as ",
        "clusters, users, contexts)."), p), file = p)
    }
    for (sect in c("clusters", "users", "contexts")) {
      have <- vapply(merged[[sect]], function(x) x$name %||% "", character(1))
      for (item in kc[[sect]] %||% list()) {
        if (is.null(item$name) || item$name %in% have) next
        item$.origin <- p
        merged[[sect]][[length(merged[[sect]]) + 1]] <- item
        have <- c(have, item$name)
      }
    }
    cur <- kc$`current-context`
    if (is.null(merged$`current-context`) && !is.null(cur) && nzchar(cur)) {
      merged$`current-context` <- cur
    }
  }
  merged
}

strip_origin <- function(x) { x$.origin <- NULL; x }

# The cluster extension client-go hands to exec plugins as `cluster.config`.
exec_extension_config <- function(extensions) {
  for (e in extensions %||% list()) {
    if (identical(e$name, "client.authentication.k8s.io/exec")) return(e$extension)
  }
  NULL
}

load_kube_config_from_dict <- function(kc, context = NULL, base_dir = getwd(),
                                       persist_config = FALSE) {
  if (is.null(kc$contexts) || length(kc$contexts) == 0) {
    config_error("kubeconfig has no contexts.")
  }
  available <- vapply(kc$contexts, function(x) x$name %||% "", character(1))
  avail_txt <- paste0("Available contexts: ",
                      paste0("'", available, "'", collapse = ", "), ".")
  ctx_name <- context %||% kc$`current-context`
  if (is.null(ctx_name) || !nzchar(ctx_name)) {
    config_error("No context specified and the kubeconfig has no ",
                 "current-context. Pass `context`. ", avail_txt)
  }
  ctx <- find_named(kc$contexts, ctx_name, "context")
  if (is.null(ctx)) {
    config_error(sprintf("Context '%s' not found in kubeconfig. %s",
                         ctx_name, avail_txt))
  }
  origin <- ctx$.origin

  cl_name <- ctx$context[["cluster"]]
  if (is.null(cl_name) || !nzchar(cl_name)) {
    config_error(sprintf("Context '%s' does not name a cluster.", ctx_name),
                 file = origin)
  }
  cluster <- find_named(kc$clusters, cl_name, "cluster")
  if (is.null(cluster)) {
    config_error(sprintf(
      "Cluster '%s' (used by context '%s') not found in kubeconfig.",
      cl_name, ctx_name), file = origin)
  }
  if (is.null(cluster$cluster[["server"]]) ||
      !nzchar(cluster$cluster[["server"]])) {
    config_error(sprintf("Cluster '%s' in kubeconfig has no server.", cl_name),
                 file = cluster$.origin %||% origin)
  }
  user_name <- ctx$context[["user"]]
  user <- NULL
  if (!is.null(user_name) && nzchar(user_name)) {
    user <- find_named(kc$users, user_name, "user")
    if (is.null(user)) {
      config_error(sprintf(
        "User '%s' (used by context '%s') not found in kubeconfig.",
        user_name, ctx_name), file = origin)
    }
  }

  cl <- cluster$cluster
  usr <- if (!is.null(user)) user$user else list()
  cluster_dir <- if (!is.null(cluster$.origin)) dirname(cluster$.origin) else base_dir
  user_dir <- if (!is.null(user$.origin)) dirname(user$.origin) else base_dir

  cfg <- Configuration$new(
    host = cl[["server"]],
    verify_ssl = !isTRUE(cl[["insecure-skip-tls-verify"]]),
    context_name = ctx_name
  )
  ns <- ctx$context[["namespace"]]
  if (!is.null(ns) && nzchar(ns)) cfg$namespace <- ns
  if (!is.null(cl[["proxy-url"]]) && nzchar(cl[["proxy-url"]])) {
    cfg$proxy <- cl[["proxy-url"]]
  }
  if (!is.null(cl[["tls-server-name"]]) && nzchar(cl[["tls-server-name"]])) {
    cfg$tls_server_name <- cl[["tls-server-name"]]
  }

  # NOTE: use `[[` for every kubeconfig key: `$` does partial matching on
  # lists, so `usr$token` would silently read `tokenFile`, and
  # "certificate-authority" would match "certificate-authority-data".
  cfg$ssl_ca_cert <- materialize_pem(cl[["certificate-authority"]],
                                      cl[["certificate-authority-data"]],
                                      cluster_dir, suffix = "ca.crt")
  cfg$cert_file <- materialize_pem(usr[["client-certificate"]],
                                    usr[["client-certificate-data"]],
                                    user_dir, suffix = "client.crt")
  cfg$key_file <- materialize_pem(usr[["client-key"]],
                                   usr[["client-key-data"]],
                                   user_dir, suffix = "client.key")

  if (!is.null(usr[["token"]]) && nzchar(usr[["token"]])) {
    cfg$api_key <- list(authorization = paste("Bearer", usr[["token"]]))
  } else if (!is.null(usr[["tokenFile"]])) {
    cfg$token_file <- path_rel(usr[["tokenFile"]], user_dir)
  }
  if (!is.null(usr[["username"]])) {
    cfg$username <- usr[["username"]]
    cfg$password <- usr[["password"]]
  }
  if (!is.null(usr[["exec"]])) {
    ex <- usr[["exec"]]
    # Like client-go: a bare name is looked up on PATH, an absolute path is
    # used as-is, and a relative path with a separator is relative to the
    # kubeconfig file.
    cmd <- ex$command %||% ""
    if (grepl("/", cmd, fixed = TRUE) && !startsWith(cmd, "/")) {
      ex$command <- path_rel(cmd, user_dir)
    }
    cfg$exec <- ex
    cfg$exec_cluster <- drop_nulls(list(
      server = cl[["server"]],
      `tls-server-name` = cl[["tls-server-name"]],
      `insecure-skip-tls-verify` = cl[["insecure-skip-tls-verify"]],
      `certificate-authority-data` = cl[["certificate-authority-data"]] %||%
        if (!is.null(cfg$ssl_ca_cert))
          base64enc::base64encode(readBin(cfg$ssl_ca_cert, "raw",
                                          file.info(cfg$ssl_ca_cert)$size)),
      `proxy-url` = cl[["proxy-url"]],
      config = exec_extension_config(cl[["extensions"]])
    ))
  }
  if (!is.null(usr[["auth-provider"]])) {
    ap <- usr[["auth-provider"]]
    if (!identical(ap$name, "oidc")) {
      config_error(sprintf(paste0(
        "kubeconfig user '%s' uses the '%s' auth-provider, which Kubernetes ",
        "removed in v1.26. Switch to its exec credential plugin (e.g. ",
        "gke-gcloud-auth-plugin for GKE, kubelogin for AKS)."),
        user$name, ap$name), file = user$.origin)
    }
    cfg$auth_provider <- list(
      name = "oidc", config = ap$config %||% list(), user_name = user$name,
      kubeconfig = if (isTRUE(persist_config)) user$.origin else NULL,
      base_dir = user_dir
    )
  }
  cfg
}

find_named <- function(items, name, key) {
  for (it in items) if (identical(it$name, name)) return(it)
  NULL
}

# Resolve either an inline base64 blob or a file path (absolute, or relative to
# the kubeconfig's directory) into an on-disk PEM file. Returns NULL if neither.
materialize_pem <- function(path, data, base_dir, suffix) {
  if (!is.null(path) && nzchar(path)) {
    return(path_rel(path, base_dir))
  }
  if (!is.null(data) && nzchar(data)) {
    return(write_secret_file(base64enc::base64decode(data), suffix))
  }
  NULL
}

path_rel <- function(p, base_dir) {
  if (is.null(p)) return(NULL)
  if (startsWith(p, "/") || grepl("^[A-Za-z]:", p)) p else file.path(base_dir, p)
}
