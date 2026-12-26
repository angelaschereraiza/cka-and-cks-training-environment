# Lab 10: Kubelet-managed static Pod

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

**Environment:** cluster. Run `cka-lab.sh prepare 10` on the control plane. Work in the namespace(s) cka-10.

No prepared application fixture. Create only your own file under the configured static manifest directory; keep backups outside that directory.

## Task

1. On k8s-control-1 create a static Pod named cka-10-static using busybox:1.36, with a command that stays alive. Put the manifest in the kubelet static Pod path.
2. Observe the mirror Pod in the API. Delete only the mirror Pod and show that it is recreated.
3. Remove your static manifest and prove that the Pod disappears. Do not modify any existing static Pod manifests.

## Evidence to submit

- Local manifest path, mirror Pod node/owner information, recreation and cleanup evidence.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
