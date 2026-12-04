# V1WindowsSecurityContextOptions

WindowsSecurityContextOptions contain Windows-specific options and
credentials.

## Constructor


    V1WindowsSecurityContextOptions$new(gmsa_credential_spec = NULL,
      gmsa_credential_spec_name = NULL, host_process = NULL,
      run_as_user_name = NULL)
    x <- V1WindowsSecurityContextOptions$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `gmsa_credential_spec`:

  String.

- `gmsa_credential_spec_name`:

  String.

- `host_process`:

  Logical.

- `run_as_user_name`:

  String.
