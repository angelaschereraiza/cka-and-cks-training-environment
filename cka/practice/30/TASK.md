# Lab 30: TLS Configuration Update (Cipher Support)

**Difficulty:** Hard | **Domain:** Supplemental | **Time target:** 20 min

Run `cka-lab.sh prepare 30` before starting the timer. Work in `~/cka-practice/30/files`.
Namespace(s): exercise-30.

## Task

Supplemental application exercise. In exercise-30, an HTTPS application `secure-web` currently accepts only TLS 1.3. Modify its mounted configuration in ConfigMap nginx-tls to also support TLS 1.2, retaining TLS 1.3. Apply changes by restarting the Deployment, and verify successful TLS 1.2 and TLS 1.3 sessions against the existing Service. Do not alter Kubernetes control plane TLS.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
