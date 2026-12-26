# Lab 05: Ingress traffic isolation

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 20 min

**Environment:** cluster. Run `cka-lab.sh prepare 05` on the control plane. Work in the namespace(s) cka-05.

## Task

1. Restrict ingress to the existing web Pod so only Pods labelled access=approved in cka-05 can reach TCP port 80.
2. Keep web reachable for approved-client, and block random-client. Do not restrict unrelated Pods or egress.
3. Test both paths using the existing Service.

## Evidence to submit

- Policy selectors and port; successful approved HTTP request and failed unauthorized request.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
