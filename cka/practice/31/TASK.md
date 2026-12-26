# Lab 31: GitOps application delivery with Argo CD (supplemental)

**Difficulty:** Hard | **Domain:** Cluster Architecture | **Time target:** 25 min

**Environment:** addon. Run `cka-lab.sh prepare 31` on the control plane. Work in the namespace(s) cka-31.

Requires internet, sufficient cluster resources and an explicit Argo CD installation. Use https://github.com/argoproj/argocd-example-apps.git path guestbook. See ADDONS.md. Do not add Git credentials; the example is public.

## Task

1. Install a Kubernetes-compatible Argo CD release in a dedicated argocd namespace after confirming that no other Argo CD instance exists in the training cluster.
2. Create Application cka-31-guestbook that tracks the guestbook directory of the public Argo CD example-apps Git repository and deploys into cka-31. Configure automated synchronization with self-healing and pruning.
3. Verify the Application reaches Synced and Healthy and inspect the managed workload and Service. Introduce a reversible drift by changing the managed Deployment replicas; observe reconciliation.
4. Delete the Application and remove only resources created for this exercise. Preserve unrelated namespaces and workloads.

## Evidence to submit

- Version and health, Application YAML, sync/health conditions, proof of drift reconciliation and cleanup.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
