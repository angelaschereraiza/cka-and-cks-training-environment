# Lab 09: Kubeadm upgrade across nodes

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 25 min

**Environment:** manual. Run `cka-lab.sh prepare 09` to stage any local files; follow the environment requirements below.

Run on a fresh disposable copy of your kubeadm training cluster, never on a cluster needed for ongoing CKS work. Kubernetes apt repositories are minor-version-specific; consult https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/kubeadm-upgrade/. No automatic downgrade or cleanup; rebuild the test cluster when finished.

## Task

1. Record Kubernetes component versions and confirm all nodes and core services are healthy. Take a verified etcd snapshot before changes.
2. Choose the next supported Kubernetes minor release available in the package repositories (never skip a minor); if unavailable, use a newer patch of the current minor and record that limitation.
3. Upgrade kubeadm and the control-plane components first, then update the control-plane kubelet and kubectl. Perform the required package hold/unhold and service steps.
4. Upgrade both workers one at a time: respect draining, version skew and the worker-specific kubeadm upgrade workflow. Restore schedulability after each.
5. Verify every node reports the target version and Ready, control-plane components are healthy, and workloads still run.

## Evidence to submit

- Snapshot status, upgrade plan, sequence of commands, package/component versions and final nodes/core workloads.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
