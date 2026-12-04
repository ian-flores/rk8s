# V1GitRepoVolumeSource

Represents a volume that is populated with the contents of a git
repository. Git repo volumes do not support ownership management. Git
repo volumes support SELinux relabeling.

## Details

DEPRECATED: GitRepo is deprecated. To provision a container with a git
repo, mount an EmptyDir into an InitContainer that clones the repo using
git, then mount the EmptyDir into the Pod's container.

## Constructor


    V1GitRepoVolumeSource$new(directory = NULL, repository = NULL,
      revision = NULL)
    x <- V1GitRepoVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `directory`:

  String.

- `repository`:

  String. Required.

- `revision`:

  String.
