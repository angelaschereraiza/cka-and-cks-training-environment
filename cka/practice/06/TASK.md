# Lab 06: Deployment Rolling Update and Rollback

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

Run `cka-lab.sh prepare 06` before starting the timer. Work in `~/cka-practice/06/files`.
Namespace(s): exercise-06.

## Task

Create `exercise-06` and Deployment `webapp` with 3 replicas of `nginx:1.28`, RollingUpdate maxSurge=1 and maxUnavailable=0. Record the change cause. Wait for 3 Ready replicas. Update to nginx:1.29, record the cause and watch rollout. Inspect the two revisions. Restore the prior revision and establish that image nginx:1.28 is running.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
