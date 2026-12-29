# Lab 04: RBAC

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

Run `cka-lab.sh prepare 04` before starting the timer. Work in `~/cka-practice/04/files`.
Namespace(s): exercise-04.

## Task

Create namespace `exercise-04` and ServiceAccount `dev-sa`. Define Role `pod-manager`: pods get/list/watch/create/delete; services get/list. Bind it to dev-sa using RoleBinding `dev-pod-access`. Prove pod listing is allowed there but not in default.

Create ClusterRole `node-viewer` granting get/list nodes and ClusterRoleBinding `dev-node-access` to dev-sa. Prove this account can list nodes. Diagnose its inability to delete deployments, test deployment permissions, and list its effective namespaced permissions.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
