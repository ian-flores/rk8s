# V1EphemeralContainer

An EphemeralContainer is a temporary container that you may add to an
existing Pod for user-initiated activities such as debugging. Ephemeral
containers have no resource or scheduling guarantees, and they will not
be restarted when they exit or when a Pod is removed or restarted. The
kubelet may evict a Pod if an ephemeral container causes the Pod to
exceed its resource allocation.

## Details

To add an ephemeral container, use the ephemeralcontainers subresource
of an existing Pod. Ephemeral containers may not be removed or
restarted.

## Constructor


    V1EphemeralContainer$new(args = NULL, command = NULL, env = NULL,
      env_from = NULL, image = NULL, image_pull_policy = NULL,
      lifecycle = NULL, liveness_probe = NULL, name = NULL, ports = NULL,
      readiness_probe = NULL, resize_policy = NULL, resources = NULL,
      restart_policy = NULL, restart_policy_rules = NULL,
      security_context = NULL, startup_probe = NULL, stdin = NULL,
      stdin_once = NULL, target_container_name = NULL,
      termination_message_path = NULL, termination_message_policy = NULL,
      tty = NULL, volume_devices = NULL, volume_mounts = NULL,
      working_dir = NULL)
    x <- V1EphemeralContainer$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `args`:

  List of strings.

- `command`:

  List of strings.

- `env`:

  List of
  [V1EnvVar](https://ian-flores.github.io/rk8s/reference/V1EnvVar.md).

- `env_from`:

  List of
  [V1EnvFromSource](https://ian-flores.github.io/rk8s/reference/V1EnvFromSource.md).

- `image`:

  String.

- `image_pull_policy`:

  String.

- `lifecycle`:

  [V1Lifecycle](https://ian-flores.github.io/rk8s/reference/V1Lifecycle.md).

- `liveness_probe`:

  [V1Probe](https://ian-flores.github.io/rk8s/reference/V1Probe.md).

- `name`:

  String. Required.

- `ports`:

  List of
  [V1ContainerPort](https://ian-flores.github.io/rk8s/reference/V1ContainerPort.md).

- `readiness_probe`:

  [V1Probe](https://ian-flores.github.io/rk8s/reference/V1Probe.md).

- `resize_policy`:

  List of
  [V1ContainerResizePolicy](https://ian-flores.github.io/rk8s/reference/V1ContainerResizePolicy.md).

- `resources`:

  [V1ResourceRequirements](https://ian-flores.github.io/rk8s/reference/V1ResourceRequirements.md).

- `restart_policy`:

  String.

- `restart_policy_rules`:

  List of
  [V1ContainerRestartRule](https://ian-flores.github.io/rk8s/reference/V1ContainerRestartRule.md).

- `security_context`:

  [V1SecurityContext](https://ian-flores.github.io/rk8s/reference/V1SecurityContext.md).

- `startup_probe`:

  [V1Probe](https://ian-flores.github.io/rk8s/reference/V1Probe.md).

- `stdin`:

  Logical.

- `stdin_once`:

  Logical.

- `target_container_name`:

  String.

- `termination_message_path`:

  String.

- `termination_message_policy`:

  String.

- `tty`:

  Logical.

- `volume_devices`:

  List of
  [V1VolumeDevice](https://ian-flores.github.io/rk8s/reference/V1VolumeDevice.md).

- `volume_mounts`:

  List of
  [V1VolumeMount](https://ian-flores.github.io/rk8s/reference/V1VolumeMount.md).

- `working_dir`:

  String.
