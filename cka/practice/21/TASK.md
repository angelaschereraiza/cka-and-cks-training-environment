# Lab 21: Jobs and CronJobs

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 21` before starting the timer. Work in `~/cka-practice/21/files`.
Namespace(s): exercise-21.

## Task

In exercise-21 create Job `cleanup-job`, image busybox:1.37, command echo "Cleanup complete", completions 3, parallelism 1. Prove 3/3 completion and inspect logs. Create CronJob `hourly-backup`, same image, runs backup-script.sh hourly and preserves 3 successful Job histories. A backup script is provided in your workspace; make it available to the Job's container. Inspect the schedule, launch a Job manually from the CronJob, and prove it completes and logs its output.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
