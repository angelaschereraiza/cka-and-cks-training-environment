# Lab 11: Troubleshoot Cluster Components

**Difficulty:** Hard | **Domain:** Troubleshooting | **Time target:** 25 min

Run `cka-lab.sh prepare 11` before starting the timer. Work in `~/cka-practice/11/files`.
Namespace(s): exercise-11. Use the disposable CKA training profile only.

## Task

Work on this disposable kubeadm cluster, not a production cluster.

A. On k8s-worker-1 stop kubelet, observe the node transition out of Ready, inspect service logs, get kubelet running again and verify Ready.

B. A DNS fault is staged in the live CoreDNS configuration. Use a temporary BusyBox Pod in exercise-11 to investigate service resolution. Inspect CoreDNS Pods/logs, ConfigMap and kube-dns endpoints; restore correct DNS and prove service name resolution.

C. Inspect kube-proxy placement, logs, ConfigMap and node packet-filter rules; record any anomalies without inventing faults.

D. Locate the live API server audit policy and log path. Find an authentication failure and an RBAC-denied request in the audit log, correlating identity, operation and result.

Finish with all nodes Ready and healthy API/DNS. Never share credentials or complete audit log contents. A recovery command is available outside the timed task.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
