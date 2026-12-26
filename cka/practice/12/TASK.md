# Lab 12: Static persistent storage

**Difficulty:** Medium | **Domain:** Storage | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 12` on the control plane. Work in the namespace(s) cka-12.

## Task

1. Create a 200Mi ReadWriteOnce PVC named records using the existing PV cka-12-records (no dynamic provisioner).
2. Create a Pod writer using busybox:1.36 and mount the PVC at /data on k8s-worker-1. Write a marker to /data/marker.
3. Delete and recreate writer with the same PVC and show the marker still exists.

## Evidence to submit

- Bound PVC/PV, mount and data persistence across Pod recreation.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
