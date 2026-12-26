# Lab 21: Jobs and CronJobs

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 21` on the control plane. Work in the namespace(s) cka-21.

## Task

1. Create Job report-once using busybox:1.36. It prints report-complete and exits successfully; configure two completions, parallelism one and backoffLimit 2.
2. Create CronJob nightly-report scheduled every five minutes, forbidding concurrent runs and keeping one successful and one failed history record.
3. Manually create a Job from the CronJob and verify the result and logs.

## Evidence to submit

- Job status and logs, CronJob configuration and completed manual Job.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
