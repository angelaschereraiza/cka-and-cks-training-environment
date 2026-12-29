# Lab 17: kubectl debug: Pod and Node

**Difficulty:** Medium | **Domain:** Troubleshooting | **Time target:** 15 min

Run `cka-lab.sh prepare 17` before starting the timer. Work in `~/cka-practice/17/files`.
Namespace(s): exercise-17.

## Task

Create namespace exercise-17 and Pod `broken-app` (nginx:1.27). Attach an ephemeral debug container using busybox:1.36 targeting the broken-app container's processes. Inspect processes, filesystem and network; exit. Debug a node with host filesystem access, chroot /host, inspect kubelet status and exit. Delete any node-debugger Pods you created.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
