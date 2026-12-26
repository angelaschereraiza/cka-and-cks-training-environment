# Lab 13: Helm installation and upgrade

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 13` on the control plane. Work in the namespace(s) cka-13.

Requires Helm 3 or compatible Helm CLI, normally installed by your bootstrap. No remote chart required.

## Task

1. Use the local chart FILES/chart to install release shop into cka-13 with two replicas.
2. Upgrade the same release to three replicas using a values override and change the image tag to 1.28-alpine.
3. Inspect the release history and roll back to revision 1. Verify the deployed replica count and image.

## Evidence to submit

- Helm status/history, upgrade values/commands and rollback evidence.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
