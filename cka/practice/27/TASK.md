# Lab 27: CNI Installation (Calico/Tigera Operator)

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 30 min

Run `cka-lab.sh prepare 27` before starting the timer. Work in `~/cka-practice/27/files`.
Use the separate context and kubeconfig shown by prepare; never apply the CNI to the main cluster.

## Task

Use the isolated multi-node kubeadm-based kind cluster prepared for exercise 27, not the main Cilium cluster. Confirm its cluster CIDR from kube-controller-manager. Install Tigera Operator from the staged official manifest and wait for it. Define and apply a Calico Installation resource with the cluster's matching CIDR and VXLAN or BGP mode. Wait for Calico system workloads and nodes to become Ready. Verify node and cross-node Pod connectivity, and demonstrate an enforcing NetworkPolicy. Keep the main Cilium installation intact.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
