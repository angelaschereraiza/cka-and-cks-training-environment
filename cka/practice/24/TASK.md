# Lab 24: Change workload priorities

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 24` on the control plane. Work in the namespace(s) cka-24.

## Task

1. Create PriorityClass cka-24-important with value 5000 and no global default.
2. Update the existing Deployment task-runner to use the new class. Ensure its existing Pods are replaced and both new replicas use the requested priority.
3. Remove the priorityClassName from the Deployment when finished; verify rollout and remove the class.

## Evidence to submit

- Deployment template before/after, resolved Pod priorities, cleanup.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
