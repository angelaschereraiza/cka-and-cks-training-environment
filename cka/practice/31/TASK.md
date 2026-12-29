# Lab 31: Argo CD Setup (GitOps Deployment)

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 25 min

Run `cka-lab.sh prepare 31` before starting the timer. Work in `~/cka-practice/31/files`.
Namespace(s): argocd, exercise-31.

## Task

Supplemental GitOps exercise. Create namespace argocd and install Argo CD using the staged official installation manifest (includes the required CRDs; no separate duplicate CRD installation). Verify argocd-server is Running. Write and save application.yaml defining Application my-app in argocd, project default, repository https://github.com/argoproj/argo-cd-example-apps.git, path guestbook, target revision HEAD, in-cluster destination. Enable automated sync, pruning and self-healing, with CreateNamespace=true. Use namespace exercise-31 for guestbook to keep it isolated (upstream example uses default). Apply the Application and verify Synced/Healthy and the deployed resources. Port-forwarding the UI is optional.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
