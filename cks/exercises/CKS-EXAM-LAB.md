# CKS Exam Training Lab

This lab covers typical CKS exam domains: supply chain security, cluster hardening, workload security, NetworkPolicies, RBAC, runtime security and maintenance.

Solve each question on the prepared Kubernetes cluster. Use the local documentation and tools provided by the environment, including `kubectl`, `trivy`, `bom`, `kube-bench`, `falco`, `apparmor_parser`, `openssl`, `crictl`, and the cluster configuration files.

The exercise resources are prepared under `/opt/cks/exercises` during boot. You can check the baseline state with:

```bash
sudo /usr/local/sbin/cks-verify.sh
```

## Question 1 | SBOM and Supply Chain

Your team received Software Bill of Materials requests and has selected you to generate the required documents and scan a supplied SBOM.

Solve this question on: `k8s-control-1`

1. Using `bom`, generate an SPDX-JSON SBOM for `registry.k8s.io/kube-apiserver:v1.31.0`.
2. Store the result at `/opt/course/1/sbom1.json`.
3. Using `trivy`, generate a CycloneDX SBOM for `registry.k8s.io/kube-controller-manager:v1.31.0`.
4. Store the result at `/opt/course/1/sbom2.json`.
5. Scan `/opt/course/1/sbom_check.json` using `trivy` and save the JSON report at `/opt/course/1/sbom_check_result.json`.

The output files must be valid JSON and use the requested SBOM formats.

## Question 2 | Manual Static Security Analysis

The Release Engineering team has shared several Dockerfiles and Kubernetes YAML manifests for review.

Solve this question on: `k8s-control-1`

The files are located under `/opt/course/2/files`.

As a container security expert, identify possible security issues related to credential exposure. Running containers as root is not relevant to this question.

Write the filenames containing security issues into `/opt/course/2/security-issues`, one filename per line. Sort the output by filename.

Check the Dockerfile for credentials copied into an image layer and the YAML manifests for plaintext credentials or credentials printed to container logs.

## Question 3 | Image Vulnerability Scanning

The Vulnerability Scanner `trivy` is installed on the cluster nodes.

Solve this question on: `k8s-control-1`

Scan the images listed in `/opt/course/3/images.txt`.

Write every image name that does not contain `CVE-2020-10878` or `CVE-2020-1967` into `/opt/course/3/good-images`, one fully qualified image name per line.

Use the CVE ID in the scanner output as the source of truth.

## Question 4 | Pod Security Standard and Admission

Pod Security Admission must be configured for the Namespace `cks-pod-security`.

Solve this question on: `k8s-control-1`

Configure the Namespace to enforce the `restricted` Pod Security Standard.

Set the warn and audit modes to `restricted` with version `latest`.

Update or remove `insecure-web` and all other workloads that violate the restricted profile.

No Pod may use privileged containers, root execution, privileged capability additions, host namespaces, or `allowPrivilegeEscalation: true`.

Verify the result with:

```bash
kubectl label namespace cks-pod-security --list
kubectl apply --dry-run=server -f pod.yaml
```

## Question 5 | Network Policy

In Namespace `production`, the Deployments `database`, `backend`, and `unauthorized-client` already exist.

Solve this question on: `k8s-control-1`

Create an ingress isolation policy for `database` that allows traffic only from the `backend` Deployment on TCP port 5432.

Do not permit ingress traffic from `unauthorized-client` or any other source.

Create the required Egress policies so that workloads in `production` cannot connect to arbitrary destinations outside the allowed database path.

Verify connectivity using a Pod shell or `wget`.

## Question 6 | Cross-Namespace Network Policy

In Namespace `team-ivy-private`, Deployment `api-private` and NetworkPolicy `api-private-access` already exist. Do not make any changes in that Namespace.

Solve this question on: `k8s-control-1`

In Namespace `team-ivy-gateway`, implement the incoming policy requirements:

1. `gateway-v1` may access `api-private` only on TCP port 3000.
2. `gateway-v2` may access `api-private` only on TCP ports 4000 and 5000.
3. Add the required labels to the Pod templates of both Deployments.
4. Create Egress NetworkPolicies that allow outbound traffic only to the `team-ivy-private` Namespace.

Do not add incoming traffic control to `team-ivy-gateway`.

## Question 7 | CiliumNetworkPolicy

Cilium is installed in the cluster and is responsible for enforcing CiliumNetworkPolicies.

Solve this question on: `k8s-control-1`

1. In the appropriate Namespace, restrict outgoing traffic from the `frontend` Deployment to TCP port 80 of the `database` Service.
2. Prevent the `database` workloads from establishing outgoing connections to other Pods.
3. Add a policy denying access to the cloud metadata endpoint `169.254.169.254/32`.
4. Use Pod and Namespace selectors rather than broad IP ranges where possible.

Apply and inspect the CiliumNetworkPolicies in the cluster.

## Question 8 | AppArmor Profile

Solve this question on: `k8s-control-1`

In Namespace `cks-apparmor`, Pod `apparmor-target` must use the existing AppArmor profile.

1. Load `/opt/cks/policies/05-apparmor-profile` on every applicable node.
2. Name the loaded profile `cks-deny-write`.
3. Add the required AppArmor annotation to `apparmor-target`:

```text
container.apparmor.security.beta.kubernetes.io/target: localhost/cks-deny-write
```

4. Recreate the Pod and verify that writing to `/tmp/cks-denied` is denied.

## Question 9 | Seccomp Profile

Solve this question on: `k8s-control-1`

In Namespace `cks-seccomp`, Pod `seccomp-target` must use the local Seccomp profile.

The profile is available at `/var/lib/kubelet/seccomp/profiles/cks-deny-chmod.json`.

Configure `securityContext.seccompProfile.type` as `Localhost` and set `localhostProfile` to `profiles/cks-deny-chmod.json`.

Remove unnecessary host access and privileged settings from the Pod.

Verify that the Pod SecurityContext references the expected profile.

## Question 10 | Container Runtime Sandbox with gVisor

Solve this question on: `k8s-control-1`

Create a Sandbox workload that runs with the existing `gvisor` RuntimeClass.

1. Create a Pod using `alpine:3.21`.
2. Set `runtimeClassName: gvisor`.
3. Run the Pod in a dedicated CKS workload Namespace.
4. Do not enable hostPID, hostIPC, hostNetwork, or privileged mode.
5. Keep the container alive for runtime verification.

Verify that RuntimeClass `gvisor` exists and that the Pod specification references it.

## Question 11 | Runtime Security with Falco

Solve this question on: `k8s-control-1`

Create local Falco rules for the workloads in Namespace `cks-falco-lab`.

1. Detect shell execution inside `suspicious-app`.
2. Detect writes to `/etc` by container processes.
3. Detect execution of privileged containers.
4. Store the rules in `/etc/falco/falco_rules.local.yaml`.
5. Validate the rules with `falco --validate /etc/falco/falco_rules.local.yaml`.
6. Restart Falco and verify that it is active.

Use the existing Falco service and inspect `/var/log` or Falco output for alerts.

## Question 12 | Audit Log Policy

The API server must record security-relevant Kubernetes API activity.

Solve this question on: `k8s-control-1`

1. Use `/opt/cks/policies/08-audit-policy.yaml` as the starting policy.
2. Install it at `/etc/kubernetes/audit-policy.yaml`.
3. Update the kube-apiserver static Pod to reference:
   - `--audit-policy-file=/etc/kubernetes/audit-policy.yaml`
   - `--audit-log-path=/var/log/kubernetes/audit/audit.log`
4. Mount the policy and log directories into the API server Pod.
5. Generate an API event by accessing or updating a Secret or ConfigMap.
6. Verify that the event is written to the audit log.

Wait for the API server to become healthy after restarting the static Pod.

## Question 13 | ServiceAccounts and RBAC

Solve this question on: `k8s-control-1`

Review and reduce the permissions of these identities:

- `cks-rbac/report-reader`
- `cks-service-account/log-reader`
- `cks-incident/application`

Remove unnecessary `Secret`, `watch`, `create`, `delete`, and cluster-wide permissions.

Grant only the API resources and verbs required by each workload.

Remove automatically mounted API tokens from workloads that do not need Kubernetes API access.

Do not create any broad ClusterRole or ClusterRoleBinding for these identities.

## Question 14 | Secrets and ETCD Encryption

The cluster currently contains sample Secret and ConfigMap data.

Solve this question on: `k8s-control-1`

1. Inspect Secrets across all Namespaces and identify placeholder or plaintext values.
2. Move suitable configuration values from ConfigMaps into Secrets.
3. Create an EncryptionConfiguration using `aescbc` or `secretbox`.
4. Configure the kube-apiserver to use the EncryptionConfiguration.
5. Force re-encryption of existing Secrets:

```bash
kubectl get secrets --all-namespaces -o yaml | kubectl replace -f -
```

Verify the API server health and confirm that no Secret remains unencrypted in ETCD.

## Question 15 | Certificates and CertificateSigningRequests

Solve this question on: `k8s-control-1`

A request named `cks-user-csr` is prepared in the cluster.

1. Inspect `spec.request`, `signerName`, `expirationSeconds`, and `usages`.
2. Review the requested identity.
3. Reject the request if it is invalid or approve it only if it matches `CN=cks-user/O=cks-training`.
4. Extract and export the signed certificate.
5. Secure the generated private key under `/opt/cks/exercises/certificates/cks-user.key`.

Verify that the CSR remains in the cluster and that the certificate subject matches the requested identity.

## Question 16 | CIS Benchmark and Kubelet Configuration

Solve this question on: all cluster nodes

1. Run `kube-bench` against the control plane and worker nodes.
2. Inspect `/var/lib/kubelet/config.yaml`.
3. Require Kubelet client authentication and authorization.
4. Enable TLS for Kubelet communication.
5. Disable or remove the insecure read-only port.
6. Document remaining or intentionally unresolved findings in `/opt/course/16/findings.txt`.

Reduce or justify every reported `CRITICAL` or `HIGH` result.

## Question 17 | Update Kubernetes

This cluster is running Kubernetes components that must be upgraded in a controlled sequence.

Solve this question on: `k8s-control-1` and all workers

1. Check the current `kubeadm`, `kubelet`, and `kubectl` versions.
2. Run the kubeadm upgrade plan.
3. Upgrade the control-plane node first.
4. For each worker:
   - cordon the node
   - drain the node
   - upgrade `kubeadm`, `kubelet`, and `kubectl`
   - apply the node upgrade
   - uncordon the node
5. Verify all Nodes are `Ready`.
6. Verify Cilium and the cluster workloads are healthy.

Do not upgrade more than one control-plane component at a time.
