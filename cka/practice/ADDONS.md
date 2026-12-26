# Optional component and sandbox prerequisites

These are manual prerequisites, not answers to the practice tasks. The normal Cilium cluster stays unchanged until you choose to install an add-on. Check the installed Kubernetes version, inspect manifests/chart versions, read the official compatibility information, and pin the release you intend to install. Never run these instructions against production.

## 15 and 19 — Traefik

For Gateway API and classic Ingress training, use a compatible Traefik Helm chart. This avoids replacing Cilium. Check whether Gateway API CRDs or a compatible GatewayClass/IngressClass already exist before installing anything. Reuse them if suitable.

- Gateway API provider: https://doc.traefik.io/traefik/providers/kubernetes-gateway/
- Official chart: https://github.com/traefik/traefik-helm-chart
- Gateway API releases: https://github.com/kubernetes-sigs/gateway-api/releases

Install the **standard** Gateway API CRDs for the chosen chart/provider version if absent; enable the Gateway API and Kubernetes Ingress providers in the chart values. Use a dedicated namespace such as cka-traefik, ClusterIP Service, and no public load balancer. Example after checking the chosen version and chart values:

```bash
helm repo add traefik https://traefik.github.io/charts
helm repo update
helm search repo traefik/traefik --versions
helm show values traefik/traefik --version VERSION
# Replace VERSION with the chosen version; install matching Gateway API CRDs first.
helm upgrade --install cka-traefik traefik/traefik --version VERSION \
  --namespace cka-traefik --create-namespace \
  --set providers.kubernetesGateway.enabled=true \
  --set providers.kubernetesIngress.enabled=true \
  --set gateway.enabled=false \
  --set service.type=ClusterIP
kubectl get gatewayclasses,ingressclasses
kubectl -n cka-traefik get svc,pods
```

Use port-forward against the controller Service and an appropriate Host header for tests; consult the controller's entrypoint and listener configuration. If a class is not created by the chart, consult its controller name and define a class during the exercise. To remove only the dedicated release when finished, use Helm uninstall with its release and namespace. Do not delete shared Gateway API CRDs or classes.

## 16 — Metrics Server

Use an installed metrics-service if the metrics API is already available. Otherwise choose a release compatible with the cluster using the upstream matrix and install its published components manifest or chart.

- https://github.com/kubernetes-sigs/metrics-server/releases
- https://kubernetes-sigs.github.io/metrics-server/

Confirm it can reach kubelets on the private network, validate kubelet serving certificates, and check APIService availability with kubectl. On kubeadm, self-signed serving certificates may require configuring signed serving certificates; the upstream insecure TLS option is for disposable testing only, not a production fix. Verify that kubectl top nodes and kubectl top pods work before the HPA task. Remove only an instance installed expressly for this lab.

## 18 and 26 — Docker / CRI adapter

Use a fresh Ubuntu 24.04 VM (local or separately provisioned) with sudo and internet. Keep the primary training cluster untouched. Install crictl independently if missing; use matching architecture and a compatible binary or package. Do not switch kubelet runtime or join nodes to the main training cluster.

- Docker on Ubuntu: https://docs.docker.com/engine/install/ubuntu/
- CRI adapter release packages / source: https://github.com/Mirantis/cri-dockerd/releases
- Adapter installation instructions: https://github.com/Mirantis/cri-dockerd
- crictl: https://github.com/kubernetes-sigs/cri-tools/releases

The student is responsible for installing packages, setting up systemd units and verifying the actual socket; no package or working configuration is delivered as an answer. Destroy the disposable host or revert its snapshot afterward.

## 27 — Calico isolated cluster

Use a separate Linux host with Docker and kind installed, not the three-node Cilium environment. The staged kind configuration disables the default CNI and defines two workers. Choose a supported kind node image and compatible Calico release.

- kind setup: https://kind.sigs.k8s.io/docs/user/quick-start/
- Operator-based Calico installation: https://docs.tigera.io/calico/latest/getting-started/kubernetes/quickstart

Always confirm the kubeconfig context is the isolated kind cluster before applying the operator manifests. The nodes may be NotReady before installation, as intended. Do not try to remove Cilium. Delete the named isolated cluster once the exercise is complete.

## 31 — Argo CD

This optional product practice needs adequate CPU/memory and outbound Git access. Use a disposable training cluster; verify an Argo CD installation and its CRDs do not already exist. Follow the official instructions for your chosen pinned version, in the dedicated argocd namespace.

- https://argo-cd.readthedocs.io/en/stable/getting_started/
- https://github.com/argoproj/argo-cd/releases
- https://github.com/argoproj/argocd-example-apps

Keep the exact install manifest used for eventual removal. Do not expose the API/UI publicly; use kubectl and internal inspection to verify Application status. Clean up the practice Application first; remove the dedicated Argo CD installation only if you installed it for this exercise and there are no other Applications. If you are unsure about shared CRDs or cluster-scoped resources, leave them installed or rebuild the disposable cluster.
