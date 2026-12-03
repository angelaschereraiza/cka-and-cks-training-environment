#!/usr/bin/env bash
set -Eeuo pipefail
export KUBECONFIG=/etc/kubernetes/admin.conf
until test -s "$KUBECONFIG"; do sleep 10; done
until kubectl --request-timeout=5s get nodes >/dev/null 2>&1; do sleep 10; done
until kubectl -n kube-system get ds cilium >/dev/null 2>&1; do sleep 10; done
kubectl -n kube-system rollout status ds/cilium --timeout=10m
kubectl apply -f /opt/cks/manifests/
kubectl apply -f /opt/cka/manifests/
kubectl label nodes k8s-worker-1 cks.lab/zone=west --overwrite
kubectl label nodes k8s-worker-2 cks.lab/zone=east --overwrite

# Prepare exam-style course files and the static-analysis fixtures.
install -d -m 0755 /opt/cka/exercises /opt/course/cka
cp /opt/cka/exercises/CKA-EXAM-LAB.md /opt/cka/exercises/README.md
install -d -m 0755 /opt/course/{1,2,3,16}
install -d -m 0755 /opt/course/2/files
cp /opt/cks/exercises/CKS-EXAM-LAB.md /opt/cks/exercises/README.md
cat > /opt/course/1/sbom_check.json <<'EOF'
{
  "spdxVersion": "SPDX-2.3",
  "SPDXID": "SPDXRef-DOCUMENT",
  "name": "cks-sbom-training-placeholder",
  "packages": []
}
EOF
printf '%s\n' \
  'registry.k8s.io/kube-apiserver:v1.31.0' \
  'registry.k8s.io/kube-controller-manager:v1.31.0' \
  'nginx:1.27-alpine' \
  'alpine:3.21' > /opt/course/3/images.txt
cat > /opt/course/2/files/Dockerfile-mysql <<'EOF'
FROM ubuntu
COPY secret-token /secret-token
RUN /etc/register.sh /secret-token
RUN rm /secret-token
EOF
cat > /opt/course/2/files/deployment-redis.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: redis-review
  namespace: cks-pod-security
spec:
  replicas: 1
  selector:
    matchLabels:
      app: redis-review
  template:
    metadata:
      labels:
        app: redis-review
    spec:
      containers:
      - name: redis
        image: redis:7
        command: ["/bin/sh", "-c", "echo $SECRET_PASSWORD && redis-server"]
        env:
        - name: SECRET_PASSWORD
          valueFrom:
            secretKeyRef:
              name: application-secret
              key: database-password
EOF
cat > /opt/course/2/files/statefulset-nginx.yaml <<'EOF'
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: nginx-review
  namespace: cks-pod-security
spec:
  serviceName: nginx-review
  replicas: 1
  selector:
    matchLabels:
      app: nginx-review
  template:
    metadata:
      labels:
        app: nginx-review
    spec:
      containers:
      - name: nginx
        image: nginx:1.27-alpine
        env:
        - name: Password
          value: "MyDiReCtP@sSw0rd"
EOF

kubectl create namespace team-ivy-private --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace team-ivy-gateway --dry-run=client -o yaml | kubectl apply -f -
kubectl -n team-ivy-private apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-private
spec:
  replicas: 1
  selector:
    matchLabels:
      id: api-private
  template:
    metadata:
      labels:
        id: api-private
    spec:
      containers:
      - name: api
        image: nginx:1.27-alpine
        ports:
        - containerPort: 3000
        - containerPort: 4000
        - containerPort: 5000
EOF
kubectl -n team-ivy-private apply -f - <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: api-private
spec:
  selector:
    id: api-private
  ports:
  - name: operation
    port: 3000
    targetPort: 3000
  - name: status
    port: 4000
    targetPort: 4000
  - name: report
    port: 5000
    targetPort: 5000
EOF
kubectl -n team-ivy-private apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: api-private-access
spec:
  podSelector:
    matchLabels:
      id: api-private
  policyTypes: [Ingress]
  ingress:
  - from:
    - podSelector:
        matchLabels:
          api-access-operation: "true"
    ports:
    - port: 3000
      protocol: TCP
  - from:
    - podSelector:
        matchLabels:
          api-access-status: "true"
    ports:
    - port: 4000
      protocol: TCP
  - from:
    - podSelector:
        matchLabels:
          api-access-report: "true"
    ports:
    - port: 5000
      protocol: TCP
EOF
kubectl -n team-ivy-gateway apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gateway-v1
spec:
  replicas: 1
  selector:
    matchLabels:
      app: gateway-v1
  template:
    metadata:
      labels:
        app: gateway-v1
        id: gateway-v1
    spec:
      containers:
      - name: gateway
        image: alpine:3.21
        command: ["sh", "-c", "sleep 360000"]
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gateway-v2
spec:
  replicas: 1
  selector:
    matchLabels:
      app: gateway-v2
  template:
    metadata:
      labels:
        app: gateway-v2
        id: gateway-v2
    spec:
      containers:
      - name: gateway
        image: alpine:3.21
        command: ["sh", "-c", "sleep 360000"]
EOF

install -d -m 0755 /opt/cks/exercises/runtime /opt/cks/exercises/control-plane /opt/cks/exercises/kubelet
cp /opt/cks/policies/08-audit-policy.yaml /opt/cks/exercises/runtime/audit-policy.yaml
cp /opt/cks/policies/06-falco-custom-rules.yaml /opt/cks/exercises/runtime/falco-custom-rules.yaml

install -d -m 0700 /opt/cks/exercises/certificates
openssl req -new -newkey rsa:2048 -nodes \
  -subj '/CN=cks-user/O=cks-training' \
  -keyout /opt/cks/exercises/certificates/cks-user.key \
  -out /opt/cks/exercises/certificates/cks-user.csr >/dev/null 2>&1
CSR_REQUEST=$(openssl base64 -A < /opt/cks/exercises/certificates/cks-user.csr)
cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: cks-user-csr
spec:
  request: ${CSR_REQUEST}
  signerName: kubernetes.io/kube-apiserver-client
  expirationSeconds: 86400
  usages:
  - digital signature
  - client auth
EOF

# Stage intentionally broken copies outside live Kubernetes paths.
sed 's@/etc/kubernetes/scheduler.conf@/etc/kubernetes/missing-scheduler.conf@g' \
  /etc/kubernetes/manifests/kube-scheduler.yaml \
  > /opt/cks/exercises/control-plane/kube-scheduler-broken.yaml
sed 's/cgroupDriver: systemd/cgroupDriver: invalid-driver/g' \
  /var/lib/kubelet/config.yaml \
  > /opt/cks/exercises/kubelet/config-broken.yaml

kubectl create configmap cks-exercise-catalog \
  --namespace cks-hardening \
  --from-file=/opt/cks/exercises \
  --dry-run=client -o yaml | kubectl apply -f -
