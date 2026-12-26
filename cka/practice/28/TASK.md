# Lab 28: Cross-namespace ingress and egress controls

**Difficulty:** Hard | **Domain:** Services & Networking | **Time target:** 25 min

**Environment:** cluster. Run `cka-lab.sh prepare 28` on the control plane. Work in the namespace(s) cka-28-front, cka-28-back, cka-28-db.

Fixtures use HTTP listeners on all three ports (including 6379) so successful connections and timeouts can be verified with busybox wget. Cilium must enforce NetworkPolicy.

## Task

1. Inspect the three lab-labelled workload namespaces and Services. Establish a baseline that all listeners are reachable before changing policies.
2. Apply a default deny for both ingress and egress in all three namespaces. Permit only front tier Pods to contact backend tier Pods on TCP 8080 and only backend tier Pods to contact database tier Pods on TCP 6379.
3. Permit DNS lookups from all three namespaces, for UDP and TCP 53 to cluster DNS. Do not allow broad access to other workload namespaces.
4. Prove frontend can reach backend, backend can reach database, and frontend cannot reach database, backend cannot reach frontend, and database cannot initiate connections to the others. Check DNS from each workload. Use bounded connection timeouts.

## Evidence to submit

- Policy YAML and labels, positive/negative connectivity matrix, DNS results, explanation of ingress and egress interplay.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
