# Lab 33: Named Container Ports and NodePort

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 15 min

Run `cka-lab.sh prepare 33` before starting the timer. Work in `~/cka-practice/33/files`.
Namespace(s): exercise-33.

## Task

In exercise-33 inspect the catalog Deployment's container's missing port declaration. Patch its Pod template to declare named TCP port web, containerPort 80. Create catalog-svc, type NodePort, port 80, targetPort web and nodePort 30080. Verify rollout and both ready endpoints; test from the cluster and optionally a reachable node IP on 30080.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
