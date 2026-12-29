# Lab 14: Kustomize: Base and Overlay

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

Run `cka-lab.sh prepare 14` before starting the timer. Work in `~/cka-practice/14/files`.
Namespace(s): exercise-14.

## Task

Create `kustomize-lab/base` with deployment.yaml, service.yaml, and kustomization.yaml, and `kustomize-lab/overlays/staging/kustomization.yaml`. Base: Deployment `app`, nginx:1.27, one replica, ClusterIP Service `app-svc` port 80. The staging overlay sets namespace exercise-14, replica count 3 and common label env=staging. Create the namespace, apply using kubectl apply -k, and verify three Ready Pods with env=staging and correct Service endpoints.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
