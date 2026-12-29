# Lab 07: StatefulSet Deployment

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 07` before starting the timer. Work in `~/cka-practice/07/files`.
Namespace(s): exercise-07.

## Task

In namespace `exercise-07`, create headless Service `mysql` (port 3306) and StatefulSet `mysql`, 3 replicas, nginx:1.28, matching app=mysql labels, governing service mysql. Give each replica its own RWO 1Gi claim via volumeClaimTemplates named `data`, mounted at /data. Use the available dynamic StorageClass. Observe ordered startup (mysql-0/1/2), PVCs and stable DNS. Write a file in mysql-1, delete it, and verify its identity and storage persist. Scale to 4 then 2. Delete StatefulSet and verify PVCs remain. (The nginx image is used only for demonstrating StatefulSet identity, not as a MySQL server.)

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
