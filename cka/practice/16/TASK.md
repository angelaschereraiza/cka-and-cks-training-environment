# Lab 16: CPU-based autoscaling

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** addon. Run `cka-lab.sh prepare 16` on the control plane. Work in the namespace(s) cka-16.

Requires metrics-server; see ADDONS.md. The hpa-example image generates CPU load per request. If capacity prevents scale-up, document actual metrics and scheduling constraint.

## Task

1. Confirm the resource metrics API is operational. Set CPU requests on the existing Deployment if required.
2. Create HPA web with minimum 1, maximum 5 replicas and CPU target 50% utilization.
3. Generate HTTP load using a temporary Pod, observe HPA targets and at least one scale-up, then stop load. Explain why CPU requests affect utilization.

## Evidence to submit

- HPA conditions and target, metrics output, scale-up observation and load cleanup.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
