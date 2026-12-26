# Lab 15: Gateway API routing

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 20 min

**Environment:** addon. Run `cka-lab.sh prepare 15` on the control plane. Work in the namespace(s) cka-15.

A controller is required; Cilium does not automatically enable Gateway API. See /opt/cka/practice/ADDONS.md. Shared controller installation is deliberate, not part of automatic fixture preparation.

## Task

1. Ensure Gateway API CRDs and a compatible Gateway controller are installed according to ADDONS.md; identify its accepted GatewayClass.
2. Create Gateway shop-gateway in cka-15 with an HTTP listener. Route requests with host shop.cka.test and path prefix / to the existing web Service.
3. Confirm Gateway and HTTPRoute status conditions and verify HTTP access through the controller (port-forward or its reachable address).

## Evidence to submit

- GatewayClass, Gateway/HTTPRoute conditions, routing resources and HTTP proof.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
