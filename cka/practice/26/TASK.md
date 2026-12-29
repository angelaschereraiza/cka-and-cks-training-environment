# Lab 26: CRI-dockerd Installation and Configuration

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 30 min

Run `cka-lab.sh prepare 26` before starting the timer. Work in `~/cka-practice/26/files`.
Node/cluster access as specified below. Use the disposable CKA training profile only.

## Task

Supplemental runtime exercise. On the designated drained worker k8s-worker-1 (Docker Engine prerequisite installed), install cri-dockerd using a suitable Ubuntu .deb release from Mirantis. Configure IP forwarding and modules overlay/br_netfilter. Enable/start the cri-docker service/socket and check /run/cri-dockerd.sock. Change the actual kubelet runtime endpoint to cri-dockerd, restart kubelet, and verify the node becomes Ready using the new runtime. Restore scheduling when safe. After recording evidence, cordon and drain the worker again before running the provided recovery command to restore containerd; then uncordon once Ready. Do not change other nodes.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
