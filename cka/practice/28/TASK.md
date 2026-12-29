# Lab 28: Complex NetworkPolicy (Multi-Namespace, Traffic Control)

**Difficulty:** Hard | **Domain:** Services & Networking | **Time target:** 25 min

Run `cka-lab.sh prepare 28` before starting the timer. Work in `~/cka-practice/28/files`.
Namespace(s): frontend, backend, database.

## Task

Create namespaces frontend, backend and database. Create Pods frontend-web (nginx:1.27, tier=frontend), backend-api (busybox:1.36, tier=backend, an HTTP server listening on 8080) and database-redis (redis, tier=database, listening TCP/6379). Expose the apps with same-named ClusterIP Services at 80, 8080 and 6379. Use NetworkPolicies allow-frontend-to-backend and allow-backend-to-database to permit only frontend to backend TCP/8080 and backend to database TCP/6379. Deny other ingress and egress, with allow-dns-egress in each namespace for DNS to CoreDNS UDP/53 (TCP/53 for fallback). Prove permitted connectivity and denied frontend-to-database and backend-to-frontend traffic, and DNS resolution in all namespaces. Use protocol-appropriate clients; Redis is not HTTP.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
