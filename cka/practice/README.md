# CKA guided practice — 34 labs

Original exam-style tasks adapted to the existing Ubuntu / kubeadm / Cilium environment. The topic and difficulty mapping follows the upstream [theplatformlab exercise index](https://github.com/theplatformlab/CKA-Certified-Kubernetes-Administrator/blob/main/exercises/README.md), checked 2026-12-26 (34 topics, all 10 Hard). These are practice tasks, not exam questions or predictions. No solutions are supplied in advance.

## Workflow

Run on the training control plane as student:

```bash
cka-lab.sh list
cka-lab.sh prepare 01
cka-lab.sh task 01
# Solve, save commands and verification output in ~/cka-practice/01.
cka-lab.sh cleanup 01
# Or: cka-lab.sh reset 01 (destroys the lab's resources and local working files)
```

Each lab has its own namespace(s) and optional manifests and local files. Preparation is on demand; it never installs add-ons, modifies the live control plane, solves the task, or applies all 34 workloads at once. `FILES/` in prompts means `~/cka-practice/<ID>/files/` (or your CKA_WORKDIR override). Keep your own notes elsewhere before resetting.

- `cluster`: ordinary isolated practice. `disruptive`: node maintenance only on the disposable training cluster.
- `addon`: requires optional infrastructure; see [ADDONS.md](ADDONS.md). Installation is manual and intentionally not bundled into the CKS system service.
- `manual`: separate test host or disposable cluster. The helper only stages files and prints requirements.
- Cleanup removes the designated exercise namespaces and listed lab-specific cluster objects. It does not undo node changes, uninstall add-ons, erase hostPath data or destroy external clusters. Follow each task's cleanup instructions.
- All prompts and evidence requirements are in English. For guided study, submit commands/manifests and evidence (never secrets); receive corrections before advancing.

## Catalog

| ID | Topic | Domain | Difficulty | Minutes | Mode |
|---|---|---|---|---:|---|
| 01 | [Pods and labels](01/TASK.md) | Workloads & Scheduling | Easy | 10 | cluster |
| 02 | [Multiple containers and shared volume](02/TASK.md) | Workloads & Scheduling | Medium | 15 | cluster |
| 03 | [Configuration and credentials](03/TASK.md) | Workloads & Scheduling | Easy | 10 | cluster |
| 04 | [Least-privilege RBAC](04/TASK.md) | Cluster Architecture | Medium | 15 | cluster |
| 05 | [Ingress traffic isolation](05/TASK.md) | Services & Networking | Medium | 20 | cluster |
| 06 | [Rolling update and rollback](06/TASK.md) | Workloads & Scheduling | Easy | 10 | cluster |
| 07 | [Stateful workload](07/TASK.md) | Workloads & Scheduling | Medium | 15 | cluster |
| 08 | [Node maintenance and disruption](08/TASK.md) | Cluster Architecture | Easy | 10 | disruptive |
| 09 | [Kubeadm upgrade across nodes](09/TASK.md) | Cluster Architecture | Hard | 25 | manual |
| 10 | [Kubelet-managed static Pod](10/TASK.md) | Workloads & Scheduling | Easy | 10 | cluster |
| 11 | [Multi-layer cluster troubleshooting](11/TASK.md) | Troubleshooting | Hard | 25 | cluster |
| 12 | [Static persistent storage](12/TASK.md) | Storage | Medium | 15 | cluster |
| 13 | [Helm installation and upgrade](13/TASK.md) | Cluster Architecture | Medium | 15 | cluster |
| 14 | [Kustomize overlays](14/TASK.md) | Cluster Architecture | Medium | 15 | cluster |
| 15 | [Gateway API routing](15/TASK.md) | Services & Networking | Medium | 20 | addon |
| 16 | [CPU-based autoscaling](16/TASK.md) | Workloads & Scheduling | Medium | 15 | addon |
| 17 | [Debugging a running Pod](17/TASK.md) | Troubleshooting | Medium | 15 | cluster |
| 18 | [CRI adapter setup (supplemental)](18/TASK.md) | Cluster Architecture | Medium | 15 | manual |
| 19 | [Ingress routing](19/TASK.md) | Services & Networking | Medium | 15 | addon |
| 20 | [Pod Security admission](20/TASK.md) | Workloads & Scheduling | Medium | 15 | cluster |
| 21 | [Jobs and CronJobs](21/TASK.md) | Workloads & Scheduling | Medium | 15 | cluster |
| 22 | [Pod priorities and scheduling](22/TASK.md) | Workloads & Scheduling | Medium | 15 | cluster |
| 23 | [Resource requests, limits and scheduling pressure](23/TASK.md) | Workloads & Scheduling | Hard | 20 | cluster |
| 24 | [Change workload priorities](24/TASK.md) | Workloads & Scheduling | Medium | 15 | cluster |
| 25 | [Topology-aware volume binding](25/TASK.md) | Storage | Hard | 20 | cluster |
| 26 | [CRI-dockerd installation and diagnostics (supplemental)](26/TASK.md) | Cluster Architecture | Hard | 30 | manual |
| 27 | [Install Calico using the Tigera Operator](27/TASK.md) | Cluster Architecture | Hard | 30 | manual |
| 28 | [Cross-namespace ingress and egress controls](28/TASK.md) | Services & Networking | Hard | 25 | cluster |
| 29 | [Diagnose etcd connectivity](29/TASK.md) | Troubleshooting | Hard | 20 | cluster |
| 30 | [Repair TLS web-service configuration (supplemental)](30/TASK.md) | Supplemental | Hard | 20 | cluster |
| 31 | [GitOps application delivery with Argo CD (supplemental)](31/TASK.md) | Cluster Architecture | Hard | 25 | addon |
| 32 | [Service endpoint troubleshooting](32/TASK.md) | Services & Networking | Medium | 15 | cluster |
| 33 | [Named ports and NodePort Services](33/TASK.md) | Services & Networking | Medium | 15 | cluster |
| 34 | [API discovery and custom resources](34/TASK.md) | Cluster Architecture | Medium | 15 | cluster |

## Test status

The files can be checked without a live cluster. Run `python3 tests/check_cka_practice.py` (requires PyYAML) from the repository checkout for offline catalog, fixture and CLI tests. No live Kubernetes/Hetzner deployment is claimed by this update. Optional add-ons and VM exercises need runtime validation and version-compatible upstream releases.
