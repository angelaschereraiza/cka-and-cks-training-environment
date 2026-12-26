# Lab 25: Topology-aware volume binding

**Difficulty:** Hard | **Domain:** Storage | **Time target:** 20 min

**Environment:** cluster. Run `cka-lab.sh prepare 25` on the control plane. Work in the namespace(s) cka-25.

Static hostPath volumes with explicit node affinity model topology without a cloud CSI driver. Host directories are scoped to this lab.

## Task

1. Inspect the two static PVs. Create a StorageClass cka-25-wffc using kubernetes.io/no-provisioner and delayed binding (WaitForFirstConsumer).
2. Create a 500Mi ReadWriteOnce PVC data using the StorageClass; demonstrate that before a consumer is scheduled it remains Pending.
3. Create a busybox consumer Pod constrained to k8s-worker-2 by nodeSelector (do not use nodeName), mounting data at /data.
4. Confirm the PVC binds to the PV available on worker 2 and not worker 1. Write and retrieve a marker file; explain how binding was coordinated with scheduling.

## Evidence to submit

- StorageClass and claim before/after, binding and node affinity, Pod placement and persistent data.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
