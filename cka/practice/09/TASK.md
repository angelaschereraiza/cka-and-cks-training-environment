# Lab 09: kubeadm Cluster Upgrade

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 25 min

Run `cka-lab.sh prepare 09` before starting the timer. Work in `~/cka-practice/09/files`.
Node/cluster access as specified below.

## Task

Inspect the installed Kubernetes and kubeadm versions. Upgrade the disposable kubeadm control plane and all workers to the next minor version using the relevant package repository. On the control plane upgrade kubeadm, inspect the upgrade plan, apply the target, upgrade kubelet/kubectl and restart kubelet. On each worker perform maintenance, upgrade kubeadm, apply the node upgrade, upgrade kubelet/kubectl, restart kubelet, and restore scheduling. Prove all nodes are Ready on the target version and the API is healthy. The target follows the actual starting version (fresh v1.36.x lab: v1.37.x); see the staged target note, not a downgrade to the upstream example v1.35.x.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
