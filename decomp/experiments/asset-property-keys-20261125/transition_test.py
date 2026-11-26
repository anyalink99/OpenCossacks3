"""Replay the preceding TX64 and property/layout checks on authenticated views."""
import importlib.util
import json
import sys
from unittest.mock import patch
import physical as source_keys


def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    read=source_keys.read
    current=json.loads(read(source_keys.REC+"project.json"))
    prior=source_keys.prior_manifest(read,current)
    for layer in (
        "linker-alignment-fill-4-20261126", "pascal-operand-relocations-4-20261126",
        "linker-alignment-fill-3-20261125", "pascal-operand-relocations-3-20261125",
    ):
        adapter = load("_asset_predecessor", source_keys.HERE.parent / layer / "physical.py")
        prior = adapter.prior_manifest(read, prior)
    frozen=json.dumps(prior,separators=(",",":")).encode()
    reader=lambda path: frozen if path==source_keys.REC+"project.json" else read(path)
    base=source_keys.HERE.parent/"tx64-registry-storage-20261125"
    registry=load("_asset_tx64",base/"registry.py")
    physical=load("_asset_tx64_physical",base/"physical.py")
    with patch.dict(sys.modules,{"registry":registry,"physical":physical}):
        verify=load("_asset_tx64_verify",base/"verify.py")
        chain=load("_asset_tx64_transition",base/"transition_test.py")
    with patch.object(registry,"read",side_effect=reader):
        verify.main(False)
        chain.main()
    print("Replayed TX64, published properties and compiler layout under the source-key overlay.")


if __name__=="__main__":
    main()
