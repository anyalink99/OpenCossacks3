"""Fail-closed cache invalidation, complete boundaries and Delphi ABI regressions."""
import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from address_link import LinkFailure, decode, load_pe
from delphi_abi import frame_bit_test
from graph_link import bounded_body
from recovery_gate import FailureCache, candidate_key, preflight
from test_fixed_image import fixture


class RecoveryGateTests(unittest.TestCase):
    def body(self, raw):
        code=bytes.fromhex(raw)
        index={'ranges':{'4198400':{'chunks':[{'start':0x401000,'end':0x401000+len(code)}]}}}
        return load_pe(fixture(code)),index,code

    def test_division_is_recovery_only_and_arithmetic_bytes_remain_exact(self):
        from address_link import prove_body
        pe,index,code=self.body('99f7f9c3')
        self.assertEqual(preflight(pe,index,0x401000)['status'],'supported')
        with self.assertRaisesRegex(LinkFailure,'instruction_not_supported'):
            bounded_body(pe,0x401000,0x401004)
        self.assertEqual(bounded_body(pe,0x401000,0x401004,profile='recovery')[0],code)
        self.assertEqual(prove_body(code,0x401000,pe,code,0x401000,pe,{}),[])
        with self.assertRaises(LinkFailure):
            prove_body(bytes.fromhex('99f7fbc3'),0x401000,pe,code,0x401000,pe,{})

    def test_recovery_still_rejects_unknown_jumps_absolute_calls_seh_gaps_and_cross_bounds(self):
        for raw in ('ff1500104000c3','ffe0','64a100000000c3','eb029090c3','ebffc3','90'):
            pe,index,_=self.body(raw)
            with self.subTest(raw=raw):
                self.assertEqual(preflight(pe,index,0x401000)['status'],'blocked')
        pe,index,_=self.body('c390')
        self.assertEqual(preflight(pe,index,0x401000)['reason'],'native_owned_span_has_unreachable_suffix')

    def test_index_ownership_cannot_be_replaced_by_convenient_prefix(self):
        pe,index,_=self.body('31c0c3')
        index['ranges']['4198400']['chunks'].append({'start':0x401020,'end':0x401021})
        self.assertEqual(preflight(pe,index,0x401000)['reason'],'not_one_contiguous_entry_span')
        self.assertEqual(preflight(pe,index,0x401001)['reason'],'not_one_contiguous_entry_span')

    def test_cache_invalidates_on_body_source_binding_and_backend(self):
        pe,index,_=self.body('31c0c3')
        key=lambda **kw:candidate_key(kw.get('pe',pe),index,0x401000,kw.get('source','source'),kw.get('context',{'compiler':'A','checker':'1'}),kw.get('deps',[]))
        original=key()
        variants=[key(pe=self.body('33c0c3')[0]),key(source='changed'),key(context={'compiler':'B','checker':'1'}),key(context={'compiler':'A','checker':'2'}),key(deps=[{'va':0x401100,'name':'callee'}])]
        self.assertTrue(all(k!=original for k in variants))
        with tempfile.TemporaryDirectory() as temp:
            path=Path(temp)/'cache.json';cache=FailureCache(path)
            cache.put(original,{'name':'f','va':0x401000,'status':'rejected','reason':'body_size_differs'})
            cached=FailureCache(path)
            self.assertEqual(cached.get(original)['reason'],'body_size_differs')
            self.assertIsNone(cached.get(original,retry=True))
            self.assertTrue(all(cached.get(k) is None for k in variants))
            with self.assertRaises(ValueError):
                cache.put('bad',{'status':'literal_exact','reason':'not a failure'})
            cached.discard(original)
            self.assertIsNone(FailureCache(path).get(original))

    def test_frame_template_requires_exact_calling_sequence_and_operand_width(self):
        raw='558bec8b4508f640f7040f95c05dc3'
        t=frame_bit_test(decode(bytes.fromhex(raw),0x401000))
        self.assertIn('Frame[-9]',t['body'])
        self.assertIn('cdecl',t['declaration'])
        for bad in (raw.replace('8b4508','8b450c'),raw.replace('f640f704','f740f704000000'),raw.replace('0f95c0','0f94c0'),raw[:-2]+'c20400',raw.replace('f640f704','f6400704')):
            with self.subTest(bad=bad):
                self.assertIsNone(frame_bit_test(decode(bytes.fromhex(bad),0x401000)))


class PilotCacheIntegrationTests(unittest.TestCase):
    def test_body_rejection_is_reused_but_compile_failures_are_not_cached(self):
        import ghidra_rpc_pilot as pilot
        pe=load_pe(fixture(bytes.fromhex('31c0c3')))
        index={'ranges':{'4198400':{'chunks':[{'start':0x401000,'end':0x401003}]}}}
        row={'va':0x401000,'name':'sub_00401000','group':'simple','declared_bytes':3}
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp);sub=root/'input.json'
            def source(value):
                sub.write_text(json.dumps([{'name':row['name'],'source':value}]))
            source('unit PilotUnit; interface implementation end.')
            original_read=pilot.read
            def read(p):return index if p.name=='native_ranges.json' else original_read(p)
            with patch.object(pilot,'PILOT',root),patch.object(pilot,'selection',return_value=({'pins':{},'functions':[row]},pe,{})),patch.object(pilot,'settings_for',return_value={}),patch.object(pilot,'compiler_context',return_value={}),patch.object(pilot,'read',side_effect=read),patch.object(pilot,'check_compiled',side_effect=LinkFailure('body_size_differs')),patch.object(pilot,'code_symbols',return_value={}):
                def compile_ok(*args):
                    # Diagnostic reads the MAP before finding no usable symbol.
                    directory=next(p for p in root.iterdir() if p.is_dir() and not (p/'build').exists())
                    (directory/'build').mkdir();(directory/'build/Pilot.map').write_text('')
                    return pe
                with patch.object(pilot,'compile_pascal',side_effect=compile_ok) as compiler:
                    first=pilot.evaluate_batch(sub,'first')
                    second=pilot.evaluate_batch(sub,'second')
                    self.assertEqual(first['compiled_candidates'],1)
                    self.assertEqual(second['cached_failures'],1)
                    self.assertEqual(compiler.call_count,1)
                source('unit PilotUnit; interface implementation {new source} end.')
                with patch.object(pilot,'compile_pascal',side_effect=RuntimeError('compiler unavailable')) as compiler:
                    for name in ('failure-a','failure-b'):
                        with self.assertRaisesRegex(RuntimeError,'compiler unavailable'):
                            pilot.evaluate_batch(sub,name)
                    self.assertEqual(compiler.call_count,2)
                self.assertEqual(len(FailureCache(root/'recovery-failures.json').rows),1)

    def test_preflight_and_cached_rejections_never_invoke_compiler(self):
        import ghidra_rpc_pilot as pilot
        pe=load_pe(fixture(bytes.fromhex('ffe090')))
        index={'ranges':{'4198400':{'chunks':[{'start':0x401000,'end':0x401003}]}}}
        row={'va':0x401000,'name':'sub_00401000','group':'hard','declared_bytes':3}
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp);sub=root/'input.json'
            sub.write_text(json.dumps([{'name':row['name'],'source':'unit PilotUnit; interface implementation end.'}]))
            original_read=pilot.read
            def read(p):
                return index if p.name=='native_ranges.json' else original_read(p)
            with patch.object(pilot,'PILOT',root),patch.object(pilot,'selection',return_value=({'pins':{},'functions':[row]},pe,{})),patch.object(pilot,'settings_for',return_value={}),patch.object(pilot,'compiler_context',return_value={}),patch.object(pilot,'read',side_effect=read),patch.object(pilot,'compile_pascal') as compiler:
                first=pilot.evaluate_batch(sub,'first')
                second=pilot.evaluate_batch(sub,'second')
                self.assertEqual(first['preflight_blocked'],1)
                self.assertEqual(second['cached_failures'],1)
                self.assertEqual(second['compiled_candidates'],0)
                compiler.assert_not_called()
                self.assertFalse((root/'second/Pilot.dpr').exists())


if __name__=='__main__':
    unittest.main()
