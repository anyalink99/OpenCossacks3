"""Replay the compiler-layout proof on the authenticated predecessor in this tree."""
from pathlib import Path
import importlib.util
import json
import sys
from unittest.mock import patch

import physical

p = physical.producer
PARENT = p.HERE.parent/"compiler-layout-residual-20261125"


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    current = json.loads(p.read(p.REC+"project.json"))
    prior = p.prior_manifest(p.read, current)
    with patch.dict(sys.modules, {"producer":load("_compiler_layout_parent", PARENT/"producer.py")}):
        parent = load("_compiler_layout_verify", PARENT/"verify.py")
    frozen = json.dumps(prior,separators=(",",":")).encode()
    def historical(path):
        return frozen if path == p.REC+"project.json" else p.read(path)
    with patch.object(parent,"read",side_effect=historical):
        parent.main(None)
    print("Verified the previous 8,615-byte layout in the same checkout.")


if __name__ == "__main__":
    main()
