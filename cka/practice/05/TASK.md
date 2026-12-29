# Lab 05: NetworkPolicy

**Difficulty:** Medium | **Domain:** Services & Networking | **Time target:** 20 min

Run `cka-lab.sh prepare 05` before starting the timer. Work in `~/cka-practice/05/files`.
Namespace(s): exercise-05.

## Task

In `exercise-05`, inspect prepared Pods `frontend` and `attacker` (busybox:1.36) and `backend` (nginx:1.27). Verify frontend can contact backend before policy. Create NetworkPolicy `backend-policy`, selecting role=backend, allowing inbound TCP/80 exclusively from role=frontend, and permitting DNS egress to CoreDNS on UDP and TCP 53. Demonstrate frontend access by Pod IP still works, attacker access fails, and DNS remains usable.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
