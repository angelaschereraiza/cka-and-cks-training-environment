#!/usr/bin/env bash
# Manage one CKA practice scenario at a time. Run as student, not root.
set -Eeuo pipefail
root=${CKA_PRACTICE_ROOT:-/opt/cka/practice}
work=${CKA_WORKDIR:-"$HOME/cka-practice"}
catalog="$root/catalog.tsv"
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
usage() { printf 'Usage: %s list | task ID | prepare ID | reset ID | cleanup ID\n' "${0##*/}"; }
[[ -r $catalog ]] || die "Catalog unavailable: $catalog"
action=${1:-}
case "$action" in
  list)
    [[ $# == 1 ]] || die "list does not accept an ID"
    printf '%-4s %-8s %-12s %s\n' ID LEVEL MODE TOPIC
    while IFS=$'\t' read -r id level mode namespaces objects title; do
      printf '%-4s %-8s %-12s %s\n' "$id" "$level" "$mode" "$title"
    done < "$catalog"
    exit 0 ;;
  task|prepare|cleanup|reset) [[ $# == 2 ]] || { usage; exit 2; };;
  *) usage; exit 2;;
esac
[[ $2 =~ ^[0-9]{1,2}$ ]] || die "Invalid exercise ID"
printf -v id '%02d' "$((10#$2))"
line=$(awk -F '\t' -v id="$id" '$1==id {print; exit}' "$catalog")
[[ -n $line ]] || die "Unknown exercise: $id"
IFS=$'\t' read -r id level mode namespaces objects title <<< "$line"
lab="$root/$id"; dir="$work/$id"
[[ -f $lab/TASK.md ]] || die "Task file missing"
if [[ $action == task ]]; then cat "$lab/TASK.md"; exit 0; fi
[[ $EUID != 0 ]] || die "Run as student with its training kubeconfig (not sudo)."
declare -a ns=() cluster=()
[[ $namespaces == - ]] || IFS=, read -ra ns <<< "$namespaces"
[[ $objects == - ]] || IFS=, read -ra cluster <<< "$objects"
if [[ $mode != manual ]]; then
  command -v kubectl >/dev/null || die "kubectl missing"
  # This tool is intentionally limited to the original three-node lab.
  kubectl get nodes k8s-control-1 k8s-worker-1 k8s-worker-2 >/dev/null ||
    die "Use the kubeconfig of your three-node CKA/CKS training cluster"
fi
ns_exists() { kubectl get ns "$1" -o name --ignore-not-found; }
check_namespace() {
  local name=$1 owner
  owner=$(kubectl get ns "$name" -o 'jsonpath={.metadata.labels.cka-training/lab}')
  [[ $owner == "$id" ]] || die "Namespace $name is not owned by lab $id"
}
cleanup() {
  local name resource exists owner
  if [[ $mode != manual ]]; then
    # Validate all namespace and cluster-object ownership before deleting any.
    for name in "${ns[@]}"; do
      exists=$(ns_exists "$name")
      [[ -z $exists ]] || check_namespace "$name"
    done
    # Fixed, intentionally unique cluster-scoped names from the catalog.
    # For dynamically created student objects there may be no training label.
    for resource in "${cluster[@]}"; do
      [[ $resource =~ ^(pv|priorityclass|storageclass|crd)/(cka-[0-9]{2}-[a-z0-9-]+|trainingwidgets\.cka\.training)$ ]] ||
        die "Unexpected cluster resource $resource"
      exists=$(kubectl get "$resource" -o name --ignore-not-found)
      if [[ -n $exists ]]; then
        owner=$(kubectl get "$resource" -o 'jsonpath={.metadata.labels.cka-training/lab}')
        [[ -z $owner || $owner == "$id" ]] || die "Cluster object $resource belongs to another lab"
      fi
    done
    if (("${#ns[@]}")); then
      kubectl delete namespace "${ns[@]}" --ignore-not-found --wait=true --timeout=180s
    fi
    for resource in "${cluster[@]}"; do
      kubectl delete "$resource" --ignore-not-found --wait=true --timeout=90s
    done
  fi
  printf 'Lab %s cluster fixtures cleaned up. Local files retained: %s\n' "$id" "$dir"
  printf 'Follow TASK.md for manual node, add-on, or external cluster cleanup.\n'
}
prepare() {
  local name resource exists
  [[ ! -e $dir ]] || die "Workspace exists: $dir (keep your work or use reset)"
  if [[ $mode != manual ]]; then
    for name in "${ns[@]}"; do
      exists=$(ns_exists "$name")
      [[ -z $exists ]] || die "Namespace $name already exists; use reset only for your own lab"
    done
    for resource in "${cluster[@]}"; do
      exists=$(kubectl get "$resource" -o name --ignore-not-found)
      [[ -z $exists ]] || die "Cluster object $resource already exists; inspect before reset"
    done
  fi
  mkdir -p "$dir/files"
  if [[ -d $lab/files ]]; then cp -R "$lab/files/." "$dir/files/"; fi
  if [[ $id == 11 && $(hostname -s) == k8s-control-1 ]] && sudo -n test -r /etc/kubernetes/manifests/kube-scheduler.yaml; then
    sudo -n cat /etc/kubernetes/manifests/kube-scheduler.yaml |
      sed 's@/etc/kubernetes/scheduler.conf@/etc/kubernetes/missing-scheduler.conf@g' > "$dir/files/scheduler.yaml"
  fi
  if [[ $mode != manual && -f $lab/fixtures.yaml ]]; then
    kubectl apply -f "$lab/fixtures.yaml"
  fi
  printf 'Prepared lab %s (%s). Local files: %s/files\n' "$id" "$title" "$dir"
  printf 'Read the task with: cka-lab.sh task %s\n' "$id"
  if [[ $mode == manual || $mode == addon || $mode == disruptive ]]; then
    printf 'Read the environment requirements before performing this lab (%s).\n' "$mode"
  fi
}
case "$action" in
  prepare) prepare;;
  cleanup) cleanup;;
  reset)
    [[ -t 0 ]] || die "Reset is destructive; run interactively"
    printf 'Delete lab %s resources and working files at %s? Type RESET: ' "$id" "$dir"
    read -r confirm
    [[ $confirm == RESET ]] || die "Reset cancelled"
    cleanup
    rm -rf -- "$dir"
    prepare;;
esac
