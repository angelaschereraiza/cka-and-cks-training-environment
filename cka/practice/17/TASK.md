# Lab 17: Debugging a running Pod

**Difficulty:** Medium | **Domain:** Troubleshooting | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 17` on the control plane. Work in the namespace(s) cka-17.

## Task

1. Use kubectl debug to add an ephemeral container to Pod minimal-web with a suitable troubleshooting image.
2. Without replacing the original Pod, inspect DNS, listening ports and shared Pod network connectivity.
3. Create a temporary debug copy of the Pod with a shell, inspect it, then delete only the copy.

## Evidence to submit

- Ephemeral container status, diagnostic outputs, original Pod still Ready and copy removed.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
