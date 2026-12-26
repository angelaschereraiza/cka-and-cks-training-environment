# Lab 23: Resource requests, limits and scheduling pressure

**Difficulty:** Hard | **Domain:** Workloads & Scheduling | **Time target:** 20 min

**Environment:** cluster. Run `cka-lab.sh prepare 23` on the control plane. Work in the namespace(s) cka-23.

## Task

1. Deployment analytics should run three replicas; each Pod contains worker and helper. Diagnose why not all replicas become available using Pod and ReplicaSet events, quota and allocatable resources.
2. Set worker requests to 200m CPU and 128Mi memory, limits to 400m CPU and 256Mi memory. Set helper requests to 50m CPU and 64Mi memory, limits to 100m CPU and 128Mi memory.
3. Preserve a final replica count of three, both containers and the existing namespace quota. Resolve any quota-related rollout deadlock without expanding quota. Confirm all Pods run, compute aggregate requests and limits, and show quota usage.
4. Explain QoS classification and why reducing limits alone would not fix scheduling.

## Evidence to submit

- Initial diagnosis, final container resources, 3 Ready replicas, quota usage, aggregate calculations and QoS.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
