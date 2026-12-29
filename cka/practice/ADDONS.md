# Automatically staged prerequisites

This is an administrator reference, not a file to execute during the timed exercise.
Run only `cka-lab.sh prepare ID`. The preparation script waits for the needed resources. Internet access on the training nodes is required for public images, charts and release manifests.

| Exercise | Preparation |
|---|---|
| 07 | Dynamic default local-path StorageClass if none exists |
| 11, 20 | API server audit policy and local audit log; 11 stages DNS failure |
| 12, 25 | Node-local directories on the two workers |
| 15, 19 | Traefik 43.4.0, Gateway API v1.7.0 CRDs, accepted GatewayClass and IngressClass; HTTP port 80, internal ClusterIP; NO student Gateway, HTTPRoute or Ingress |
| 16 | Metrics Server v0.8.0, metrics verified; insecure kubelet TLS only on newly installed disposable-lab Metrics Server |
| 23 | Real CPU capacity reservations on the two worker nodes; no student Deployment |
| 26 | Docker installed on worker-1 and drained; kubelet configuration recovery backup |
| 27 | Docker, kind v0.31.0 (v1.35.0 digest-pinned nodes), CNI disabled; Tigera Operator v3.33.1 manifest staged, not installed |
| 29 | Broken etcd endpoint in the live API server manifest; recovery baseline outside the static Pod directory |
| 30 | Running TLS 1.3-only nginx app and synthetic self-signed certificate |
| 31 | Argo CD v3.6.7 official installation manifest staged, not installed |

For lab 15/19, test HTTP using the internal controller Service (e.g. access from a temporary Pod or port-forward the Service). No public cloud load balancer is created. Use the existing GatewayClass/IngressClass named traefik.
For 27, kind runs inside the control-plane VM; if it lacks RAM/disk, use a larger disposable control-plane VM after reviewing the Terraform plan and costs. It does not create paid machines automatically.

Bitnami charts/images can be unavailable; lab 13 includes a small local nginx fallback if the public chart fails. Installing the chart, upgrading and rolling back still belong to the student.
