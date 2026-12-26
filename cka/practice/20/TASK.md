# Lab 20: Pod Security admission

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 20` on the control plane. Work in the namespace(s) cka-20.

## Task

1. Configure cka-20 to enforce the restricted Pod Security Standard and produce warning/audit information.
2. Attempt to create the staged Pod FILES/insecure.yaml and capture the rejection.
3. Modify a copy into a compliant non-root Pod while preserving its functional long-running command. Create it successfully.

## Evidence to submit

- Namespace labels, rejection evidence, compliant Pod YAML and Ready status.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
