# Lab 20: Pod Security Standards

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 20` before starting the timer. Work in `~/cka-practice/20/files`.
Namespace(s): exercise-20, exercise-20-baseline, exercise-20-audit.

## Task

Create exercise-20 and enforce restricted Pod Security. Attempt a privileged Pod and prove rejection. Create exercise-20-baseline and enforce baseline. Run a nonprivileged Pod explicitly using runAsNonRoot with a suitable nonroot UID/image; prove it is Running, then demonstrate a privileged Pod is rejected. Create exercise-20-audit with restricted audit mode (not restricted enforce). Run a privileged Pod and prove admission succeeded; inspect its violation annotation on the API audit event. Record findings without exposing audit log secrets.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
