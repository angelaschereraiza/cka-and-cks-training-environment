# Lab 02: Multiple containers and shared volume

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 02` on the control plane. Work in the namespace(s) cka-02.

## Task

1. Create a Pod named report-pipe with two busybox:1.36 containers named producer and consumer.
2. Mount a shared emptyDir at /reports in both containers. The producer writes the text training-ok to /reports/status every five seconds; the consumer reads it repeatedly and writes it to its own logs.
3. Both containers must remain running. Set each container's memory request to 16Mi.

## Evidence to submit

- Pod has two Ready containers and shared volume.
- Logs from consumer include training-ok; requests are correct.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
