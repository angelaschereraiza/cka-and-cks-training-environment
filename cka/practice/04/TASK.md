# Lab 04: Least-privilege RBAC

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 04` on the control plane. Work in the namespace(s) cka-04.

## Task

1. Create ServiceAccount audit-agent. Grant it get, list and watch on Pods and get on Services only in cka-04.
2. Use a namespaced Role and RoleBinding. No other permissions are required.
3. Verify access using impersonation, including that deletion of Pods, reading Secrets and listing Pods in another namespace are denied.

## Evidence to submit

- Role/RoleBinding and authorization results for both allowed and denied requests.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
