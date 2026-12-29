# Lab 08: Node Drain and Cordon

**Difficulty:** Easy | **Domain:** Cluster Architecture | **Time target:** 10 min

Run `cka-lab.sh prepare 08` before starting the timer. Work in `~/cka-practice/08/files`.
Namespace(s): exercise-08.

## Task

On your training cluster, choose a worker and cordon it, verifying SchedulingDisabled. In `exercise-08`, create Deployment `drain-test` with 3 replicas of nginx:1.27 and inspect placement. Drain that worker, accounting for DaemonSets and emptyDir. Establish that non-DaemonSet workload Pods have moved off it. Uncordon the node. Scale drain-test to 6 and check placement on the restored worker. Leave both workers schedulable.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
