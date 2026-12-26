# Lab 06: Rolling update and rollback

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

**Environment:** cluster. Run `cka-lab.sh prepare 06` on the control plane. Work in the namespace(s) cka-06.

## Task

1. Wait for Deployment release-web to be available. Update its container to nginx:1.28-alpine with a rolling strategy that permits no unavailable replicas and at most one surge.
2. Record the rollout history and confirm all three Pods use the new image.
3. Roll back to the previous revision and verify three available replicas with the original image.

## Evidence to submit

- Rollout history, final available replicas, before/after images and update commands.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
