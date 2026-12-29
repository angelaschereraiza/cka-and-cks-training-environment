# CKA and CKS training environment

Terraform provisions three Ubuntu 24.04 nodes (one control plane, two workers) with containerd, kubeadm, Cilium, AppArmor, Seccomp, Falco (modern eBPF), auditd and CKS training resources.

## Architecture

- `main.tf`: Hetzner servers, private network, firewall and bootstrap invocation.
- `cloud-init.yaml`: minimal SSH user and basic node configuration only.
- `bootstrap-cluster.sh`: transfers the local repository sources over SSH, installs node tools, initializes Kubernetes, joins workers, installs Cilium and starts the training provisioning service.
- `scripts/`: node installation and lab provisioning scripts.
- `cka/`: Legacy CKA exercise book plus 34 guided English practice labs across all exam domains.
- `cks/`: editable CKS manifests, fixtures and policies. These are copied to `/opt/cks` on all nodes and reapplied first boot.
- `systemd/`: training provisioning service, started explicitly after all nodes are Ready. It is not enabled at boot to avoid resetting exercises on reboot.

The local checkout is the source of truth. No GitHub credentials, public repository or Argo CD installation are required on the nodes. Terraform uses SSH to upload the files, avoiding the Hetzner 32 KiB user-data limit. Manifests are stored as plain files rather than embedded gzip/base64 strings.

## Setup

1. Register your public SSH key with your cloud account.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and replace placeholders with your actual SSH key name, local key paths and trusted SSH source CIDR.
3. Export `HCLOUD_TOKEN` in your shell (do not commit it).
4. Run `terraform init`, `terraform validate`, `terraform plan`, then `terraform apply` from the checkout. The local machine requires Bash, SSH and tar.
5. SSH to the control-plane IP as `student`; use `kubectl` or alias `k`.

## CKS exam exercises

With `training_profile = "both"`, all 17 CKS scenarios are prepared automatically during first boot and copied to `/opt/cks/exercises/CKS-EXAM-LAB.md`.

The cluster is also prepared with intentionally incomplete or insecure resources for:

- NetworkPolicy and Cilium policy exercises
- Pod Security, AppArmor and Seccomp
- Falco and audit logging
- RBAC and service-account hardening
- Secret handling and ETCD encryption
- CertificateSigningRequests
- SBOM and image scanning
- Static-analysis and runtime investigation

Start the task book with:

```bash
cat /opt/cks/exercises/CKS-EXAM-LAB.md
```

Run the baseline verifier at any time:

```bash
sudo /usr/local/sbin/cks-verify.sh
```

## CKA guided practice

The default `training_profile = "cka"` creates the original three-node kubeadm/Cilium environment without the unrelated CKS workloads. All 34 public upstream practice exercises (all 10 Hard) are aligned with the original names, values and tasks. Prerequisites are provisioned before each exercise, not during the timed task.

```bash
cka-lab.sh list
cka-lab.sh prepare 15
cka-lab.sh task 15
cd ~/cka-practice/15/files
# Solve, verify, collect evidence.
cka-lab.sh cleanup 15
```

See [catalog](cka/practice/README.md), [upstream mapping](cka/practice/SOURCE-MAPPING.md) and [automatic prerequisites](cka/practice/ADDONS.md). The CKA profile leaves CKS sources available. To use CKS workloads, set `training_profile = "both"`. Do not use disruptive exercises on a mixed or production environment.

The supplied source archive deliberately excludes real tfvars, state, .terraform and .git. Preserve those in your existing checkout. **Replace the entire old `cka/practice` directory** with the new one, rather than merging its obsolete files. Copy the other changed source files and run `terraform plan` before applying. For an exam-like clean starting point, use a fresh CKA-only cluster; applying to existing servers updates source but does not delete existing CKS or old CKA resources.

For a script-only update of running training VMs without Terraform changes, run from your workstation:

```bash
./update-cka-practice.sh ~/.ssh/training_key CONTROL_PUBLIC_IP WORKER1_PUBLIC_IP WORKER2_PUBLIC_IP
```

It updates only practice sources and scripts, retaining your local work and existing cluster objects. This does not turn a previously mixed cluster into a clean CKA-only cluster. Use a fresh CKA profile for disruptive labs.

## Original CKA exam exercises

Additional CKA practice is provided for the three exam areas that need the most practice: Cluster Architecture, Installation and Configuration; Troubleshooting; and Services and Networking. The task book and isolated training resources are installed under `/opt/cka` during first boot.

Start the task book with:

```bash
cat /opt/cka/exercises/CKA-EXAM-LAB.md
```

The troubleshooting and networking workloads are intentionally misconfigured. They are isolated in their own Namespaces; the architecture exercises use the existing control plane and should be performed carefully. The CKS baseline verifier also checks that the CKA exercise resources are present.

Node installation logs: `/var/log/cks-provision.log`. Lab provisioning: `sudo journalctl -u cks-lab.service -b`. Check Falco with `sudo systemctl status falco-modern-bpf`.

## Existing servers and changes

Keep your original `terraform.tfvars`, Terraform state and `.git` directory. Changes to cloud-init can cause server replacement; review the plan before applying. The migration is intended for fresh nodes (including a failed initial apply where only network/firewall were created).

Changes to source files trigger the bootstrap again. It uploads source files (overwriting corresponding staged files), skips completed node installation and does not restart an already active lab service. It replaces /opt/cka/practice entirely to avoid obsolete fixtures; it retains student workspaces and cluster objects. On the control plane, `sudo systemctl restart cks-lab.service` explicitly reapplies fixtures and generates new OpenSSL training certificates; this can overwrite exercise progress and may not cleanly reset every modified Kubernetes resource. For a fully clean training environment, destroy and recreate the cluster after reviewing the plan. Changes to installed node tools or policies may also require a fresh cluster.

## Notes

The lab is intentionally insecure in selected workloads for training. Keep SSH ingress restricted. The sample `terraform.tfvars.example` contains placeholders, not valid credentials. Do not commit Terraform state, private SSH keys or tokens.
