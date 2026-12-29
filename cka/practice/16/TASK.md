# Lab 16: Horizontal Pod Autoscaler

**Difficulty:** Medium | **Domain:** Workloads & Scheduling | **Time target:** 15 min

Run `cka-lab.sh prepare 16` before starting the timer. Work in `~/cka-practice/16/files`.
Namespace(s): exercise-16.

## Task

Create namespace `exercise-16`. Confirm Metrics Server works. Create Deployment `load-app`, 1 replica, image registry.k8s.io/hpa-example (or nginx:1.27), CPU request 50m and limit 100m. Expose via ClusterIP `load-svc` port 80. Configure HPA for load-app, minimum 1, maximum 5, CPU average utilization 50%. Inspect the target metric structure; generate load until scale-up occurs, stop load and observe scale-down (allow the stabilization interval).

## Evidence to submit

Show the commands/manifests and evidence for each requested check. Do not share Secret values, private keys or tokens.
