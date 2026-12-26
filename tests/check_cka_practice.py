#!/usr/bin/env python3
"""Offline catalog/fixture validation. Requires Python 3 and PyYAML."""
import json
from pathlib import Path
import subprocess
import tempfile
import os
import yaml

repo = Path(__file__).resolve().parents[1]
practice = repo / "cka" / "practice"
labs = json.loads((practice / "catalog.json").read_text())
expected_hard = {"09", "11", "23", "25", "26", "27", "28", "29", "30", "31"}
assert [lab["id"] for lab in labs] == [f"{i:02}" for i in range(1, 35)]
assert {lab["id"] for lab in labs if lab["difficulty"] == "Hard"} == expected_hard
assert len((practice / "catalog.tsv").read_text().splitlines()) == 34
for lab, line in zip(labs, (practice / "catalog.tsv").read_text().splitlines()):
    i = lab["id"]
    assert line.split("\t") == [
        i, lab["difficulty"], lab["mode"], ",".join(lab["namespaces"]) or "-",
        ",".join(lab["cluster_cleanup"]) or "-", lab["title"],
    ]
    task = (practice / i / "TASK.md").read_text()
    assert f"# Lab {i}:" in task and "## Evidence to submit" in task
    assert f"**Difficulty:** {lab['difficulty']}" in task
    fixture = practice / i / "fixtures.yaml"
    if not fixture.exists():
        assert lab["mode"] == "manual"
        continue
    docs = list(yaml.safe_load_all(fixture.read_text()))
    assert {d["metadata"]["name"] for d in docs if d["kind"] == "Namespace"} == set(lab["namespaces"])
    for d in docs:
        assert isinstance(d["apiVersion"], str) and d["kind"] and d["metadata"]["name"]
        metadata = d["metadata"]
        if d["kind"] == "Namespace":
            assert metadata["labels"]["cka-training/lab"] == i
        elif d["kind"] in {"PersistentVolume", "CustomResourceDefinition"}:
            assert metadata["labels"]["cka-training/lab"] == i
        else:
            assert metadata.get("namespace") in lab["namespaces"]

# Validate script parsing, CLI list/task behavior, and manual-file staging with
# an isolated environment. Kubernetes API calls are mocked, never made.
for script in [repo / "bootstrap-cluster.sh", *sorted((repo / "scripts").glob("*.sh"))]:
    subprocess.run(["bash", "-n", str(script)], check=True)
cli = repo / "scripts" / "cka-lab.sh"
env = os.environ | {"CKA_PRACTICE_ROOT": str(practice)}
listing = subprocess.check_output([str(cli), "list"], env=env, text=True)
assert len(listing.splitlines()) == 35
for i in expected_hard:
    out = subprocess.check_output([str(cli), "task", i], env=env, text=True)
    assert "**Difficulty:** Hard" in out
assert subprocess.run([str(cli), "task", "99"], env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode != 0
if os.geteuid() != 0:
    with tempfile.TemporaryDirectory() as temp:
        tmp = Path(temp)
        bin_dir = tmp / "bin"
        bin_dir.mkdir()
        kubectl = bin_dir / "kubectl"
        kubectl.write_text('#!/bin/bash\nprintf "%s\\n" "$*" >> "$MOCK_LOG"\nif [[ "$*" == *"jsonpath="* ]]; then printf 01; fi\nexit 0\n')
        kubectl.chmod(0o755)
        env |= {"CKA_WORKDIR": str(tmp / "work"), "PATH": f"{bin_dir}:{os.environ['PATH']}", "MOCK_LOG": str(tmp / "calls")}
        subprocess.run([str(cli), "prepare", "26"], env=env, check=True)
        assert (tmp / "work/26/files/crictl.yaml").is_file()
        assert not (tmp / "calls").exists(), "manual exercise unexpectedly called kubectl"
        subprocess.run([str(cli), "prepare", "01"], env=env, check=True)
        assert (tmp / "work/01/files").is_dir()
        assert "apply -f" in (tmp / "calls").read_text()
        assert subprocess.run([str(cli), "prepare", "01"], env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode != 0
        subprocess.run([str(cli), "cleanup", "01"], env=env, check=True)
        assert "delete namespace cka-01" in (tmp / "calls").read_text()
print("PASS: 34 topics, 10 Hard topics, namespace/fixture mapping, shell syntax, task output and mocked setup/cleanup.")
