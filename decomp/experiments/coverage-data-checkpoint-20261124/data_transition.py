"""The explicitly supported semantic-data replacements in this publication."""
from pathlib import Path
import hashlib
import importlib.util
import json
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
VMT = "vmt-relocation-records-20261124"
OPERANDS = "pascal-operand-relocations-20261124"
COMBINED = "composed-relocations-20261124"
EXPORTS = ("steamwrap-export-storage-20261124","opengl-loader-export-storage-20261124","installed-ansi-literals-20261124")
CODE = "composed-vmt-storage-20261124"
HEADER = "source-vmt-header-fields-20261124"
SLOTS = "source-vmt-slots-20261124"
BASELINE = "54db5303ba1eea8741ab8393cb7b8e1f30484998e628ffc6cdcf81dc39e91197"

def read(name):
    return (ROOT/name).read_bytes()

def require(condition, message):
    if not condition:
        raise ValueError(message)

def module(package, script):
    path = HERE.parent/package/script
    spec = importlib.util.spec_from_file_location(package.replace("-", "_")+"_"+path.stem, path)
    obj = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(obj)
    return obj

def first_view(manifest):
    result = module(CODE,'physical.py').prior_manifest(read,manifest)
    for package in reversed(EXPORTS):
        result = module(package,"physical.py").prior_manifest(read,result)
    model = module(COMBINED,"composition.py")
    return model.restore_first(read,result)

def base_view(manifest):
    result = first_view(manifest)
    vmt = json.loads(read(f"decomp/experiments/{VMT}/proof.json"))["chunk"]
    require(result["chunks"][-1] == vmt, "Missing or moved initial VMT producer")
    chunks = result["chunks"][:-1]
    serialized = json.dumps(chunks, sort_keys=True, separators=(",", ":")).encode()
    require(hashlib.sha256(serialized).hexdigest() == BASELINE, "Unreviewed additional producers")
    return dict(result, chunks=chunks)

def transition(previous, current):
    before = base_view(current)
    require(before["chunks"] == previous["chunks"], "Prior data producer set differs")

def pins():
    inputs = json.loads((HERE/"inputs-sha256.json").read_bytes())
    for name, expected in inputs.items():
        tracked = subprocess.check_output(["git", "cat-file", "blob", "HEAD:"+name],cwd=ROOT)
        working = read(name)
        matches = tracked == working
        if name == "derived/cossacks_idr.map":
            matches = tracked.replace(b"\r\n",b"\n") == working.replace(b"\r\n",b"\n")
        require(hashlib.sha256(tracked).hexdigest()==expected and matches, "Pinned source changed: "+name)

def owners_by_package(reader, manifest, native):
    storage = module(CODE, "physical.py")
    prior = storage.prior_manifest(reader,manifest)
    for package in (*EXPORTS, COMBINED, CODE):
        adapter = storage if package==CODE else module(package, "physical.py")
        view = manifest if package==CODE else prior
        for item in adapter.owners(reader,view,native):
            source = item["evidence"].split("/")[2]
            yield source,item
