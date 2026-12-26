# Lab 19: Ingress routing

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 15 min

**Environment:** addon. Run `cka-lab.sh prepare 19` on the control plane. Work in the namespace(s) cka-19.

Requires an Ingress controller. See ADDONS.md; reuse the Traefik controller from lab 15 if installed.

## Task

1. Using the existing web Service, create an Ingress for host portal.cka.test, path /, using a working IngressClass.
2. Ensure the backend port is correct. Verify the controller processed the configuration and return an HTTP response for the host through the controller.

## Evidence to submit

- Ingress/IngressClass and access proof using the correct Host header.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
