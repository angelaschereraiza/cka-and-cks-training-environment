#!/usr/bin/env bash
# Manage exam-aligned CKA exercises. Run on the disposable lab control plane.
set -Eeuo pipefail
root=${CKA_PRACTICE_ROOT:-/opt/cka/practice}
work=${CKA_WORKDIR:-"$HOME/cka-practice"}
helper=${CKA_PREREQS:-/usr/local/sbin/cka-lab-prereqs.sh}
catalog="$root/catalog.tsv"
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
usage() { echo "Usage: ${0##*/} list | task ID | prepare ID | reset ID | cleanup ID | recover ID"; }
[[ -r $catalog ]] || die "Catalog unavailable: $catalog"
action=${1:-}
case "$action" in
  list)
    [[ $# == 1 ]] || die "list does not accept an ID"
    printf '%-4s %-8s %-12s %s\n' ID LEVEL MODE TOPIC
    while IFS=$'\t' read -r id level mode namespaces objects title; do
      printf '%-4s %-8s %-12s %s\n' "$id" "$level" "$mode" "$title"
    done < "$catalog"; exit 0;;
  task|prepare|cleanup|reset|recover) [[ $# == 2 ]] || { usage; exit 2; };;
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
[[ $EUID != 0 ]] || die "Run as student, not sudo."
[[ $(hostname -s) == k8s-control-1 ]] || die "Run on k8s-control-1"
# Always operate on the original lab, even while exercise 27 uses another kubeconfig.
export KUBECONFIG=${CKA_MAIN_KUBECONFIG:-"$HOME/.kube/config"}
declare -a ns=() cluster=()
[[ $namespaces == - ]] || IFS=, read -ra ns <<< "$namespaces"
[[ $objects == - ]] || IFS=, read -ra cluster <<< "$objects"
[[ -x $helper ]] || die "Update the lab helper scripts first"
if [[ $action == recover ]]; then
  [[ -f $dir/.cluster-uid ]] || die "No prepared exercise $id"
  "$helper" recover "$id" "$dir/files"; exit 0
fi
kubectl get nodes k8s-control-1 k8s-worker-1 k8s-worker-2 >/dev/null ||
  die "Original cluster unavailable. For lab 29 use cka-lab.sh recover 29."
uid=$(kubectl get namespace kube-system -o jsonpath='{.metadata.uid}')
[[ -n $uid ]] || die "Cannot identify the training cluster"
for name in "${ns[@]}"; do
  [[ $name =~ ^(exercise-[0-9]{2}(-[a-z]+)?|frontend|backend|database|argocd)$ ]] || die "Unexpected namespace $name"
done
for resource in "${cluster[@]}"; do
  [[ $resource =~ ^(pv|priorityclass|storageclass|crd|clusterrole|clusterrolebinding)/[a-z0-9.-]+$ ]] || die "Unexpected resource $resource"
done
exists() { kubectl get "$@" -o name --ignore-not-found; }
check_owner() {
  local owner
  owner=$(kubectl get "$@" -o 'jsonpath={.metadata.labels.cka-training/lab}')
  [[ -z $owner || $owner == "$id" ]] || die "Resource $* belongs to exercise $owner"
}
owned_workspace() {
  [[ -r $dir/.cluster-uid && $(cat "$dir/.cluster-uid") == "$uid" ]] ||
    die "No recorded preparation for this exercise in this cluster; no resources deleted."
}
prepare() {
  local name resource found marker
  if [[ -d $work ]]; then
    for marker in "$work"/[0-9][0-9]/.cluster-uid; do
      [[ -f $marker && $marker != "$dir/.cluster-uid" ]] || continue
      [[ $(cat "$marker") != "$uid" ]] || die "Clean up the previous exercise first: $(basename "$(dirname "$marker")")"
    done
  fi
  if [[ -e $dir/.cluster-uid ]]; then
    [[ $(cat "$dir/.cluster-uid") != "$uid" ]] || die "Exercise already prepared; use cleanup or reset"
  fi
  for name in "${ns[@]}"; do
    found=$(exists namespace "$name")
    [[ -z $found ]] || die "Namespace $name already exists; inspect it before continuing"
  done
  for resource in "${cluster[@]}"; do
    found=$(exists "$resource")
    [[ -z $found ]] || die "$resource already exists; clean up the previous exercise first"
  done
  "$helper" preflight "$id" "$dir/files"
  if [[ -e $dir ]]; then
    local archived="$dir.previous-$(date +%Y%m%d-%H%M%S)-$$"
    mv -- "$dir" "$archived"; echo "Previous work retained: $archived"
  fi
  mkdir -p "$dir/files"
  printf '%s\n' "$uid" > "$dir/.cluster-uid"
  if [[ -d $lab/files ]]; then cp -R "$lab/files/." "$dir/files/"; fi
  case "$id" in
    05|07|08|10|11|21|22|30|32|33|34) kubectl apply -f "$lab/fixtures.yaml";;
  esac
  "$helper" prepare "$id" "$dir/files"
  touch "$dir/.ready"
  printf 'Prepared lab %s (%s). Local files: %s/files\n' "$id" "$title" "$dir"
  printf 'Read the task with: cka-lab.sh task %s\n' "$id"
}
cleanup() {
  owned_workspace
  local name resource found
  for name in "${ns[@]}"; do
    found=$(exists namespace "$name")
    [[ -z $found ]] || check_owner namespace "$name"
  done
  for resource in "${cluster[@]}"; do
    found=$(exists "$resource")
    [[ -z $found ]] || check_owner "$resource"
  done
  "$helper" cleanup "$id" "$dir/files"
  if (("${#ns[@]}")); then kubectl delete namespace "${ns[@]}" --ignore-not-found --timeout=180s; fi
  for resource in "${cluster[@]}"; do kubectl delete "$resource" --ignore-not-found --timeout=90s; done
  rm -f -- "$dir/.cluster-uid" "$dir/.ready"
  echo "Exercise $id cleaned up. Local files retained: $dir"
}
case "$action" in
 prepare) prepare;;
 cleanup) cleanup;;
 reset)
   [[ -t 0 ]] || die "Reset requires confirmation"
   read -r -p "Delete exercise $id resources (local files retained)? Type RESET: " confirm
   [[ $confirm == RESET ]] || die "Reset cancelled"
   cleanup; prepare;;
esac
