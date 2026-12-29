# Lab 34: CRD Discovery and kubectl explain

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

Run `cka-lab.sh prepare 34` before starting the timer. Work in `~/cka-practice/34/files`.
Namespace(s): exercise-34.

## Task

Discover the installed CRD databases.platform.example and determine API group, scope, served version, resource name and short name. Confirm its discovery via kubectl api-resources. Inspect Database, Database.spec and Database.spec.engine through kubectl explain. Create Database main-db in exercise-34, engine postgres, replicas 2, storage 10Gi. Read it through the custom API and delete it.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
