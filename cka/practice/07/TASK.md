# Lab 07: Stateful workload

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 07` on the control plane. Work in the namespace(s) cka-07.

## Task

1. Create a headless Service peer-web on port 80 and a StatefulSet peer-web with 3 nginx:1.27-alpine replicas, using that Service for network identity.
2. Each Pod must have a distinct hostname and a stable DNS record.
3. Delete peer-web-1, wait for replacement, and verify its stable name and DNS resolution from a busybox client.

## Evidence to submit

- StatefulSet, headless Service, Ready replicas and DNS results after replacement.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
