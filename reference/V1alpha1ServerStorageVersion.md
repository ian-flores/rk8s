# V1alpha1ServerStorageVersion

An API server instance reports the version it can decode and the version
it encodes objects to when persisting objects in the backend.

## Constructor


    V1alpha1ServerStorageVersion$new(api_server_id = NULL,
      decodable_versions = NULL, encoding_version = NULL,
      served_versions = NULL)
    x <- V1alpha1ServerStorageVersion$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_server_id`:

  String. Required.

- `decodable_versions`:

  List of strings. Required.

- `encoding_version`:

  String. Required.

- `served_versions`:

  List of strings.
