import struct,sys,unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2];sys.path.insert(0,str(ROOT/'toolchain/c3'))
from address_link import LinkFailure,prove_body
from graph_link import bounded_body
from test_address_link import FakePE
from constructor_bounds import constructor_body
START=0x401000;HELPERS=(0x404000,0x404100)
def specimen():
 b=bytearray(bytes.fromhex('84d2740883c4f0e80000000088480484d2740fe800000000648f050000000083c40cc3'))
 for offset,target in ((7,HELPERS[0]),(19,HELPERS[1])):struct.pack_into('<i',b,offset+1,target-(START+offset+5))
 return bytes(b)
def bounds(code):return constructor_body(FakePE(constants={START:code}),START,START+len(code),HELPERS)
class ConstructorBoundsTests(unittest.TestCase):
 def test_exact_constructor_and_unchanged_default_profiles(self):
  code=specimen();self.assertEqual(bounds(code)[0],code)
  for profile in ('graph','recovery'):
   with self.subTest(profile=profile),self.assertRaises(LinkFailure):bounded_body(FakePE(constants={START:code}),START,START+len(code),profile=profile)
 def test_segment_unlink_and_stack_mutations_rejected(self):
  code=specimen()
  for off,new in ((24,0x65),(27,4),(33,0x10),(18,0x0e),(2,0x75),(7,0x90)):
   b=bytearray(code);b[off]=new
   with self.subTest(offset=off),self.assertRaises(LinkFailure):bounds(bytes(b))
 def test_runtime_identity_is_required(self):
  for offset in (8,20):
   b=bytearray(specimen());b[offset]^=1
   with self.subTest(offset=offset),self.assertRaises(LinkFailure):bounds(bytes(b))
 def test_map_cannot_truncate_the_frame(self):
  for cut in (1,2,10):
   with self.subTest(cut=cut),self.assertRaises(LinkFailure):bounds(specimen()[:-cut])
 def test_scalar_and_register_bytes_are_still_proved(self):
  original=specimen();changed=bytearray(original);changed[14]=0x08
  bounds(bytes(changed))
  with self.assertRaisesRegex(LinkFailure,'non_address_bytes_differ'):
   prove_body(original,START,FakePE(),bytes(changed),START,FakePE(),{a:a for a in HELPERS})
if __name__=='__main__':unittest.main()
