# Lab 08: Node maintenance and disruption

**Difficulty:** Easy | **Domain:** Cluster Architecture | **Time target:** 10 min

**Environment:** disruptive. Run `cka-lab.sh prepare 08` on the control plane. Work in the namespace(s) cka-08.

Use only the disposable training cluster. Draining may temporarily move CKS workloads. Restore the original node schedulability even if the task fails; do not drain if other exercises are in progress.

## Task

1. Inspect workloads on k8s-worker-1 and confirm both workers are Ready. Cordon k8s-worker-1.
2. Drain it using appropriate options for DaemonSets and emptyDir data. Do not force-delete unmanaged Pods or bypass PodDisruptionBudgets.
3. Verify the node is unschedulable and the lab Deployment remains Available on another node. Uncordon and confirm scheduling is enabled.

## Evidence to submit

- Node status before and after, drain command, relocated Pod placement.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
