# Lab 10: Static Pod

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

Run `cka-lab.sh prepare 10` before starting the timer. Work in `~/cka-practice/10/files`.
Namespace(s): exercise-10.

## Task

Identify the node's configured static-Pod directory. Create a static Pod `static-web` in `exercise-10` with image nginx:1.27, container port 80. Verify the mirror Pod name includes its node name. Try deleting the mirror through Kubernetes and observe the result. Remove only your own static manifest and verify the Pod disappears.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
