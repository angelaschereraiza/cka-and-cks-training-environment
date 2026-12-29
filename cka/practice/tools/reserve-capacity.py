#!/usr/bin/env python3
"""Reserve real CPU capacity without changing worker configuration."""
from decimal import Decimal
import json,subprocess
def k(*args): return subprocess.check_output(["kubectl",*args],text=True)
def obj(*args): return json.loads(k(*args,"-o","json"))
def cpu(v):
    s=str(v); factors={"n":Decimal("0.000001"),"u":Decimal("0.001"),"m":Decimal(1)}
    return Decimal(s[:-1])*factors[s[-1]] if s[-1] in factors else Decimal(s)*1000
def req(c): return cpu(c.get("resources",{}).get("requests",{}).get("cpu","0"))
def total(p):
    s=p["spec"]
    regular=sum(map(req,s.get("containers",[])),Decimal(0))
    side=Decimal(0); peak=Decimal(0)
    for c in s.get("initContainers",[]):
        if c.get("restartPolicy")=="Always": side+=req(c); peak=max(peak,side)
        else: peak=max(peak,side+req(c))
    return max(regular+side,peak)+cpu(s.get("overhead",{}).get("cpu","0"))
pods=obj("get","pods","-A")["items"]
nodes=obj("get","nodes")["items"]
items=[]
for node in nodes:
    name=node["metadata"]["name"]
    if name not in ("k8s-worker-1","k8s-worker-2"): continue
    assert not node["spec"].get("unschedulable"),f"{name} is cordoned"
    used=sum((total(p) for p in pods if p["spec"].get("nodeName")==name and p.get("status",{}).get("phase") not in ("Succeeded","Failed")),Decimal(0))
    free=cpu(node["status"]["allocatable"]["cpu"])-used
    assert free>=450,f"Insufficient capacity for controlled reservation on {name}: {free}m"
    value=int(free-400)
    items.append({"apiVersion":"v1","kind":"Pod","metadata":{"name":"capacity-"+name,"namespace":"exercise-23-capacity"},"spec":{"nodeName":name,"containers":[{"name":"reservation","image":"registry.k8s.io/pause:3.10","resources":{"requests":{"cpu":f"{value}m","memory":"16Mi"}}}]}})
assert len(items)==2
items.insert(0,{"apiVersion":"v1","kind":"Namespace","metadata":{"name":"exercise-23-capacity","labels":{"cka-training/lab":"23"}}})
subprocess.run(["kubectl","create","-f","-"],input=json.dumps({"apiVersion":"v1","kind":"List","items":items}),text=True,check=True)
subprocess.run(["kubectl","-n","exercise-23-capacity","wait","--for=condition=Ready","pod","--all","--timeout=180s"],check=True)
