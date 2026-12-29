#!/usr/bin/env bash
set -Eeuo pipefail
action=$1 id=$2 files=$3
die() { echo "ERROR: $*" >&2; exit 1; }
say() { echo "Preparation: $*"; }
state=/var/lib/cka-training
api_wait() {
  for _ in {1..90}; do
    if kubectl --request-timeout=5s get --raw=/readyz >/dev/null 2>&1; then return; fi
    sleep 2
  done
  die "API not Ready; inspect static Pods with crictl and kubelet logs."
}
profile_guard() {
  [[ $(hostname -s) == k8s-control-1 ]] || die "Use the control plane"
  [[ $(sudo -n cat "$state/profile" 2>/dev/null || true) == cka ]] ||
    die "This exercise requires the dedicated disposable CKA profile (training_profile=cka)."
  [[ $(kubectl get ns -o jsonpath='{.items[*].metadata.name}') != *cks-* ]] ||
    die "CKS namespaces still exist. Use a fresh CKA-only training cluster."
}
# Temporary, privileged host helper; restricted to the two lab workers. No privileged pod remains.
host_run() (
  local node=$1 script=$2 name="host-setup-${id}-${RANDOM}" ns=cka-lab-setup
  [[ $node == k8s-worker-1 || $node == k8s-worker-2 ]] || die "Invalid worker"
  kubectl create ns "$ns" --dry-run=client -o yaml | kubectl apply -f - >/dev/null
  trap 'kubectl -n "$ns" delete pod "$name" --ignore-not-found --wait=true --timeout=60s >/dev/null 2>&1 || true' EXIT
  python3 - "$node" "$name" "$ns" "$script" <<'PY' | kubectl create -f - >/dev/null
import json,sys
node,name,ns,script=sys.argv[1:]
print(json.dumps({"apiVersion":"v1","kind":"Pod","metadata":{"name":name,"namespace":ns},"spec":{"nodeName":node,"hostPID":True,"hostNetwork":True,"restartPolicy":"Never","tolerations":[{"operator":"Exists"}],"containers":[{"name":"host","image":"ubuntu:24.04","command":["chroot","/host","/bin/bash","-ec",script],"securityContext":{"privileged":True},"volumeMounts":[{"name":"host","mountPath":"/host"}]}],"volumes":[{"name":"host","hostPath":{"path":"/","type":"Directory"}}]}}))
PY
  for _ in {1..180}; do
    phase=$(kubectl -n "$ns" get pod "$name" -o jsonpath='{.status.phase}')
    case "$phase" in
      Succeeded) kubectl -n "$ns" logs "$name"; exit 0;;
      Failed) kubectl -n "$ns" logs "$name" >&2; exit 1;;
    esac
    sleep 3
  done
  die "Host preparation timed out on $node"
)
fetch() { curl --retry 3 --connect-timeout 15 -fsSL "$1" -o "$2"; }
storage() {
  if kubectl get sc -o json | python3 -c 'import json,sys; sys.exit(not any(x.get("metadata",{}).get("annotations",{}).get("storageclass.kubernetes.io/is-default-class")=="true" for x in json.load(sys.stdin)["items"]))'; then return; fi
  say "Installing local-path dynamic storage"
  kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-provisioner/v0.0.32/deploy/local-path-storage.yaml
  kubectl -n local-path-storage rollout status deploy/local-path-provisioner --timeout=300s
  kubectl annotate sc local-path storageclass.kubernetes.io/is-default-class=true --overwrite
}
metrics() {
  if kubectl top nodes >/dev/null 2>&1; then return; fi
  if ! kubectl -n kube-system get deploy metrics-server >/dev/null 2>&1; then
    say "Installing Metrics Server for this lab"
    kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/download/v0.8.0/components.yaml
    # Only the new lab install: kubeadm kubelet serving certs are self-signed.
    kubectl -n kube-system patch deployment metrics-server --type=json -p='[{"op":"add","path":"/spec/template/spec/containers/0/args/-","value":"--kubelet-insecure-tls"}]'
  fi
  kubectl -n kube-system rollout status deploy/metrics-server --timeout=300s
  kubectl wait --for=condition=Available apiservice/v1beta1.metrics.k8s.io --timeout=300s
  for _ in {1..60}; do if kubectl top nodes; then return; fi; sleep 5; done
  die "Metrics Server installed but metrics not available"
}
gateway() {
  # Dedicated controller; do not modify Cilium. No Gateway or HTTPRoute is created.
  if [[ $id == 15 ]] && kubectl -n cka-traefik rollout status deploy/cka-traefik --timeout=120s >/dev/null 2>&1 && kubectl get gatewayclass traefik -o json 2>/dev/null | python3 -c 'import json,sys; sys.exit(not any(any(c["type"]=="Accepted" and c["status"]=="True" for c in x.get("status",{}).get("conditions",[])) for x in [json.load(sys.stdin)]))' 2>/dev/null; then return; fi
  if [[ $id == 19 ]] && kubectl get ingressclass traefik >/dev/null 2>&1 && kubectl -n cka-traefik rollout status deploy/cka-traefik --timeout=120s >/dev/null 2>&1; then return; fi
  say "Installing dedicated Traefik Gateway API / Ingress controller"
  kubectl apply --server-side -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.7.0/standard-install.yaml
  kubectl wait --for=condition=Established crd/gatewayclasses.gateway.networking.k8s.io crd/gateways.gateway.networking.k8s.io crd/httproutes.gateway.networking.k8s.io --timeout=120s
  helm repo add traefik https://traefik.github.io/charts --force-update
  helm repo update traefik
  helm upgrade --install cka-traefik traefik/traefik --namespace cka-traefik --create-namespace --version 43.4.0 \
    --set providers.kubernetesGateway.enabled=true --set providers.kubernetesIngress.enabled=true \
    --set gateway.enabled=false --set gatewayClass.enabled=false --set providers.kubernetesGateway.gatewayClass=traefik --set ingressClass.enabled=true \
    --set ingressClass.isDefaultClass=true --set ingressClass.name=traefik --set service.spec.type=ClusterIP \
    --set ports.web.port=80 --set ports.web.exposedPort=80 \
    --set 'securityContext.capabilities.add={NET_BIND_SERVICE}' --wait --timeout 6m
  kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata:
  name: traefik
spec:
  controllerName: traefik.io/gateway-controller
YAML
  kubectl wait --for=condition=Accepted gatewayclass/traefik --timeout=180s
  kubectl get gatewayclass,ingressclass
}
audit() {
  sudo -n install -d -m 700 "$state"
  sudo -n python3 -c "import yaml" || { sudo -n apt-get update; sudo -n apt-get install -y python3-yaml; }
  sudo -n python3 /opt/cka/practice/tools/static-fault.py audit
  for _ in {1..90}; do
    if kubectl --request-timeout=5s -n kube-system get pod kube-apiserver-k8s-control-1 -o jsonpath='{.spec.containers[0].command}' 2>/dev/null | grep -q -- --audit-policy-file= && sudo -n test -s /var/log/kubernetes/audit/audit.log; then api_wait; return; fi
    sleep 2
  done
  die "Audit-enabled API server did not become ready; inspect kubelet and API logs."
}
docker_local() {
  if ! sudo -n docker info >/dev/null 2>&1; then
    sudo -n apt-get update && sudo -n apt-get install -y docker.io
    sudo -n systemctl enable --now docker
  fi
}
kind_prepare() {
  docker_local
  if ! command -v kind >/dev/null; then
    local arch=amd64 tmp
    [[ $(uname -m) != aarch64 ]] || arch=arm64
    tmp=$(mktemp -d); fetch "https://github.com/kubernetes-sigs/kind/releases/download/v0.31.0/kind-linux-$arch" "$tmp/kind-linux-$arch"
    fetch "https://github.com/kubernetes-sigs/kind/releases/download/v0.31.0/kind-linux-$arch.sha256sum" "$tmp/kind-linux-$arch.sha256sum"
    (cd "$tmp"; sha256sum -c "kind-linux-$arch.sha256sum")
    sudo -n install -m 755 "$tmp/kind-linux-$arch" /usr/local/bin/kind; rm -rf "$tmp"
  fi
  if sudo -n kind get clusters | grep -qx cka-calico-27; then die "Kind cluster already exists. Inspect before deleting."; fi
  fetch https://raw.githubusercontent.com/projectcalico/calico/v3.33.1/manifests/tigera-operator.yaml "$files/tigera-operator.yaml"
  sudo -n kind create cluster --name cka-calico-27 --config "$files/kind.yaml" --image kindest/node:v1.35.0@sha256:452d707d4862f52530247495d180205e029056831160e22870e37e3f6c1ac31f --kubeconfig "$files/kubeconfig" --wait 0s
  sudo -n chown "$(id -u):$(id -g)" "$files/kubeconfig"
  chmod 600 "$files/kubeconfig"
  kubectl --kubeconfig "$files/kubeconfig" get nodes
  echo "For exercise 27 ONLY: export KUBECONFIG=$files/kubeconfig"
  echo "After the exercise: unset KUBECONFIG"
}
case "$action" in
 preflight)
   case "$id" in 08|09|11|18|20|26|27|29) profile_guard;; esac
   if [[ $id == 26 || $id == 08 || $id == 09 ]]; then
     # List unmanaged non-mirror Pods instead of silently forcing eviction.
     kubectl get pods -A -o json | python3 -c 'import json,sys
bad=[p["metadata"]["namespace"]+"/"+p["metadata"]["name"] for p in json.load(sys.stdin)["items"] if p.get("spec",{}).get("nodeName","").startswith("k8s-worker-") and not p["metadata"].get("ownerReferences") and "kubernetes.io/config.mirror" not in p["metadata"].get("annotations",{}) and p.get("status",{}).get("phase") not in ("Succeeded","Failed")]
if bad: print("Clean up previous standalone lab Pods before draining: "+", ".join(bad),file=sys.stderr); sys.exit(1)'
   fi
   ;;
 prepare)
   case "$id" in
    05) kubectl -n exercise-05 wait --for=condition=Ready pod --all --timeout=180s;;
    07) storage;;
    09) kubectl get nodes; printf 'Current versions: '; kubeadm version -o short;;
    11)
      audit
      kubectl --as=system:serviceaccount:exercise-11:denied get secrets -n exercise-11 >/dev/null 2>&1 || true
      curl -ksS --max-time 5 -H 'Authorization: Bearer deliberately-invalid-training-token' https://127.0.0.1:6443/api >/dev/null || true
      kubectl -n kube-system get cm coredns -o jsonpath='{.data.Corefile}' > "$files/../.coredns-before"
      python3 - "$files/../.coredns-before" <<'PY' | kubectl -n kube-system patch cm coredns --type=merge --patch-file=/dev/stdin
import json,sys,re
s=open(sys.argv[1]).read()
new,n=re.subn(r'(\bkubernetes\s+)cluster\.local\b',r'\1broken.cluster.local',s,count=1)
assert n==1,"Unexpected CoreDNS configuration; not modified"
print(json.dumps({"data":{"Corefile":new}}))
PY
      kubectl -n kube-system rollout restart deploy/coredns
      kubectl -n kube-system rollout status deploy/coredns --timeout=180s;;
    12) for n in k8s-worker-1 k8s-worker-2; do host_run "$n" 'mkdir -p /data/exercise-12'; done;;
    13) : ;; # Helm repo is part of the task; local fallback provided.
    15|19) gateway;;
    16) metrics;;
    20) audit;;
    23) python3 /opt/cka/practice/tools/reserve-capacity.py;;
    25) for n in k8s-worker-1 k8s-worker-2; do host_run "$n" 'mkdir -p /tmp/k8s-pv'; done;;
    26)
      host_run k8s-worker-1 'mkdir -p /var/lib/cka-training/26; chmod 700 /var/lib/cka-training/26; for f in /var/lib/kubelet/kubeadm-flags.env /var/lib/kubelet/config.yaml /var/lib/kubelet/instance-config.yaml; do if [ -f "$f" ]; then cp -an "$f" /var/lib/cka-training/26/; fi; done; apt-get update; DEBIAN_FRONTEND=noninteractive apt-get install -y docker.io; systemctl enable --now docker'
      kubectl drain k8s-worker-1 --ignore-daemonsets --delete-emptydir-data --timeout=300s
      echo "Recovery after this exercise: SSH to worker-1; sudo cka-lab-node-recover.sh 26";;
    27) kind_prepare;;
    29)
      sudo -n python3 /opt/cka/practice/tools/static-fault.py break-etcd
      echo "Recovery if needed: cka-lab.sh recover 29"
      # Wait until the deliberately injected outage is observable, not merely saved.
      for _ in {1..60}; do
        if ! kubectl --request-timeout=3s get --raw=/readyz >/dev/null 2>&1; then exit 0; fi
        sleep 2
      done
      die "API still healthy; check injected static manifest";;
    30)
      tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
      openssl req -x509 -newkey rsa:2048 -nodes -days 7 -subj '/CN=secure.cka.test' -keyout "$tmp/tls.key" -out "$tmp/tls.crt" 2>/dev/null
      kubectl -n exercise-30 create secret tls nginx-tls-cert --cert="$tmp/tls.crt" --key="$tmp/tls.key"
      kubectl -n exercise-30 rollout status deploy/secure-web --timeout=180s;;
    31) fetch https://raw.githubusercontent.com/argoproj/argo-cd/v3.6.7/manifests/install.yaml "$files/argocd-install.yaml";;
    32) kubectl -n exercise-32 rollout status deploy/payments --timeout=180s; kubectl -n exercise-32 wait --for=condition=Ready pod/netcheck --timeout=180s;;
    33) kubectl -n exercise-33 rollout status deploy/catalog --timeout=180s;;
    34) kubectl wait --for=condition=Established crd/databases.platform.example --timeout=90s;;
   esac;;
 recover|cleanup)
   case "$id" in
     08|09) kubectl uncordon k8s-worker-1 k8s-worker-2;;
     10) echo "Remove only your static-web manifest manually if still present.";;
     11)
       if [[ -f $files/../.coredns-before ]]; then
         python3 - "$files/../.coredns-before" <<'PY' | kubectl -n kube-system patch cm coredns --type=merge --patch-file=/dev/stdin
import json,sys
print(json.dumps({"data":{"Corefile":open(sys.argv[1]).read()}}))
PY
         kubectl -n kube-system rollout restart deploy/coredns
         kubectl -n kube-system rollout status deploy/coredns --timeout=180s
       fi
       echo "If worker kubelet is stopped, SSH there and start kubelet.";;
     26) echo "On worker-1 run sudo cka-lab-node-recover.sh 26, then uncordon from control plane."
         if [[ $action == cleanup ]]; then
           runtime=$(kubectl get node k8s-worker-1 -o jsonpath='{.status.nodeInfo.containerRuntimeVersion}')
           [[ $runtime == containerd://* ]] || die "Restore containerd before cleanup"
           kubectl uncordon k8s-worker-1
         fi;;
     27) sudo -n kind delete cluster --name cka-calico-27;;
     29) if [[ $action == recover ]]; then sudo -n python3 /opt/cka/practice/tools/static-fault.py restore-etcd; api_wait; fi;;
     31)
       if kubectl get ns argocd >/dev/null 2>&1 && [[ -f $files/argocd-install.yaml ]]; then
         kubectl -n argocd delete application my-app --ignore-not-found --timeout=120s
         kubectl -n argocd delete -f "$files/argocd-install.yaml" --ignore-not-found --timeout=180s
       fi;;
   esac;;
 *) die "Invalid preparation action";;
esac
