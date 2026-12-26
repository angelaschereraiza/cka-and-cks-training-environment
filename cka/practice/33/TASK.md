# Lab 33: Named ports and NodePort Services

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 15 min

**Environment:** cluster. Run `cka-lab.sh prepare 33` on the control plane. Work in the namespace(s) cka-33.

## Task

1. Fix Service portal so that it uses the Deployment's named HTTP container port instead of a numeric target port that does not match.
2. Change the Service to NodePort with node port 30083, retaining Service port 80. If 30083 is occupied, choose an unused permitted NodePort and record it.
3. Verify EndpointSlice port mapping and test the Service through an internal node IP and the assigned NodePort from a cluster Pod or the control plane.

## Evidence to submit

- Deployment named port, Service YAML, EndpointSlices, HTTP result via NodePort.

Submit the commands or manifests you used and the requested evidence. Do not include private keys, tokens or secret values.
