# Lab 03: Configuration and credentials

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

**Environment:** cluster. Run `cka-lab.sh prepare 03` on the control plane. Work in the namespace(s) cka-03.

## Task

1. Create Secret api-credentials with key api-token and a made-up value. Do not disclose the value.
2. Create Pod configured using busybox:1.36, running a long-lived command. Inject the existing ConfigMap service-settings as environment variables.
3. Expose the Secret key to the Pod as a file /var/run/credentials/api-token, mounted read-only.
4. Confirm the APP_MODE variable has value staging and that the secret file exists without displaying its content.

## Evidence to submit

- Pod Ready; ConfigMap reference and Secret volume correctly configured.
- Environment check and file existence check.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
