#!/usr/bin/env bash
set -Eeuo pipefail
[[ $EUID == 0 && ${1:-} == 26 && $(hostname -s) == k8s-worker-1 ]] || { echo 'Run sudo cka-lab-node-recover.sh 26 on k8s-worker-1'; exit 1; }
dir=/var/lib/cka-training/26
[[ -s $dir/kubeadm-flags.env ]] || { echo 'No recorded kubelet configuration'; exit 1; }
# The exercise intentionally switched this training node. Stop kubelet while
# restoring its original config; remove only sandboxes belonging to cri-dockerd.
systemctl stop kubelet
if [[ -S /run/cri-dockerd.sock ]] && command -v crictl >/dev/null; then
  while read -r sandbox; do
    [[ -n $sandbox ]] || continue
    crictl --runtime-endpoint unix:///run/cri-dockerd.sock stopp "$sandbox" || true
    crictl --runtime-endpoint unix:///run/cri-dockerd.sock rmp "$sandbox" || true
  done < <(crictl --runtime-endpoint unix:///run/cri-dockerd.sock pods -q 2>/dev/null || true)
fi
for f in kubeadm-flags.env config.yaml instance-config.yaml; do
  [[ ! -f $dir/$f ]] || cp -a "$dir/$f" "/var/lib/kubelet/$f"
done
systemctl daemon-reload
systemctl restart kubelet
echo 'Verify node Ready and containerd on control plane, then uncordon.'
