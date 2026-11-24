"""Replay current semantic sources, challenge every producer, and compare the opaque-byte delta."""
import json
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch
from data_transition import HERE, ROOT, layers, predecessor, read, transition

sys.path.insert(0,str(ROOT / "tools"))
from project_manifest import load, encode
from recovery_opaque_audit import dependencies

class SourceData(unittest.TestCase):
    def test_transition(self):
        manifest = load(ROOT / "decomp/recovered")
        old = predecessor(manifest)
        transition(old,manifest)
        with self.assertRaises(ValueError):
            transition(dict(old,chunks=old["chunks"][:-1]),manifest)
        native = read("decomp/game/cossacks.exe")
        mask = bytearray(len(native))
        for name, producer, view in layers(manifest):
            for field in producer.owners(read, view, native):
                start = field["file_offset"]
                end = start + field["size"]
                self.assertFalse(any(mask[start:end]))
                mask[start:end] = bytes([1]) * (end-start)
            path = HERE.parent / name
            sys.path.insert(0,str(path))
            import importlib
            for module in ("verify","producer"):
                sys.modules.pop(module,None)
            proof = importlib.import_module("verify")
            with patch.object(proof,"read",side_effect=lambda p:encode(view) if p=="decomp/recovered/project.json" else read(p)):
                proof.main(None)
            sys.path.pop(0)
        self.assertEqual(sum(mask),121783)
        before,_ = dependencies(old,native,2,False)
        after,_ = dependencies(manifest,native,2,False)
        self.assertFalse(any(not a and b for a,b in zip(before,after)))
        self.assertEqual(mask,bytes(a-b for a,b in zip(before,after)))
        for name in ("source-rtti-property-fields-20261124","delphi-type-descriptors-20261124","inherited-virtual-slots-20261124","class-reflection-tables-20261124","game-template-bodies-SteamDispatch-20261124"):
            subprocess.run([sys.executable,str(HERE.parent/name/"verify.py")],cwd=ROOT,check=True)


    def test_zlib_extension_preserves_data(self):
        from importlib.util import spec_from_file_location,module_from_spec
        from types import SimpleNamespace
        from mixed_extension import AFFECTED, historic_reader
        path=HERE.parent/"native-index-audit-20261116"/"physical"/"inventory.py"
        spec=spec_from_file_location("inventory_storage",path)
        inv=module_from_spec(spec);spec.loader.exec_module(inv)
        manifest=load(ROOT/"decomp/recovered")
        native=read("decomp/game/cossacks.exe")
        rows=[]
        found=set()
        for name,adapter in inv.storage_adapters(manifest,read):
            if name not in AFFECTED:
                continue
            members=list(adapter.owners(historic_reader(read),manifest,native))
            self.assertTrue(members)
            found.add(name)
            for obj in members:
                a=obj["file_offset"]
                rows.append(SimpleNamespace(offset=a,payload=native[a:a+obj["size"]]))
        self.assertEqual(found,AFFECTED)
        affected=[]
        for c in manifest["chunks"]:
            a=c["file_offset"];b=a+c["size"]
            if any(f.offset<b and f.offset+len(f.payload)>a for f in rows):
                affected.append((None,c,None,read("decomp/recovered/"+c["source"])))
        directory=HERE.parent/"composed-delphi-rtti-20261124"
        sys.path.insert(0,str(directory))
        for key in ("verify","producer"):
            sys.modules.pop(key,None)
        try:
            from verify import challenge
            challenge(native,affected,rows)
        finally:
            sys.path.pop(0)
        print("Replayed",len(rows),"historical data owners through",len(affected),"live chunks.")

if __name__=="__main__":
    unittest.main()
