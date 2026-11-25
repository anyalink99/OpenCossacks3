"""Replay both preceding data verifiers using the chunk rows each installed."""
import json
import sys
from unittest.mock import patch

import registry as tx


def view_reader(reader, manifest):
    view=json.dumps(manifest,separators=(",",":")).encode()
    return lambda path: view if path==tx.REC+"project.json" else reader(path)


def main():
    current=json.loads(tx.read(tx.REC+"project.json"))
    prior=tx.prior_manifest(tx.read,current)
    prop=tx.HERE.parent/"published-property-bindings-20261125"
    pp=tx.load_module("_property_parent",prop/"producer.py")
    phy=tx.load_module("_property_parent_physical",prop/"physical.py")
    with patch.dict(sys.modules,{"producer":pp,"physical":phy}):
        check=tx.load_module("_property_parent_verify",prop/"verify.py")
    historical=view_reader(tx.read,prior)
    with patch.object(pp,"read",side_effect=historical):
        check.main(False)
    layout=pp.prior_manifest(tx.read,prior)
    folder=tx.HERE.parent/"compiler-layout-residual-20261125"
    lp=tx.load_module("_layout_parent",folder/"producer.py")
    with patch.dict(sys.modules,{"producer":lp}):
        check=tx.load_module("_layout_parent_verify",folder/"verify.py")
    with patch.object(check,"read",side_effect=view_reader(tx.read,layout)):
        check.main(None)
    print("Replayed both predecessor verifiers against their authenticated chunk rows.")


if __name__=="__main__":
    main()
