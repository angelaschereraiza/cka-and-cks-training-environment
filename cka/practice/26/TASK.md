# Lab 26: CRI-dockerd installation and diagnostics (supplemental)

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 30 min

**Environment:** manual. Run `cka-lab.sh prepare 26` to stage any local files; follow the environment requirements below.

Separate disposable VM required; never install a conflicting Docker/containerd package on the active CKA/CKS cluster. No automatic installation or runtime change.

## Task

1. On a new disposable Ubuntu 24.04 host, install Docker and a matching packaged cri-dockerd release for the architecture. Configure the service and socket to start at boot.
2. Persist net.bridge.bridge-nf-call-iptables=1, net.bridge.bridge-nf-call-ip6tables=1 and net.ipv4.ip_forward=1; verify active values and loaded modules.
3. Configure crictl to use the adapter; inspect runtime status, pull a small image and demonstrate that crictl can query it.
4. Diagnose the staged FILES/crictl.yaml with its incorrect endpoint, correct it and verify the fixed configuration against the running socket. Explain how kubeadm would select this runtime socket, without joining the Cilium cluster.

## Evidence to submit

- Installed package and socket/service status, persisted sysctls, corrected crictl config and real runtime/image query.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
