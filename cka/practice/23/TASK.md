# Lab 23: Resource Requests Tuning (Pods Won't Schedule)

**Difficulty:** Hard | **Domain:** Workloads & Scheduling | **Time target:** 20 min

Run `cka-lab.sh prepare 23` before starting the timer. Work in `~/cka-practice/23/files`.
Namespace(s): exercise-23, exercise-23-capacity.

## Task

Create namespace exercise-23 and Deployment `web` with 3 replicas of nginx:1.27; request 512Mi memory and 500m CPU per Pod. The two worker nodes are deliberately constrained by baseline reservations. Observe Pending Pods, inspect scheduling events, node allocatable capacity and existing requests. Calculate a feasible per-Pod request (CPU and memory) for all 3 replicas and patch the Deployment accordingly. Confirm all three are Running; document your calculation without removing the baseline reservations.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
