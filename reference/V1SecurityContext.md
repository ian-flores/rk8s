# V1SecurityContext

SecurityContext holds security configuration that will be applied to a
container. Some fields are present in both SecurityContext and
PodSecurityContext. When both are set, the values in SecurityContext
take precedence.

## Constructor


    V1SecurityContext$new(allow_privilege_escalation = NULL,
      app_armor_profile = NULL, capabilities = NULL, privileged = NULL,
      proc_mount = NULL, read_only_root_filesystem = NULL,
      run_as_group = NULL, run_as_non_root = NULL, run_as_user = NULL,
      se_linux_options = NULL, seccomp_profile = NULL,
      windows_options = NULL)
    x <- V1SecurityContext$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allow_privilege_escalation`:

  Logical.

- `app_armor_profile`:

  [V1AppArmorProfile](https://ian-flores.github.io/rk8s/reference/V1AppArmorProfile.md).

- `capabilities`:

  [V1Capabilities](https://ian-flores.github.io/rk8s/reference/V1Capabilities.md).

- `privileged`:

  Logical.

- `proc_mount`:

  String.

- `read_only_root_filesystem`:

  Logical.

- `run_as_group`:

  Integer.

- `run_as_non_root`:

  Logical.

- `run_as_user`:

  Integer.

- `se_linux_options`:

  [V1SELinuxOptions](https://ian-flores.github.io/rk8s/reference/V1SELinuxOptions.md).

- `seccomp_profile`:

  [V1SeccompProfile](https://ian-flores.github.io/rk8s/reference/V1SeccompProfile.md).

- `windows_options`:

  [V1WindowsSecurityContextOptions](https://ian-flores.github.io/rk8s/reference/V1WindowsSecurityContextOptions.md).
