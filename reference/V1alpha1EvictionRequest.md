# V1alpha1EvictionRequest

EvictionRequest defines a request that should ideally result in a
graceful eviction of a .spec.target (e.g. termination of a pod).

## Details

The evictionrequest-controller observes intents of all EvictionRequests
and transforms them into Evictions. - .spec.requester is set as a label
on the Eviction for easier lookup. - Each target can have a set of
responders assigned to it. Eviction objects are observed by these
responders, who implement the eviction logic and update the Eviction's
status with progress.

There is many-to-many relationship between EvictionRequests and
Evictions in general. And many-to-one if the target is a pod.

If all requesters withdraw their eviction intent for a common target,
the eviction will be canceled. Deleting an EvictionRequest also counts
as a withdrawal. Once all EvictionRequest of a target are removed, the
corresponding Evictions are eventually garbage collected.

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionRequest$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1alpha1EvictionRequest$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1alpha1EvictionRequestSpec](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionRequestSpec.md).
  Required.

- `status`:

  [V1alpha1EvictionRequestStatus](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionRequestStatus.md).
