# Lab 32: Troubleshoot a Service with No Endpoints

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 15 min

Run `cka-lab.sh prepare 32` before starting the timer. Work in `~/cka-practice/32/files`.
Namespace(s): exercise-32.

## Task

In exercise-32 the payments Service has no usable backends. Inspect it, its EndpointSlices and the payments Deployment's labels. Repair the Service only, keeping the Deployment unchanged. Verify two Ready endpoint IPs and from netcheck resolve payments.exercise-32.svc.cluster.local and make an HTTP request.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
