# Lab 34: API discovery and custom resources

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 34` on the control plane. Work in the namespace(s) cka-34.

## Task

1. Discover the installed custom resource using kubectl api-resources. Determine its scope, group/version and kind.
2. Use kubectl explain to find the schema of spec, including required fields and permitted values.
3. Create an instance named sample in cka-34 with three replicas and flavor small. Verify retrieval using its short name.
4. Attempt an invalid instance with zero replicas and record the schema validation error. Do not install an operator.

## Evidence to submit

- API discovery and explain outputs, valid custom resource, invalid submission rejection.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
