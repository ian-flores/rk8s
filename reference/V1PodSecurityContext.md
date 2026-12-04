# V1PodSecurityContext

PodSecurityContext holds pod-level security attributes and common
container settings. Some fields are also present in
container.securityContext. Field values of container.securityContext
take precedence over field values of PodSecurityContext.

## Constructor


    V1PodSecurityContext$new(app_armor_profile = NULL, fs_group = NULL,
      fs_group_change_policy = NULL, run_as_group = NULL,
      run_as_non_root = NULL, run_as_user = NULL,
      se_linux_change_policy = NULL, se_linux_options = NULL,
      seccomp_profile = NULL, supplemental_groups = NULL,
      supplemental_groups_policy = NULL, sysctls = NULL,
      windows_options = NULL)
    x <- V1PodSecurityContext$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `app_armor_profile`:

  [V1AppArmorProfile](https://ian-flores.github.io/rk8s/reference/V1AppArmorProfile.md).

- `fs_group`:

  Integer.

- `fs_group_change_policy`:

  String.

- `run_as_group`:

  Integer.

- `run_as_non_root`:

  Logical.

- `run_as_user`:

  Integer.

- `se_linux_change_policy`:

  String.

- `se_linux_options`:

  [V1SELinuxOptions](https://ian-flores.github.io/rk8s/reference/V1SELinuxOptions.md).

- `seccomp_profile`:

  [V1SeccompProfile](https://ian-flores.github.io/rk8s/reference/V1SeccompProfile.md).

- `supplemental_groups`:

  List of integers.

- `supplemental_groups_policy`:

  String.

- `sysctls`:

  List of
  [V1Sysctl](https://ian-flores.github.io/rk8s/reference/V1Sysctl.md).

- `windows_options`:

  [V1WindowsSecurityContextOptions](https://ian-flores.github.io/rk8s/reference/V1WindowsSecurityContextOptions.md).
