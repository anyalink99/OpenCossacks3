"""Run both accepted historical poison checks and verify every new source-owned byte."""
import importlib.util
import json
import shutil
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
from data_transition import CODE, HEADER, SLOTS, COMBINED, EXPORTS, owners_by_package, HERE, OPERANDS, ROOT, VMT, base_view, first_view, module, pins, read, transition

HISTORICAL = HERE.parent/"combined-publication-20261122"
sys.path.insert(0,str(HISTORICAL))
historical = module(HISTORICAL.name,"test_transition.py")
sys.path.insert(0,str(ROOT/"tools"))
from project_manifest import encode


def replay_first(manifest):
    old = module(VMT,"verify.py")
    previous = old.REC
    with tempfile.TemporaryDirectory() as tmp:
        stage = Path(tmp)
        for relative in (old.ASM,"build/cossacks.exe","tools/nasm.exe"):
            dest = stage/relative
            dest.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(previous/relative,dest)
        (stage/"project.json").write_bytes(encode(manifest))
        with patch.object(old,"REC",stage),patch.dict(sys.modules,{"physical":module(VMT,"physical.py")}):
            old.main(False,False)


class SourceData(unittest.TestCase):
    def test_all_source_data(self):
        pins()
        current = historical.load(ROOT/"decomp/recovered")
        original = base_view(current)
        transition(original,current)
        with self.assertRaises(ValueError):
            transition(original,dict(current,chunks=current["chunks"][:-1]))
        # Run the unmodified 2,879-byte historical challenge on its exact certified producer set.
        with patch.object(historical,"load",return_value=original):
            historical.CombinedDataTransition().test_combined_template_poison()
        replay_first(first_view(current))
        for package in EXPORTS:
            subprocess.run([sys.executable,str(HERE/"replay_storage.py"),package],cwd=ROOT,check=True)
        for package, script in [(OPERANDS,"operands.py"),(COMBINED,"verify.py"),(HEADER,"verify.py"),(SLOTS,"verify.py"),(CODE,"verify.py")]:
            subprocess.run([sys.executable,str(HERE.parent/package/script)],cwd=ROOT,check=True)
        native = read("decomp/game/cossacks.exe")
        before,_ = historical.dependencies(original,native,2,False)
        after,_ = historical.dependencies(current,native,2,False)
        ownership = bytearray(len(native))
        totals = {}
        for package,owner in owners_by_package(read,current,native):
            a = owner["file_offset"]
            b = a+owner["size"]
            self.assertTrue(0<=a<b<=len(native))
            self.assertFalse(any(ownership[a:b]))
            ownership[a:b] = bytes([1])*(b-a)
            totals[package] = totals.get(package,0)+b-a
        self.assertEqual(sum(totals.values()),317872)
        self.assertFalse(any(not a and b for a,b in zip(before,after)))
        self.assertEqual(bytes(ownership),bytes(a-b for a,b in zip(before,after)))
        print(json.dumps(totals))


if __name__ == "__main__":
    unittest.main()
