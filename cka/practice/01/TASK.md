# Lab 01: Pod Basics

**Difficulty:** Easy | **Domain:** Workloads & Scheduling | **Time target:** 10 min

Run `cka-lab.sh prepare 01` before starting the timer. Work in `~/cka-practice/01/files`.
Namespace(s): exercise-01.

## Task

Create namespace `exercise-01`.

Create Pod `web` using `nginx:1.27`, initially labelled `app=web` and `tier=frontend`. Request 64Mi memory and 100m CPU; limit memory to 128Mi and CPU to 250m.

Confirm the Pod is Running and inspect labels and Pod IP. On the existing Pod, add `version=v1` and remove `tier`.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
