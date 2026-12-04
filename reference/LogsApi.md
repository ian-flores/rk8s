# LogsApi

Typed client for the `Logs` operations of the Kubernetes API.

## Constructor


    api <- LogsApi$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### log_file_list_handler()

LogFileListHandler


    api$log_file_list_handler()

### log_file_handler()

LogFileHandler


    api$log_file_handler(logpath)
