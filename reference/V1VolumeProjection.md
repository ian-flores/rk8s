# V1VolumeProjection

Projection that may be projected along with other supported volume
types. Exactly one of these fields must be set.

## Constructor


    V1VolumeProjection$new(cluster_trust_bundle = NULL, config_map = NULL,
      downward_api = NULL, pod_certificate = NULL, secret = NULL,
      service_account_token = NULL)
    x <- V1VolumeProjection$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `cluster_trust_bundle`:

  [V1ClusterTrustBundleProjection](https://ian-flores.github.io/rk8s/reference/V1ClusterTrustBundleProjection.md).

- `config_map`:

  [V1ConfigMapProjection](https://ian-flores.github.io/rk8s/reference/V1ConfigMapProjection.md).

- `downward_api`:

  [V1DownwardAPIProjection](https://ian-flores.github.io/rk8s/reference/V1DownwardAPIProjection.md).

- `pod_certificate`:

  [V1PodCertificateProjection](https://ian-flores.github.io/rk8s/reference/V1PodCertificateProjection.md).

- `secret`:

  [V1SecretProjection](https://ian-flores.github.io/rk8s/reference/V1SecretProjection.md).

- `service_account_token`:

  [V1ServiceAccountTokenProjection](https://ian-flores.github.io/rk8s/reference/V1ServiceAccountTokenProjection.md).
