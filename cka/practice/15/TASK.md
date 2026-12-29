# Lab 15: Gateway API: Gateway and HTTPRoute

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 20 min

Run `cka-lab.sh prepare 15` before starting the timer. Work in `~/cka-practice/15/files`.
Namespace: exercise-15.

## Task

1. Create a namespace named `exercise-15`.
2. Verify that an accepted GatewayClass exists in the cluster.
3. Create a Gateway named `web-gateway` in `exercise-15`:
   - Reference the existing GatewayClass.
   - Listen on port 80, protocol HTTP.
4. Create Deployment `web` using image `nginx:1.28` with 2 replicas.
5. Expose the Deployment using a ClusterIP Service named `web-svc` on port 80.
6. Create HTTPRoute `web-route`:
   - Parent: `web-gateway`.
   - Match path prefix `/`.
   - Backend: `web-svc`, port 80.
7. Verify that the Gateway is Programmed=True and the HTTPRoute is accepted and attached to the Gateway.
8. Verify HTTP access through the Gateway where reachable.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
