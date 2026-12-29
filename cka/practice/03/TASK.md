# Lab 03: ConfigMap and Secret

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

Run `cka-lab.sh prepare 03` before starting the timer. Work in `~/cka-practice/03/files`.
Namespace(s): exercise-03.

## Task

Create namespace `exercise-03`, ConfigMap `app-config` with APP_MODE=production and LOG_LEVEL=debug, and Secret `db-creds` with DB_USER=admin and DB_PASS=s3cretP@ss (synthetic training credentials).

Create Pod `app` (busybox:1.36, sleep 3600). Inject all four keys as environment variables and mount the whole ConfigMap at `/etc/config/`. Verify the variables are present and the ConfigMap files exist without sharing Secret values.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
