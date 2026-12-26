# Lab 29: Diagnose etcd connectivity

**Difficulty:** Hard | **Domain:** Troubleshooting | **Time target:** 20 min

**Environment:** cluster. Run `cka-lab.sh prepare 29` on the control plane. Work in the namespace(s) cka-29.

The fault is in a staged client profile, not the live cluster. This preserves CKS availability while still exercising the real TLS-enabled etcd endpoint.

## Task

1. An etcd health-check profile in FILES/etcd-health.sh is failing. Execute it with appropriate sudo privileges on k8s-control-1 and diagnose all endpoint and TLS configuration faults.
2. Inspect the running etcd static Pod, its listen/client URLs, relevant certificate paths and live API state. Correct the staged profile to query the healthy local etcd.
3. Show endpoint health, endpoint status and member list using authenticated TLS. Save a consistent snapshot in your workspace and verify its metadata using a compatible etcd tool.
4. Explain how an incorrect kube-apiserver etcd endpoint would affect the API; do not modify its live manifest or restore a snapshot over live data.

## Evidence to submit

- Initial failure and diagnosis, fixed profile, actual health/status/member outputs, snapshot verification.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
