"""Negative controls for scalar-literal bindings and unchanged strict body proof."""
import sys,unittest
from pathlib import Path
OUT=Path(__file__).resolve().parent
sys.path.insert(0,str(OUT));import build
p=build.p
from address_link import LinkFailure,prove_body
class EvidenceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.native,_,_,_=p.inputs()
        cls.data=(OUT/'pass05/build/Pilot.dll').read_bytes()
        cls.pe=p.load_pe(cls.data)
        cls.report=p.read(OUT/'pass05/report.json')
    def row(self,name):return next(r for r in self.report['functions']if r['name']==name)
    def test_literal_content_and_width(self):
        r=self.row('UpdateCameraMovement');compiled=p.image_bytes(self.pe,r['compiled_va'],r['compiled_bytes']);original=p.image_bytes(self.native,r['va'],r['native_bytes'])
        bindings,proofs=build.literal_bindings(self.pe,self.native,(compiled,r['compiled_va']),(original,r['va']))
        self.assertEqual(proofs,r['literal_proofs']);self.assertEqual(len(bindings),len(proofs))
        self.assertIn(10,{x['size']for x in proofs})
    def test_corrupted_literal_rejected(self):
        r=self.row('UpdateCameraMovement');literal=next(x for x in r['literal_proofs']if x['size']==10)
        data=bytearray(self.data);offset=self.pe.get_offset_from_rva(literal['compiled']-self.pe.OPTIONAL_HEADER.ImageBase);data[offset]^=1
        corrupt=p.load_pe(bytes(data));code=p.image_bytes(corrupt,r['compiled_va'],r['compiled_bytes']);original=p.image_bytes(self.native,r['va'],r['native_bytes'])
        with self.assertRaises(LinkFailure):build.literal_bindings(corrupt,self.native,(code,r['compiled_va']),(original,r['va']))
    def test_nonaddress_instruction_rejected(self):
        r=self.row('BoundDestination');code=bytearray(p.image_bytes(self.pe,r['compiled_va'],r['compiled_bytes']))
        self.assertEqual(code[1],0x56);code[1]=0x57
        bindings={int(k):v for k,v in self.report['bindings'].items()}
        with self.assertRaises(LinkFailure):prove_body(bytes(code),r['compiled_va'],self.pe,p.image_bytes(self.native,r['va'],r['native_bytes']),r['va'],self.native,bindings)
    def test_wrong_callee_binding_rejected(self):
        r=self.row('NormalizeRelative');bindings={int(k):v for k,v in self.report['bindings'].items()}
        called=next(k for k,v in bindings.items()if v==0x4a2338);bindings[called]=0x4a2504
        with self.assertRaises(LinkFailure):prove_body(p.image_bytes(self.pe,r['compiled_va'],r['compiled_bytes']),r['compiled_va'],self.pe,p.image_bytes(self.native,r['va'],r['native_bytes']),r['va'],self.native,bindings)
if __name__=='__main__':unittest.main()
