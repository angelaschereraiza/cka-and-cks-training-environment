#!/usr/bin/env bash
set -Eeuo pipefail
[[ $# == 4 ]] || { echo "Usage: $0 SSH_PRIVATE_KEY CONTROL_PUBLIC_IP WORKER1_PUBLIC_IP WORKER2_PUBLIC_IP"; exit 2; }
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
key=$1; shift
for ip in "$@"; do
  echo "Uploading CKA practice sources to $ip"
  ssh -i "$key" -o BatchMode=yes "student@$ip" 'sudo -n install -d /opt/cka; sudo -n rm -rf /opt/cka/practice'
  tar -C "$root/cka" -czf - practice | ssh -i "$key" -o BatchMode=yes "student@$ip" 'sudo -n tar --no-same-owner -xzf - -C /opt/cka'
  for script in "$root"/scripts/cka-lab*.sh; do
    name=$(basename "$script")
    ssh -i "$key" -o BatchMode=yes "student@$ip" "sudo -n tee /usr/local/sbin/$name >/dev/null && sudo -n chmod 755 /usr/local/sbin/$name" < "$script"
  done
done
echo "Updated practice source and runner. Existing namespaces and student files were retained."
echo "Disruptive labs require a fresh CKA-only profile; use Terraform with training_profile=cka."
