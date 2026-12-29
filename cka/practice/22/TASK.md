# Lab 22: PriorityClass

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 22` before starting the timer. Work in `~/cka-practice/22/files`.
Namespace(s): exercise-22.

## Task

In exercise-22, create PriorityClass `high-priority` value 1000 and PreemptLowerPriority, and `low-priority` value 10 and Never. Create Pod critical-app (nginx:1.28) using high-priority and background-job (busybox:1.37, sleep 3600) using low-priority. Verify priority values and class names. Optional: investigate scheduling/preemption under resource pressure; draining itself is eviction, not preemption. Clean up both classes before exercise 24.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
