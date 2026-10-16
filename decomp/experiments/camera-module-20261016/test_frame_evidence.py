"""Negative controls for the final camera source proofs and coverage boundary."""
import json,sys,unittest
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from graph_link import bounded_body,code_symbols
from address_link import prove_body,LinkFailure

class FrameEvidence(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.report=p.read(OUT/'frame29/report.json')
        cls.pe=p.load_pe((OUT/'frame29/build/Pilot.dll').read_bytes())
        cls.native,cls.index,_,_=p.inputs()
        cls.symbols={s['name']:s for s in code_symbols((OUT/'frame29/build/Pilot.map').read_text(encoding='utf-8'),cls.pe,'CameraFrame',allow_methods=True).values()}
        cls.bindings={int(k):v for k,v in cls.report['bindings'].items()}
    def body(self,name):
        row=next(r for r in self.report['functions']if r['name']==name);symbol=self.symbols[name]
        code,_=bounded_body(self.pe,symbol['va'],symbol['upper_bound'],profile='recovery')
        return row,code
    def proof(self,row,code,bindings=None):
        return prove_body(code,row['compiled_va'],self.pe,p.image_bytes(self.native,row['va'],row['native_bytes']),row['va'],self.native,self.bindings if bindings is None else bindings)
    def test_register_mutation_rejects(self):
        row,code=self.body('RebuildVisibleBounds');changed=bytearray(code);changed[0]=0x56
        with self.assertRaises(LinkFailure):self.proof(row,bytes(changed))
    def test_x87_operation_mutation_rejects(self):
        row,code=self.body('UpdateElastic');instruction=next(i for i in p.decode(code,row['compiled_va'])if i.mnemonic=='fadd'and len(i.bytes)>1)
        changed=bytearray(code);changed[instruction.address-row['compiled_va']+1]^=8
        with self.assertRaises(LinkFailure):self.proof(row,bytes(changed))
    def test_wrong_callee_identity_rejects(self):
        row,code=self.body('TCameraFrameView.ComputeBoundedTarget');bindings=dict(self.bindings)
        target=next(k for k,v in bindings.items()if v==0x4a9d98);bindings[target]+=1
        with self.assertRaises(LinkFailure):self.proof(row,code,bindings)
    def test_partial_body_rejects(self):
        row,code=self.body('UpdateOtherMovement')
        with self.assertRaises(LinkFailure):self.proof(row,code[:-1])
    def test_callback_earns_no_index_credit(self):
        row,_=self.body('ProgressCamera');self.assertEqual(row['indexed_bytes'],0)
        self.assertNotIn(str(row['va']),self.index['ranges'])
        final=p.read(OUT/'coverage-final.json');self.assertEqual(final['source']['indexed_bytes'],44982)
        self.assertEqual(final['source']['outside_index_bytes'],694)
        self.assertTrue(final['threshold_1_5_met_exact'])

if __name__=='__main__':unittest.main()
