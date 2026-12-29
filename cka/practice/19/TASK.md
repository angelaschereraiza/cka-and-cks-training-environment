# Lab 19: Classic Ingress

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 15 min

Run `cka-lab.sh prepare 19` before starting the timer. Work in `~/cka-practice/19/files`.
Namespace(s): exercise-19.

## Task

Create namespace exercise-19. Deploy `web-app` and `api-app`, each nginx:1.28, 2 replicas. Serve HTTP on ports 80 and 8080 respectively (make the second nginx process actually listen on 8080; a declared containerPort alone does not change it). Expose ClusterIP Services web-service:80 and api-service:8080, targeting their respective listening ports. Create Ingress `app-ingress` using the existing controller/class, paths / to web-service:80 and /api to api-service:8080, default backend web-service:80. Inspect address/rules and verify path routing.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
