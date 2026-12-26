# Lab 30: Repair TLS web-service configuration (supplemental)

**Difficulty:** Hard | **Domain:** Supplemental | **Time target:** 20 min

**Environment:** cluster. Run `cka-lab.sh prepare 30` on the control plane. Work in the namespace(s) cka-30.

Use port-forward to verify from the control plane; avoid exposing this service publicly.

## Task

1. Deployment secure-web should listen on HTTPS port 8443. Diagnose its configuration failure and inspect the staged nginx TLS configuration.
2. Generate a local training CA or self-signed certificate for secure.cka.test with a matching SAN. Store the certificate and key in a Kubernetes TLS Secret secure-web-tls.
3. Configure nginx to mount the TLS Secret read-only and use its certificate/key for HTTPS; ensure the Service targets the correct container port.
4. Confirm successful HTTPS using the expected hostname and certificate trust (not an insecure TLS bypass). Inspect certificate dates and the SAN.

## Evidence to submit

- Diagnosis, TLS Secret type (never keys), mount/configuration, Ready Deployment, HTTPS and certificate validation.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
