# Lab 29: Troubleshoot Broken Cluster (Incorrect etcd Endpoint)

**Difficulty:** Hard | **Domain:** Troubleshooting | **Time target:** 20 min

Run `cka-lab.sh prepare 29` before starting the timer. Work in `~/cka-practice/29/files`.
Node/cluster access as specified below. Use the disposable CKA training profile only.

## Task

The disposable kubeadm control plane is unavailable due to an injected API server configuration fault. Investigate the kube-apiserver container logs without depending on the failed API. Compare the etcd endpoint in /etc/kubernetes/manifests/kube-apiserver.yaml with the working etcd static manifest. Repair the live API server manifest, explain the root cause and wait for the server to restart. Verify node listing, system Pods and API readiness. A last-resort recovery command is included in the lab runner, not part of the solution.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
