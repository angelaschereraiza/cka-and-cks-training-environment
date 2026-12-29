# CKA guided practice: 34 upstream-aligned exercises

This catalog follows all 34 public [theplatformlab CKA exercises](https://github.com/theplatformlab/CKA-Certified-Kubernetes-Administrator/tree/main/exercises), including all 10 Hard exercises. Names, images, labels, requested resources and verification criteria are aligned. These are public practice materials, not verified live exam questions. See [source mapping and deviations](SOURCE-MAPPING.md).

## Exam-mode workflow

Run on k8s-control-1 as student in the disposable three-node training cluster:

```bash
cka-lab.sh list
cka-lab.sh prepare 15
cka-lab.sh task 15
cd ~/cka-practice/15/files
# Start your timer, solve the exercise, collect evidence.
cka-lab.sh cleanup 15
```

Preparation installs prerequisites on demand, waits for readiness and creates only the required starting state. When a task asks you to create a namespace, Deployment, Gateway, Role, etc., it is not made for you. No solution manifests are included. Keep the cluster clean by cleaning up each exercise after feedback, especially before node maintenance and priority exercises. `reset ID` asks for confirmation, removes that exercise's resources and archives your old working directory instead of deleting it.

The default Terraform profile is `cka`. It intentionally skips CKS workloads to prevent unrelated unmanaged Pods blocking drain. Use `training_profile = "both"` to also prepare your existing CKS exercises. For disruptive CKA practice, use a fresh CKA-only cluster; changing the profile of a running CKS cluster does **not** remove any old workloads.

- Ordinary cluster tasks run on Cilium.
- Gateway API/Ingress, local-path storage, Metrics Server and audit logging are prepared automatically as required; see [ADDONS.md](ADDONS.md).
- Exercise 27 prepares a separate kubeadm-based kind cluster (no CNI); follow the printed KUBECONFIG command. Do not apply Calico to the main Cilium cluster.
- Exercise 29 makes the disposable API server unavailable on purpose. Emergency recovery: `cka-lab.sh recover 29`.
- Exercise 26 switches the real container runtime on one worker. Recovery on that worker: `sudo cka-lab-node-recover.sh 26`; verify containerd and Ready, then uncordon.
- Exercise 11 provides emergency DNS recovery with `cka-lab.sh recover 11`. Restart a stopped kubelet via SSH.
- Cleanup deletes only recorded exercise resources; persistent host data, installed shared prerequisites and host modifications are not blindly deleted. Clean up static manifests and runtime components as directed. Never use these scripts on production.

## Catalog

| ID | Topic | Difficulty | Minutes |
|---|---|---|---:|
| 01 | [Pod Basics](01/TASK.md) | Easy | 10 |
| 02 | [Multi-Container Pod (Sidecar Logging)](02/TASK.md) | Medium | 15 |
| 03 | [ConfigMap and Secret](03/TASK.md) | Easy | 10 |
| 04 | [RBAC](04/TASK.md) | Medium | 15 |
| 05 | [NetworkPolicy](05/TASK.md) | Medium | 20 |
| 06 | [Deployment Rolling Update and Rollback](06/TASK.md) | Easy | 10 |
| 07 | [StatefulSet Deployment](07/TASK.md) | Medium | 15 |
| 08 | [Node Drain and Cordon](08/TASK.md) | Easy | 10 |
| 09 | [kubeadm Cluster Upgrade](09/TASK.md) | Hard | 25 |
| 10 | [Static Pod](10/TASK.md) | Easy | 10 |
| 11 | [Troubleshoot Cluster Components](11/TASK.md) | Hard | 25 |
| 12 | [Storage: PV, PVC, and StorageClass](12/TASK.md) | Medium | 15 |
| 13 | [Helm Install, Upgrade, and Rollback](13/TASK.md) | Medium | 15 |
| 14 | [Kustomize: Base and Overlay](14/TASK.md) | Medium | 15 |
| 15 | [Gateway API: Gateway and HTTPRoute](15/TASK.md) | Medium | 20 |
| 16 | [Horizontal Pod Autoscaler](16/TASK.md) | Medium | 15 |
| 17 | [kubectl debug: Pod and Node](17/TASK.md) | Medium | 15 |
| 18 | [CRI-dockerd Installation & Configuration](18/TASK.md) | Medium | 15 |
| 19 | [Classic Ingress](19/TASK.md) | Medium | 15 |
| 20 | [Pod Security Standards](20/TASK.md) | Medium | 15 |
| 21 | [Jobs and CronJobs](21/TASK.md) | Medium | 15 |
| 22 | [PriorityClass](22/TASK.md) | Medium | 15 |
| 23 | [Resource Requests Tuning (Pods Won't Schedule)](23/TASK.md) | Hard | 20 |
| 24 | [PriorityClass and Patch Operations](24/TASK.md) | Medium | 15 |
| 25 | [Storage with WaitForFirstConsumer Binding](25/TASK.md) | Hard | 20 |
| 26 | [CRI-dockerd Installation and Configuration](26/TASK.md) | Hard | 30 |
| 27 | [CNI Installation (Calico/Tigera Operator)](27/TASK.md) | Hard | 30 |
| 28 | [Complex NetworkPolicy (Multi-Namespace, Traffic Control)](28/TASK.md) | Hard | 25 |
| 29 | [Troubleshoot Broken Cluster (Incorrect etcd Endpoint)](29/TASK.md) | Hard | 20 |
| 30 | [TLS Configuration Update (Cipher Support)](30/TASK.md) | Hard | 20 |
| 31 | [Argo CD Setup (GitOps Deployment)](31/TASK.md) | Hard | 25 |
| 32 | [Troubleshoot a Service with No Endpoints](32/TASK.md) | Medium | 15 |
| 33 | [Named Container Ports and NodePort](33/TASK.md) | Medium | 15 |
| 34 | [CRD Discovery and kubectl explain](34/TASK.md) | Medium | 15 |
