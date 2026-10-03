"""Actual isolated x86 tests, skipped if the Windows helper is not built."""
import json
import os
from pathlib import Path
import struct
import subprocess
import tempfile
import unittest

from fixed_image import ROOT


class NativeWorkerTests(unittest.TestCase):
    def setUp(self):
        self.worker=ROOT/'.local/behavior-worker/behavior_worker.exe'
        if os.name!='nt' or not self.worker.exists():
            self.skipTest('Build x86 behavior worker first on Windows')
        self.temp=tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)

    def compare(self,left,right,memory=16,pointer=False,fixups=()):
        payload=bytearray(struct.pack('<III',0x50423344,1,64))
        payload.extend(struct.pack('<IIIIII',0x401000,len(left),len(right),memory,int(pointer),len(fixups)))
        for offset,target in fixups:
            payload.extend(struct.pack('<II',offset,target))
        payload.extend(left+right)
        path=Path(self.temp.name)/'plan.bin'
        path.write_bytes(payload)
        process=subprocess.run([str(self.worker),str(path)],capture_output=True,text=True,timeout=10)
        self.assertEqual(process.returncode,0,process.stderr)
        result=json.loads(process.stdout)
        self.assertTrue(result['input_complete'])
        return result['rows'][0]

    def test_equal_scalar_and_memory_bodies(self):
        for code,pointer in ((bytes.fromhex('83c003c3'),False),(bytes.fromhex('895008c3'),True)):
            result=self.compare(code,code,pointer=pointer)
            self.assertTrue(result['equal'])
            self.assertEqual(result['completed_cases'],64)

    def test_register_and_memory_counterexamples(self):
        result=self.compare(bytes.fromhex('b801000000c3'),bytes.fromhex('b802000000c3'))
        self.assertFalse(result['equal'])
        self.assertEqual(result['reason_code'],3)
        result=self.compare(bytes.fromhex('895008c3'),bytes.fromhex('89500cc3'),pointer=True)
        self.assertFalse(result['equal'])
        self.assertEqual(result['reason_code'],2)

    def test_equal_pointer_chain_uses_owned_graph(self):
        code=bytes.fromhex('8b40048b400cc3')
        result=self.compare(code,code,memory=32,pointer=True,fixups=[(4,16)])
        self.assertTrue(result['equal'])
        self.assertEqual(result['completed_cases'],64)

    def test_faults_are_not_reported_as_equal(self):
        # No game code: a controlled null dereference in the isolated helper.
        code=bytes.fromhex('31c08b00c3')
        result=self.compare(code,code)
        self.assertFalse(result['equal'])
        self.assertEqual(result['reason_code'],1)

    def test_malformed_fixup_range_fails_before_execution(self):
        path=Path(self.temp.name)/'bad.bin'
        payload=struct.pack('<III',0x50423344,1,8)+struct.pack('<IIIIII',0x401000,1,1,16,1,1)
        path.write_bytes(payload+struct.pack('<II',15,16)+b'\xc3\xc3')
        result=subprocess.run([str(self.worker),str(path)],capture_output=True,timeout=10)
        self.assertNotEqual(result.returncode,0)


if __name__=='__main__':
    unittest.main()
