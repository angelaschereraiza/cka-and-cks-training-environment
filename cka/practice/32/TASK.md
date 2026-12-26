# Lab 32: Service endpoint troubleshooting

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 32` on the control plane. Work in the namespace(s) cka-32.

## Task

1. The web Service in cka-32 has no working endpoints. Inspect labels, Pod readiness, EndpointSlices and port configuration.
2. Fix the existing Service/Deployment so both Ready replicas are selected and receive HTTP traffic on port 80. Keep the workload and Service names.
3. Verify EndpointSlices, DNS and the HTTP response from client.

## Evidence to submit

- Initial fault analysis, two ready endpoints, successful DNS and request.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
