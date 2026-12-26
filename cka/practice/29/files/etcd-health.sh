#!/usr/bin/env bash
set -euo pipefail
ETCDCTL_API=3 etcdctl --dial-timeout=3s --command-timeout=5s \
  --endpoints=https://127.0.0.1:12379 \
  --cacert=/etc/kubernetes/pki/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/missing-client.crt \
  --key=/etc/kubernetes/pki/etcd/missing-client.key endpoint health
