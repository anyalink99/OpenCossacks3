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

if __name__=="__main__":
    unittest.main()
