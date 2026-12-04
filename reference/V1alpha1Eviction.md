# V1alpha1Eviction

Eviction initiates an eviction process, which should ideally result in a
graceful eviction of a .spec.target (e.g. termination of a pod).

## Details

The evictionrequest-controller observes intents of all EvictionRequests
and transforms them into Evictions. It manages the Eviction lifecycle.
Requesters are preserved in .status.requesters even after they have
withdrawn their request. If all requesters withdraw their eviction
intent for a common target, the eviction will be canceled. Once all
EvictionRequest corresponding to this Eviction .spec.target have been
removed, this Eviction object will eventually be garbage collected.

If the target is a pod, the .status.targetResponders is populated from
Pod's .spec.evictionResponders.

Responders should observe and communicate through the .status to help
with the eviction of the target when they see their state == Active in
.status.targetResponders. ResponderStatus struct should then be
periodically updated to indicate the progress or completion of the
eviction process by each responder in .status.responders. If
.status.responders.heartbeatTime is not updated within the heartbeat
deadline defined by the Eviction API (currently 20 minutes), the
eviction is passed over to the next responder with a lower priority.

If there are no other responders and the target is a pod, the last
default imperative-eviction.k8s.io/evictor responder with a priority of
100 will evict the pod using the imperative Eviction API
(pods/\<name\>/eviction subresource).

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1Eviction$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1alpha1Eviction$from_list(list(...))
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

  [V1alpha1EvictionSpec](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionSpec.md).
  Required.

- `status`:

  [V1alpha1EvictionStatus](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionStatus.md).
