# Lab 27: Install Calico using the Tigera Operator

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 30 min

**Environment:** manual. Run `cka-lab.sh prepare 27` to stage any local files; follow the environment requirements below.

Do not install Calico into your existing Cilium cluster. On a separate Linux host with Docker and kind: use the supplied FILES/kind.yaml with `kind create cluster --name cka-calico --config FILES/kind.yaml` (choose a supported kind node image if required). Verify context kind-cka-calico before applying anything. See ADDONS.md. Delete only that kind cluster after use.

## Task

1. Create an isolated Kubernetes cluster with no CNI using the provided kind configuration or disposable kubeadm nodes. Inspect the configured Pod CIDR (do not assume the default).
2. Choose a Calico release compatible with the Kubernetes version. Install the required Tigera Operator components and configure its Installation custom resource with an IP pool matching the Pod CIDR and VXLAN or BGP.
3. Wait for all Calico components, nodes and CoreDNS to become healthy. Create Pods on separate nodes; verify cross-node Pod networking and DNS.
4. Create and test a NetworkPolicy that denies unauthorized ingress but allows labelled clients. Destroy the isolated cluster afterward.

## Evidence to submit

- Cluster CIDR, operator/Installation YAML and Calico health, Ready nodes, cross-node traffic, DNS and both permitted/denied connections.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
