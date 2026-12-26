# Lab 18: CRI adapter setup (supplemental)

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

**Environment:** manual. Run `cka-lab.sh prepare 18` to stage any local files; follow the environment requirements below.

Use a separate fresh Ubuntu VM. Docker package installations may replace containerd packages. See ADDONS.md for upstream documentation. This is supplemental implementation practice.

## Task

1. On a disposable Ubuntu host, inspect overlay/br_netfilter support and Kubernetes-related forwarding settings; configure required modules and persistent sysctls.
2. Install Docker Engine and a compatible cri-dockerd release from the official sources. Install the systemd units and enable the socket/service.
3. Verify Docker and the CRI socket work using crictl with an explicit endpoint. Do not join the existing Kubernetes cluster or switch its runtime.

## Evidence to submit

- Kernel/sysctl status, package/binary versions, systemd status, explicit CRI endpoint and crictl info.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
