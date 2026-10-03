"""Fast independent regression tests for evidence acceptance gates."""
import struct
import unittest
from rtl_catalog import cfg, map_symbols
from media_ranges import records
from progress import recovered, union_size
from seh_supplement import finally_tail


class RecoveryEvidenceTests(unittest.TestCase):
    def test_finally_tail_requires_registration_relocations_and_exact_runtime(self):
        start, end, runtime = 0x1000, 0x101f, 0x9000
        prefix = bytes.fromhex('558bec33c05568')+struct.pack('<I',end)+bytes.fromhex('64ff30648920')
        prefix += bytes.fromhex('33c05a595964891068')+struct.pack('<I',end+7)+bytes.fromhex('c3')
        tail = bytes.fromhex('e9')+struct.pack('<i',runtime-(end+5))+bytes.fromhex('ebf8595dc3')
        data = prefix+tail
        relocations = {start+7,start+26}
        result = finally_tail(data,start,end,runtime,relocations)
        self.assertEqual(result['end'],end+10)
        self.assertIsNone(finally_tail(data,start,end,runtime,set()))
        self.assertIsNone(finally_tail(data,start,end,runtime,{start+7}))
        self.assertIsNone(finally_tail(data,start,end,runtime+1,relocations))
        self.assertIsNone(finally_tail(data[:end-start],start,end,runtime,relocations))
        self.assertIsNone(finally_tail(prefix+tail[:6]+bytes.fromhex('f7')+tail[7:],start,end,runtime,relocations))
        self.assertIsNone(finally_tail(data[:-3]+bytes.fromhex('9090c3'),start,end,runtime,relocations))

    def test_byte_union_does_not_double_count_shared_code(self):
        self.assertEqual(union_size([(1,5),(3,8),(8,10),(20,21)]),10)
        with self.assertRaises(ValueError):
            union_size([(2,1)])

    def test_progress_counts_only_exact_comparisons(self):
        evidence, rows = recovered({'scope':'all_recovered_bodies','functions':[
            {'address':1,'comparison':{'exact':True,'original_bytes':4,'raw_equal':3}},
            {'address':2,'comparison':{'exact':False,'original_bytes':100,'raw_equal':100}}]})
        self.assertEqual(evidence['exact_bodies'],1)
        self.assertEqual(evidence['exact_native_bytes'],4)
        self.assertEqual(len(rows),1)
        with self.assertRaises(ValueError):
            recovered({'scope':'selected_bodies','functions':[]})

    def test_pure_complete_cfg(self):
        code = bytes.fromhex('8b500485d274048b4204c331c0c3')
        self.assertEqual(cfg(code,0x401000,[(0x400000,0x500000)]),(True,[]))

    def test_calls_are_not_library_proof(self):
        complete, refs = cfg(bytes.fromhex('e800000000c3'),0x401000,[(0x400000,0x500000)])
        self.assertTrue(complete)
        self.assertIn('call requires identity proof',refs)

    def test_absolute_storage_requires_proof(self):
        complete, refs = cfg(bytes.fromhex('a100004800c3'),0x401000,[(0x400000,0x500000)])
        self.assertTrue(complete)
        self.assertIn('absolute memory operand',refs)

    def test_external_branch_and_dead_suffix_rejected(self):
        self.assertFalse(cfg(bytes.fromhex('eb7fc3'),0x401000,[])[0])
        self.assertFalse(cfg(bytes.fromhex('c390'),0x401000,[])[0])

    def test_joliet_and_path_safety(self):
        def row(name):
            encoded = name.encode('utf-16-be')
            data = bytearray(33+len(encoded))
            data[0],data[32] = len(data),len(encoded)
            struct.pack_into('<I',data,2,7)
            struct.pack_into('<I',data,10,11)
            data[33:] = encoded
            return data
        self.assertEqual(list(records(row('LongFilename.dcu'),'utf-16-be')),[('LongFilename.dcu',7,11,False)])
        with self.assertRaises(ValueError):
            list(records(row('../escape'),'utf-16-be'))


if __name__ == '__main__':
    unittest.main()
