# Lab 24: PriorityClass and Patch Operations

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 24` before starting the timer. Work in `~/cka-practice/24/files`.
Namespace(s): exercise-24.

## Task

Create namespace exercise-24. Create PriorityClass high-priority with value 999999999 and description "Critical workload". Create Deployment critical-app (busybox:1.36, one long-running replica) without a priority class. Use kubectl patch to add priorityClassName high-priority. Verify the replacement Pod's class and priority. Create a second long-running Deployment at lower priority and compare scheduling order/priority; do not assume existing Pods are preempted without resource contention.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
