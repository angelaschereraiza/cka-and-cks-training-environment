# Lab 14: Kustomize overlays

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 14` on the control plane. Work in the namespace(s) cka-14.

## Task

1. Complete the staged overlay FILES/overlays/prod. Keep FILES/base unchanged.
2. For production, set the web Deployment to three replicas, image nginx:1.28-alpine and common label environment=prod; prefix resource names with prod-.
3. Render the overlay, apply it in cka-14, inspect the resulting Deployment and Service selector.

## Evidence to submit

- Overlay YAML, rendered output and correct available Deployment and matching Service selector.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
