# CKA Exam Training Lab

These additional exam-style exercises focus on Cluster Architecture, Installation and Configuration; Troubleshooting; and Services and Networking. Solve them on the prepared cluster with `kubectl`, `kubeadm`, `etcdctl`, and the local Kubernetes configuration files.

The `cka-architecture`, `cka-troubleshooting`, and `cka-networking` Namespaces are dedicated to these exercises. Troubleshooting and networking resources start intentionally misconfigured. Do not edit the live control-plane or etcd configuration except where a task explicitly requires it.

## Exercise 1 | Cluster Architecture, Installation and Configuration

Solve the tasks on `k8s-control-1`.

1. Create a consistent etcd snapshot at `/opt/course/cka/etcd-snapshot.db`. Use the local etcd endpoint and the certificates under `/etc/kubernetes/pki/etcd/`.
2. Verify the snapshot status and record the revision and key count in `/opt/course/cka/etcd-snapshot.txt`.
3. In Namespace `cka-architecture`, reduce Role `report-reader` so ServiceAccount `report-reader` can only `get` and `list` Pods. It must not be able to watch Pods or read Secrets.
4. Verify the effective permissions with `kubectl auth can-i` using the ServiceAccount identity. Do not grant permissions outside this Namespace.
5. Inspect the current Kubernetes version and run `kubeadm upgrade plan`. Record the current version and a compatible target version in `/opt/course/cka/upgrade-plan.txt`; do not apply an upgrade during this exercise.

## Exercise 2 | Troubleshooting

Solve this task on `k8s-control-1`.

Deployment `checkout` in Namespace `cka-troubleshooting` should run two Ready replicas.

1. Diagnose why the Pods are not becoming Ready. Use Deployment status, Pod events, container state, logs, and probe configuration to identify all causes.
2. Fix the Deployment without changing its name, Namespace, or replica count.
3. Verify that both replicas are Ready and remain Ready through a rollout status check.

## Exercise 3 | Services and Networking

Solve this task on `k8s-control-1`.

Deployment `web` in Namespace `cka-networking` serves HTTP on TCP port 80. Service `web` must provide stable in-cluster access to both replicas.

1. Diagnose why the Service currently has no usable backends.
2. Fix the Service so its selector and port mapping target the web Pods on TCP port 80. Keep the Service name and client workload unchanged.
3. Verify that the Service has endpoints and that the `client` Pod can resolve `web.cka-networking.svc.cluster.local` and fetch its HTTP page.

Example verification commands:

```bash
kubectl -n cka-networking get endpoints web
kubectl -n cka-networking exec deploy/client -- nslookup web.cka-networking.svc.cluster.local
kubectl -n cka-networking exec deploy/client -- wget -qO- http://web/
```

## Resetting the isolated exercises

The provisioning service applies these starting fixtures. To restore their original state after completing the tasks, reapply:

```bash
kubectl apply -f /opt/cka/manifests/
```

This resets the CKA exercise resources without restarting the CKS provisioning service.
