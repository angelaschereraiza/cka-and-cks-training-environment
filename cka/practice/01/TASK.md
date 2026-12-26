# Lab 01: Pods and labels

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

**Environment:** cluster. Run `cka-lab.sh prepare 01` on the control plane. Work in the namespace(s) cka-01.

## Task

1. Create a Pod named web-check running nginx:1.27-alpine, with container name nginx and labels app=web-check and track=stable.
2. Declare TCP container port 80. Create a second Pod named requester using busybox:1.36 that remains running.
3. From requester, retrieve the web page using the IP of web-check. Save the manifest for web-check in your lab workspace.

## Evidence to submit

- Both Pods Ready, correct image, labels and port.
- Successful HTTP response and saved YAML.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
