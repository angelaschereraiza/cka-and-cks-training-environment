# Lab 22: Pod priorities and scheduling

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 22` on the control plane. Work in the namespace(s) cka-22.

## Task

1. Create two non-default PriorityClasses cka-22-batch (value 1000) and cka-22-urgent (value 10000). The urgent class must not preempt other Pods.
2. Run two busybox Pods, assigning the corresponding classes. Observe the resolved numeric priority and preemption policy.
3. Explain the effect on ordering when both Pods are pending.

## Evidence to submit

- PriorityClass manifests and Pod priority/preemption fields.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
