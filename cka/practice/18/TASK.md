# Lab 18: CRI-dockerd Installation & Configuration

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

Run `cka-lab.sh prepare 18` before starting the timer. Work in `~/cka-practice/18/files`.
Node/cluster access as specified below.

## Task

Supplemental runtime exercise. SSH to k8s-worker-1. Load overlay and br_netfilter and configure kernel networking parameters. Install Docker Engine, download and install the cri-dockerd binary for your architecture from Mirantis releases. Create cri-docker.service and cri-docker.socket; enable/start them and verify /run/cri-dockerd.sock. Do not switch kubelet in this exercise. Leave the primary runtime untouched. After recording evidence, disable/remove only the cri-dockerd components you installed, so exercise 26 starts without the adapter; keep Docker installed.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
