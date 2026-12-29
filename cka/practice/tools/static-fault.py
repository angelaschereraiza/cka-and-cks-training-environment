#!/usr/bin/env python3
"""Modify only the dedicated training kubeadm API server. Backups outside static-manifest dir."""
import os, pathlib, shutil, sys, tempfile, re
import yaml
path = pathlib.Path("/etc/kubernetes/manifests/kube-apiserver.yaml")
state = pathlib.Path("/var/lib/cka-training")
assert (state/"profile").read_text().strip()=="cka", "Requires disposable CKA profile"
def atomic(data):
    fd, name = tempfile.mkstemp(dir=path.parent.parent, prefix="cka-apiserver-")
    with os.fdopen(fd, "w") as f: f.write(data)
    os.chmod(name, path.stat().st_mode & 0o777)
    os.replace(name,path)
def backup(lab):
    p=state/lab/path.name
    p.parent.mkdir(parents=True,exist_ok=True,mode=0o700)
    if not p.exists(): shutil.copy2(path,p)
    return p
action=sys.argv[1]
if action == "break-etcd":
    before=path.read_text()
    # Only a normal local single-etcd endpoint, never touch a multi-member setup.
    after,n=re.subn(r"(--etcd-servers=https://127\.0\.0\.1:)2379\b",r"\g<1>12379",before)
    assert n==1,"Unexpected etcd endpoint; refusing to modify"
    p=state/"29"/path.name
    # Overwrite only with a verified healthy baseline for this new preparation.
    p.parent.mkdir(parents=True,exist_ok=True,mode=0o700)
    shutil.copy2(path,p)
    atomic(after)
elif action == "restore-etcd":
    p=state/"29"/path.name
    assert p.exists(),"No recovery baseline"
    atomic(p.read_text())
elif action == "audit":
    text=path.read_text(); pod=yaml.safe_load(text); spec=pod["spec"]
    container=spec["containers"][0]; cmd=container["command"]
    if any(a.startswith("--audit-policy-file=") for a in cmd):
        assert any(a.startswith("--audit-log-path=") and a!="--audit-log-path=-" for a in cmd), "Existing audit config has no local log; inspect manually"
        sys.exit(0)
    backup("audit")
    policy=pathlib.Path("/etc/kubernetes/cka-audit-policy.yaml")
    policy.write_text("apiVersion: audit.k8s.io/v1\nkind: Policy\nrules:\n- level: Metadata\n")
    log=pathlib.Path("/var/log/kubernetes/audit"); log.mkdir(parents=True,exist_ok=True,mode=0o700)
    cmd += ["--audit-policy-file="+str(policy),"--audit-log-path="+str(log/"audit.log"),"--audit-log-maxage=7","--audit-log-maxbackup=3","--audit-log-maxsize=50"]
    for name,p,typ,ro in [("cka-audit-policy",policy,"File",True),("cka-audit-log",log,"Directory",False)]:
        spec.setdefault("volumes",[]).append({"name":name,"hostPath":{"path":str(p),"type":typ}})
        container.setdefault("volumeMounts",[]).append({"name":name,"mountPath":str(p),"readOnly":ro})
    atomic(yaml.safe_dump(pod,sort_keys=False))
else: raise SystemExit("Unknown action")
