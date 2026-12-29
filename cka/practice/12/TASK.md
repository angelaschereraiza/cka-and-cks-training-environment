# Lab 12: Storage: PV, PVC, and StorageClass

**Difficulty:** Medium | **Domain:** Storage | **Time target:** 15 min

Run `cka-lab.sh prepare 12` before starting the timer. Work in `~/cka-practice/12/files`.
Namespace(s): exercise-12.

## Task

Create namespace `exercise-12`. Create PV `my-pv` (1Gi, ReadWriteOnce, storageClass manual, hostPath /data/exercise-12, reclaim Retain). Create PVC `my-pvc` (500Mi, RWO, class manual) and a long-running Pod `storage-consumer` mounting it at /data. Use the same worker for both consumer Pods because hostPath is node-local. Verify Bound and Running, write a test file, recreate the consumer with the same PVC and establish that the data survives. Remove consumer, delete PVC and inspect the PV's Released status.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
