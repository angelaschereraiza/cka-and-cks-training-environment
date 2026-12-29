# Lab 13: Helm Install, Upgrade, and Rollback

**Difficulty:** Medium | **Domain:** Cluster Architecture | **Time target:** 15 min

Run `cka-lab.sh prepare 13` before starting the timer. Work in `~/cka-practice/13/files`.
Namespace(s): exercise-13.

## Task

Add the Bitnami Helm repository (`https://charts.bitnami.com/bitnami`) and refresh the cache. Install the nginx chart with release `web` in newly created `exercise-13`, overriding replicaCount to 2. Verify both Pods Ready. Upgrade the release to replicaCount=3 and record the change. Inspect both revisions, roll back explicitly to revision 1 and confirm two Ready replicas. If public Bitnami distribution is unavailable, use the provided local fallback chart at fallback/nginx only; document the substitution.

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
