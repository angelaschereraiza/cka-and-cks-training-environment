# Lab 11: Multi-layer cluster troubleshooting

**Difficulty:** Hard | **Domain:** Troubleshooting | **Time target:** 25 min

**Environment:** cluster. Run `cka-lab.sh prepare 11` on the control plane. Work in the namespace(s) cka-11.

The scheduler file is staged from the real control-plane manifest during prepare when readable; otherwise the included representative excerpt is used. Never copy the excerpt into the live static manifest directory.

## Task

1. Deployment orders must serve HTTP with two Ready replicas; Deployment relay must serve HTTP with one Ready replica. Both are currently broken in different ways.
2. Service orders and Service relay should provide working HTTP endpoints. Fix all causes without changing resource names, requested replica counts or the existing service ports.
3. Diagnose why the control-plane scheduler configuration staged at FILES/scheduler.yaml is invalid compared with the live scheduler. Repair the staged file only, and explain the effect the fault would have on scheduling.
4. Inspect kubelet health, node status, system Pods, API readiness and certificate expiration. Record findings without altering the running control plane.
5. From the existing client, demonstrate both HTTP services work.

## Evidence to submit

- Diagnosis by symptom, corrected manifests or commands, rollout readiness, endpoint and HTTP proof, corrected staged file and system checks.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
