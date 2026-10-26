"""Counted D7 record copies remain exact-only and encoding constrained."""
import unittest
from address_link import LinkFailure,prove_body
from graph_link import bounded_body
from test_address_link import FakePE

class RecoveryRecordCopyTests(unittest.TestCase):
 def test_exact_counted_record_copy_is_recovery_only(self):
  code=bytes.fromhex('b910000000f3a5c3');pe=FakePE(constants={0x401000:code})
  self.assertEqual(bounded_body(pe,0x401000,0x401000+len(code),profile='recovery')[0],code)
  self.assertEqual(prove_body(code,0x401000,pe,code,0x402000,FakePE(),{}),[])
  with self.assertRaises(LinkFailure):bounded_body(pe,0x401000,0x401000+len(code))
  changed=bytes.fromhex('b90f000000f3a5c3')
  with self.assertRaisesRegex(LinkFailure,'non_address_bytes_differ'):
   prove_body(code,0x401000,pe,changed,0x402000,FakePE(),{})
 def test_other_copy_encodings_are_not_admitted(self):
  for raw in ('f2a5c3','64f3a5c3','65f3a5c3','67f3a5c3','66f3a5c3','f3a4c3','f20f1000c3'):
   code=bytes.fromhex(raw);pe=FakePE(constants={0x401000:code})
   with self.subTest(raw=raw),self.assertRaises(LinkFailure):
    bounded_body(pe,0x401000,0x401000+len(code),profile='recovery')
if __name__=='__main__':unittest.main()
