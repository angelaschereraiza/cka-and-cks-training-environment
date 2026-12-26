#!/usr/bin/env bash
set -uo pipefail

export KUBECONFIG=/etc/kubernetes/admin.conf
failures=0

check() {
  local description=$1
  shift
  if "$@"; then
    printf '[PASS] %s\n' "$description"
  else
    printf '[FAIL] %s\n' "$description"
    failures=$((failures + 1))
  fi
}

check "CKS exam task file is installed" test -s /opt/cks/exercises/CKS-EXAM-LAB.md
check "CKA exam task file is installed" test -s /opt/cka/exercises/CKA-EXAM-LAB.md
check "CKA guided practice catalog and helper are installed" bash -c '
  test -x /usr/local/sbin/cka-lab.sh &&
  test "$(wc -l < /opt/cka/practice/catalog.tsv)" -eq 34
'
check "CKA training namespaces and workloads exist" bash -c '
  kubectl -n cka-architecture get serviceaccount/report-reader >/dev/null &&
  kubectl -n cka-troubleshooting get deployment/checkout >/dev/null &&
  kubectl -n cka-networking get deployment/web deployment/client &&
  kubectl -n cka-networking get service/web
'
check "Node 1 and Node 2 are labeled for CKS exercises" bash -c '
  kubectl get node k8s-worker-1 -o jsonpath="{.metadata.labels.cks\.lab/zone}" | grep -qx west &&
  kubectl get node k8s-worker-2 -o jsonpath="{.metadata.labels.cks\.lab/zone}" | grep -qx east
'
check "Production database workload exists" kubectl -n production get deploy/database
check "NetworkPolicy exercise namespace exists" kubectl get ns team-ivy-private team-ivy-gateway >/dev/null
check "Private API and gateway workloads exist" bash -c '
  kubectl -n team-ivy-private get deploy/api-private >/dev/null &&
  kubectl -n team-ivy-gateway get deploy/gateway-v1 >/dev/null &&
  kubectl -n team-ivy-gateway get deploy/gateway-v2 >/dev/null
'
check "Pod Security namespace exists" kubectl get ns cks-pod-security >/dev/null
check "AppArmor target workload exists" kubectl -n cks-apparmor get pod/apparmor-target >/dev/null
check "Seccomp target workload exists" kubectl -n cks-seccomp get pod/seccomp-target >/dev/null
check "Falco targets exist" kubectl -n cks-falco-lab get pod/suspicious-app pod/privileged-target >/dev/null
check "ServiceAccount hardening workloads exist" bash -c '
  kubectl -n cks-rbac get sa/report-reader >/dev/null &&
  kubectl -n cks-service-account get pod/token-target >/dev/null &&
  kubectl -n cks-incident get deploy/incident-app >/dev/null
'
check "CSR exercise is installed" kubectl get csr/cks-user-csr >/dev/null
check "RuntimeClass gvisor is installed" kubectl get runtimeclass/gvisor >/dev/null
check "Static-analysis fixtures exist" test -f /opt/course/2/files/deployment-redis.yaml
check "Static-analysis answer file can be written" bash -c 'mkdir -p /opt/course/2 && touch /opt/course/2/.verify-write'
check "Exercise catalog ConfigMap exists" kubectl -n cks-hardening get cm/cks-exercise-catalog >/dev/null
check "Audit policy fixture exists" test -s /opt/cks/policies/08-audit-policy.yaml
check "AppArmor profile is loaded" aa-status 2>/dev/null | grep -q cks-deny-write
check "Seccomp profile is installed" test -s /var/lib/kubelet/seccomp/profiles/cks-deny-chmod.json
check "Falco is running" systemctl is-active --quiet falco-modern-bpf.service

if (( failures > 0)); then
  printf '\n%d check(s) failed.\n' "$failures" >&2
  exit 1
fi
printf '\nAll CKS lab baseline checks passed.\n'
