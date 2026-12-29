# Lab 02: Multi-Container Pod (Sidecar Logging)

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 02` before starting the timer. Work in `~/cka-practice/02/files`.
Namespace(s): exercise-02.

## Task

In your new namespace `exercise-02`, create Pod `logger`. Its main container `app` uses `busybox:1.36` and appends one line to `/var/log/app/app.log` every 3 seconds. Its native sidecar `log-agent` is an init container with restartPolicy Always, image `busybox:1.36`, and command `tail -F /var/log/app/app.log`. Both mount the same emptyDir `log-volume` at `/var/log/app`. Confirm both run and show streamed sidecar logs.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
