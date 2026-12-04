# Builds the generated model and API classes from the tables in
# R/gen_tables.R (written by tools/gen/generate.R).
#
# The classes are built when the package loads, each the first time it's
# used (see .onLoad() in R/zzz.R), rather than when the package is
# installed: an R6 class saved in the package carries its own copy of R6's
# internals, and with ~900 classes that made up most of the installed
# size. One shared implementation driven by a table also replaces ~900
# copies of hand-unrolled methods.

# --- Models -----------------------------------------------------------------
#
# A model spec is list(json, r, kind, type, required):
#   json      JSON keys, in spec order
#   r         the matching R field names (snake_case)
#   kind      "p" a plain value, "a" an array of plain values, "o" a map
#             of plain values, "m" one model object, "l" a list or map of
#             model objects
#   type      the model class for kinds "m" and "l", "" otherwise
#   required  JSON keys the spec marks required
# A spec with no fields is a wrapper for a value with no fixed shape
# (IntOrString, Quantity, Time, RawExtension, ...).

make_model_class <- function(name, spec, ns) {
  if (!length(spec$json)) return(make_value_class(name))
  r <- spec$r

  # Dotted locals, since fields can be called anything (V1Container has
  # `env`); the field names are written into the body.
  initialize <- eval(bquote(function() {
    .env <- environment()
    for (.field in .(r)) self[[.field]] <- get(.field, envir = .env)
  }))
  formals(initialize) <- stats::setNames(rep(list(NULL), length(r)), r)

  public <- c(
    stats::setNames(rep(list(NULL), length(r)), r),
    list(
      # Fields the spec doesn't know (added in a newer Kubernetes than the
      # one the classes come from) are kept here and written back by
      # to_list(), so reading an object and writing it back never drops
      # them.
      .unknown = NULL,
      initialize = initialize,
      to_list = function() model_to_list(self, spec)
    )
  )
  generator <- R6::R6Class(name, public = public)
  generator$from_list <- function(x) model_from_list(generator, spec, x, ns)
  if (length(spec$required)) generator$required_fields <- spec$required
  generator
}

make_value_class <- function(name) {
  generator <- R6::R6Class(name, public = list(
    value = NULL,
    initialize = function(value = NULL) self$value <- value,
    to_list = function() self$value
  ))
  generator$from_list <- function(x) generator$new(value = x)
  generator
}

model_to_list <- function(self, spec) {
  # Named, so an object with nothing set is {} on the wire, not [].
  out <- stats::setNames(list(), character())
  for (i in seq_along(spec$json)) {
    value <- self[[spec$r[i]]]
    if (is.null(value)) next
    # NULLs are dropped from the values set here; nested models drop their
    # own, and leave their unknown fields as they are.
    out[[spec$json[i]]] <- switch(spec$kind[i],
      p = drop_nulls_deep(value),
      # As lists, so they stay JSON arrays and objects: the request body is
      # written with auto_unbox, which turns c("sleep") into "sleep" and
      # drops the names of c(app = "web").
      a = drop_nulls_deep(as.list(unname(value))),
      o = drop_nulls_deep(as.list(value)),
      m = value$to_list(),
      l = Filter(Negate(is.null),
                 lapply(value, function(x) if (is.null(x)) NULL else x$to_list()))
    )
  }
  # Fields this release doesn't know are written back exactly as read,
  # explicit nulls included.
  if (length(self$.unknown)) out <- c(out, self$.unknown)
  out
}

model_from_list <- function(generator, spec, x, ns) {
  args <- vector("list", length(spec$json))
  for (i in seq_along(spec$json)) {
    value <- x[[spec$json[i]]]
    if (is.null(value)) next
    args[i] <- list(switch(spec$kind[i],
      p = , a = , o = value,
      m = get(spec$type[i], envir = ns)$from_list(value),
      l = lapply(value, get(spec$type[i], envir = ns)$from_list)
    ))
  }
  names(args) <- spec$r
  obj <- do.call(generator$new, args)
  obj$.unknown <- unknown_fields(x, spec$json)
  obj
}

# --- API classes ------------------------------------------------------------
#
# An API spec is a named list of operations, one per method:
#   path, method        resource path template and HTTP method
#   path_json, path_r   path parameters: their names in the path and in R
#   query_json, query_r query parameters, likewise
#   header_json, header_r
#   body_r              the body argument, "" when there's none
#   body_required       whether the body argument has no default
#   response            the model class of the response, "" for none
#   content_type        request content type (the default, for PATCH)
#   accept
#   patch               TRUE for PATCH: the method takes `content_type`

make_api_class <- function(name, ops, ns) {
  methods <- lapply(names(ops), function(method) make_api_method(method, ops[[method]]))
  names(methods) <- names(ops)
  R6::R6Class(name, public = c(
    list(
      api_client = NULL,
      initialize = function(api_client = ApiClient$new()) {
        self$api_client <- api_client
      }
    ),
    methods
  ))
}

make_api_method <- function(method, op) {
  required <- c(op$path_r, if (nzchar(op$body_r) && op$body_required) op$body_r)
  optional <- c(op$query_r, op$header_r,
                if (nzchar(op$body_r) && !op$body_required) op$body_r)
  args <- c(
    stats::setNames(rep(list(quote(expr = )), length(required)), required),
    stats::setNames(rep(list(NULL), length(optional)), optional),
    if (op$patch) list(content_type = op$content_type)
  )
  # The operation is written into the body, so the method doesn't depend
  # on names that an argument could shadow.
  f <- eval(bquote(function() call_operation(self, .(op), environment())))
  formals(f) <- args
  f
}

call_operation <- function(self, op, env) {
  params <- function(json, r) {
    if (!length(r)) return(list())
    stats::setNames(lapply(r, get, envir = env, inherits = FALSE), json)
  }
  body <- NULL
  if (nzchar(op$body_r)) {
    body <- get(op$body_r, envir = env, inherits = FALSE)
    if (inherits(body, "R6")) body <- body$to_list()
  }
  self$api_client$call_api(
    resource_path = op$path,
    method = op$method,
    path_params = params(op$path_json, op$path_r),
    query_params = params(op$query_json, op$query_r),
    header_params = params(op$header_json, op$header_r),
    body = body,
    response_type = if (nzchar(op$response)) op$response else NULL,
    content_type = if (op$patch) get("content_type", envir = env, inherits = FALSE)
                   else op$content_type,
    accept = op$accept
  )
}

# --- Loading ----------------------------------------------------------------

# Bind each generated class name to a promise that builds it, in the
# package namespace. Called from .onLoad().
bind_generated_classes <- function(ns) {
  for (name in names(.gen_models)) {
    delay_class(name, make_model_class, .gen_models[[name]], ns)
  }
  for (name in names(.gen_apis)) {
    delay_class(name, make_api_class, .gen_apis[[name]], ns)
  }
  invisible(length(.gen_models) + length(.gen_apis))
}

# A function of its own so each promise captures its own arguments; forced
# here, since the caller's loop variables move on before the promise runs.
delay_class <- function(name, maker, spec, ns) {
  force(name); force(maker); force(spec); force(ns)
  delayedAssign(name, maker(name, spec, ns), assign.env = ns)
}
