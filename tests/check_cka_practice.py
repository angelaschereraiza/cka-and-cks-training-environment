#!/usr/bin/env python3
"""Offline regression checks; no real Kubernetes or cloud calls."""
import json, os, pathlib, subprocess, tempfile
import yaml
repo=pathlib.Path(__file__).resolve().parents[1]
practice=repo/"cka/practice"
labs=json.loads((practice/"catalog.json").read_text())
ids=[f"{i:02}" for i in range(1,35)]
hard={"09","11","23","25","26","27","28","29","30","31"}
assert [l["id"] for l in labs]==ids
assert {l["id"] for l in labs if l["difficulty"]=="Hard"}==hard
assert len((practice/"catalog.tsv").read_text().splitlines())==34
fixture_ids={"05","07","08","10","11","21","22","30","32","33","34"}
def validate_labels(d):
    if isinstance(d,dict):
        for k,v in d.items():
            if k in ("labels","matchLabels") and isinstance(v,dict):
                assert all(isinstance(x,str) for x in v.values()),(k,v)
            validate_labels(v)
    elif isinstance(d,list):
        for v in d: validate_labels(v)
for l,line in zip(labs,(practice/"catalog.tsv").read_text().splitlines()):
    i=l["id"]; folder=practice/i
    assert line.split("\t")==[i,l["difficulty"],l["mode"],",".join(l["namespaces"]) or "-",",".join(l["cluster_cleanup"]) or "-",l["title"]]
    t=(folder/"TASK.md").read_text()
    assert f"# Lab {i}:" in t and f"**Difficulty:** {l['difficulty']}" in t and "## Evidence to submit" in t
    assert l["source"].startswith("https://github.com/theplatformlab/CKA-Certified-Kubernetes-Administrator/")
    f=folder/"fixtures.yaml"; assert f.exists()==(i in fixture_ids)
    if f.exists():
        docs=list(yaml.safe_load_all(f.read_text()))
        assert {d["metadata"]["name"] for d in docs if d["kind"]=="Namespace"}==set(l["fixture_namespaces"])
        for d in docs:
            validate_labels(d)
            if d["kind"]=="Namespace": assert d["metadata"]["labels"]["cka-training/lab"]==i
            elif d["kind"]=="CustomResourceDefinition": assert d["metadata"]["labels"]["cka-training/lab"]==i
            else: assert d["metadata"]["namespace"] in l["namespaces"]
    assert (folder/"files").is_dir()
for f in [repo/"bootstrap-cluster.sh",repo/"update-cka-practice.sh",*(repo/"scripts").glob("*.sh")]:
    subprocess.run(["bash","-n",str(f)],check=True)
for f in (practice/"tools").glob("*.py"): compile(f.read_text(),str(f),"exec")
cli=repo/"scripts/cka-lab.sh"
env=os.environ|{"CKA_PRACTICE_ROOT":str(practice)}
listing=subprocess.check_output([str(cli),"list"],env=env,text=True)
assert len(listing.splitlines())==35
for i in ids:
    output=subprocess.check_output([str(cli),"task",i],env=env,text=True)
    assert output==(practice/i/"TASK.md").read_text()
if os.geteuid()!=0:
    with tempfile.TemporaryDirectory() as temp:
        tmp=pathlib.Path(temp); bin=tmp/"bin"; bin.mkdir()
        def script(name,body):
            p=bin/name; p.write_text("#!/usr/bin/env bash\n"+body); p.chmod(0o755); return str(p)
        script("hostname","echo k8s-control-1\n")
        script("kubectl",'''printf '%s\\n' "$*" >> "$MOCK_LOG"
if [[ "$*" == *metadata.uid* ]]; then printf mock-cluster-uid; fi
exit 0
''')
        helper=script("prereqs",'''printf 'helper %s\\n' "$*" >> "$MOCK_LOG"
exit 0
''')
        env|={"CKA_WORKDIR":str(tmp/"work"),"CKA_PREREQS":helper,"PATH":f"{bin}:{os.environ['PATH']}","MOCK_LOG":str(tmp/"calls")}
        for i in ids:
            (tmp/"calls").write_text("")
            subprocess.run([str(cli),"prepare",i],env=env,check=True,stdout=subprocess.DEVNULL)
            calls=(tmp/"calls").read_text()
            assert f"helper preflight {i}" in calls and f"helper prepare {i}" in calls
            assert ("apply -f" in calls)==(i in fixture_ids),(i,calls)
            assert (tmp/f"work/{i}/.ready").is_file()
            assert subprocess.run([str(cli),"prepare",i],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode
            subprocess.run([str(cli),"cleanup",i],env=env,check=True,stdout=subprocess.DEVNULL)
            assert not (tmp/f"work/{i}/.cluster-uid").exists()
            assert (tmp/f"work/{i}/files").is_dir()
print("PASS: all 34 exercises and all 10 Hard; fixture metadata, YAML label types, bash/Python syntax, and mocked prepare/cleanup for every exercise.")
