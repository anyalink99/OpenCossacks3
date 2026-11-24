"""Run a frozen data producer's verifier with its certified chunk rows in a temporary project."""
from pathlib import Path
import json
import os
import shutil
import sys
import tempfile
from unittest.mock import patch
from data_transition import CODE, EXPORTS, HERE, ROOT, module, read

sys.path.insert(0,str(ROOT/"tools"))
from project_manifest import encode


def main(package):
    if package not in EXPORTS: raise ValueError("Unknown export/storage producer")
    destination=HERE.parent/package
    sys.path.insert(0,str(destination))
    verifier=module(package,"verify.py")
    manifest=json.loads(read("decomp/recovered/project.json"))
    previous=module(CODE,"physical.py").prior_manifest(read,manifest)
    source=ROOT/"decomp/recovered"
    with tempfile.TemporaryDirectory() as tmp:
        project=Path(tmp)
        (project/"project.json").write_bytes(encode(previous))
        paths=[Path(c["source"]) for c in previous["chunks"]]
        report=json.loads((destination/"proof.json").read_bytes())
        paths += [Path(pair[version]["source"]) for pair in report["chunks"] for version in ("old","new")]
        paths += [Path("tools/nasm.exe"),Path("opaque.bin")]
        for relative in set(paths):
            dest=project/relative;dest.parent.mkdir(parents=True,exist_ok=True)
            try:os.link(source/relative,dest)
            except OSError:shutil.copyfile(source/relative,dest)
        with patch.object(verifier,"PROJECT",project),patch.object(sys,"argv",[str(destination/"verify.py")]):
            verifier.main()


if __name__=="__main__":main(sys.argv[1])
