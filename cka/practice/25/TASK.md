# Lab 25: Storage with WaitForFirstConsumer Binding

**Difficulty:** Hard | **Domain:** Storage | **Time target:** 20 min

Run `cka-lab.sh prepare 25` before starting the timer. Work in `~/cka-practice/25/files`.
Namespace(s): exercise-25.

## Task

Create namespace exercise-25. Create StorageClass local-storage (provisioner kubernetes.io/no-provisioner, WaitForFirstConsumer). Create PV local-pv-1 (1Gi, RWO, local-storage, local path /tmp/k8s-pv) with appropriate node affinity for a prepared worker. Create PVC local-pvc (1Gi, RWO, local-storage) and observe why it's Pending before any consumer. Create app-pod, busybox:1.36, mounting it at /data and remaining running. Verify Bound and node placement; write and read a file to confirm usable storage.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
