"""Fail-closed control-flow placement and edited-runtime provenance tests."""
import json
import os
from pathlib import Path
import struct
import subprocess
import tempfile
import unittest
from unittest.mock import patch

from address_link import LinkFailure, decode, image_bytes, load_pe, sha
from graph_link import (bounded_body, code_symbols, collect_graph, place_graph,
                        relocate_body, setter_adapter, setter_contract, verify_placement)
from fixed_image import ROOT
from out_of_line import place_leaf
from runtime_verify import deployment_image, verify_edited_image
from test_fixed_image import fixture


class GraphTests(unittest.TestCase):
    def pe(self, code):
        return load_pe(fixture(code))

    def test_cfg_walks_both_returns_not_just_first_ret(self):
        code=bytes.fromhex('85c0740483c001c383c002c3')
        result,fields=bounded_body(self.pe(code),0x401000,0x40100c)
        self.assertEqual(result,code)
        self.assertEqual(len(fields),1)
        body={'va':0x401000,'code':result,'fields':fields}
        relocated,patches=relocate_body(body,0x900000,{})
        self.assertEqual(relocated,code)
        self.assertEqual(patches[0]['placed_target'],0x900008)

    def test_loop_is_closed_and_relocates_without_changing_offsets(self):
        code=bytes.fromhex('ba0400000035df9b57134a75f8c3')
        result,fields=bounded_body(self.pe(code),0x401000,0x40100e)
        self.assertEqual(result,code)
        self.assertEqual(fields[0].target,0x401005)
        self.assertEqual(relocate_body({'va':0x401000,'code':code,'fields':fields},0x900000,{})[0],code)

    def test_call_dependency_is_owned_and_transitively_included(self):
        code=bytes.fromhex('e80b000000c3')+b'\x90'*10+bytes.fromhex('83c001c3')
        symbols={0x401000:{'name':'Root','va':0x401000,'upper_bound':0x401010},
                 0x401010:{'name':'Helper','va':0x401010,'upper_bound':0x401014}}
        bodies=collect_graph(self.pe(code),symbols,[0x401000])
        self.assertEqual(set(bodies),set(symbols))
        relocated,patches=relocate_body(bodies[0x401000],0x900000,{0x401010:0x900080})
        self.assertEqual(0x900005+struct.unpack_from('<i',relocated,1)[0],0x900080)
        self.assertEqual(patches[0]['placed_target'],0x900080)

    def test_recursive_call_does_not_require_infinite_graph_discovery(self):
        code=bytes.fromhex('e8fbffffffc3')
        bodies=collect_graph(self.pe(code),{0x401000:{'name':'Root','va':0x401000,'upper_bound':0x401006}},[0x401000])
        self.assertEqual(len(bodies),1)

    def test_map_bounds_belong_to_unit_and_exclude_its_initializer(self):
        # The MAP parser expects the Delphi DATA segment too.
        from test_address_link import FakePE
        pe=FakePE()
        class Section:
            def __init__(self,name,va,flags):
                self.Name=name
                self.VirtualAddress=va
                self.Characteristics=flags
        pe.sections=[Section(b'CODE',0x1000,0x20),Section(b'DATA',0x2000,0xc0000040)]
        text='''
 0001:00000000 00000020 C=CODE S=.text M=C3NativePrimitives
 0001:00000020 00000008 C=CODE S=.text M=OtherUnit
 0001:00000000 Helper
 0001:00000010 Root
 0001:0000001C C3NativePrimitives
 0001:00000020 OtherFunction
'''
        symbols=code_symbols(text,pe,'C3NativePrimitives')
        self.assertEqual(set(symbols),{0x401000,0x401010})
        self.assertEqual(symbols[0x401000]['upper_bound'],0x401010)
        self.assertEqual(symbols[0x401010]['upper_bound'],0x40101c)
        methods=text.replace('0001:00000010 Root','0001:00000010 TCamera.Capture')
        self.assertEqual(set(code_symbols(methods,pe,'C3NativePrimitives')),{0x401000})
        enabled=code_symbols(methods,pe,'C3NativePrimitives',allow_methods=True)
        self.assertEqual(enabled[0x401010]['name'],'TCamera.Capture')
        self.assertEqual(enabled[0x401010]['upper_bound'],0x40101c)

    def test_actual_windows_mapping_executes_shared_loop_graph(self):
        worker=ROOT/'.local/behavior-worker/pe_leaf_worker.exe'
        if os.name!='nt' or not worker.exists():
            self.skipTest('Build current x86 PE worker first')
        original=fixture(bytes.fromhex('b801000000c3'))[:1024]
        index={'ranges':{str(0x401000):{'chunks':[{'start':0x401000,'end':0x401006}]}}}
        row={'name':'Root','va':0x401000,'size':6,'compiled_va':0x500000,
             'file_offset':512,'baseline_sha256':sha(original[512:518])}
        from address_link import Field
        bodies={0x500000:{'name':'Root','va':0x500000,'code':bytes.fromhex('e8fb000000c3'),
                          'fields':[Field(1,4,'relative_branch',0x500100,True)]}}
        loop=bytes.fromhex('ba0400000035df9b57134a75f8c3')
        bodies[0x500100]={'name':'Helper','va':0x500100,'code':loop,
                         'fields':[Field(12,1,'relative_branch',0x500105,True)]}
        image,report=place_graph(original,index,[row],bodies)
        report['sha256']=sha(image)
        with tempfile.TemporaryDirectory() as temp:
            path=Path(temp)/'test.exe'
            path.write_bytes(image)
            result=verify_placement(path,report,{'Root':{'memory_size':16,'pointer_input':False,'cases':64}},worker)
            self.assertTrue(result['results'][0]['placed_graph_equal_to_relocated_compiler_graph'])

    def test_indirect_fpu_seh_and_opaque_gaps_are_rejected(self):
        failures={
            'ffd0c3':'graph_indirect_control_flow',
            'ffe0':'graph_indirect_control_flow',
            'd9e8c3':'graph_instruction_not_supported',
            '64a100000000c3':'graph_segment_or_seh_reference',
            'eb029090c3':'compiled_cfg_gap',
            'ebffc3':'compiled_cfg_gap',
        }
        for raw,reason in failures.items():
            with self.subTest(raw=raw),self.assertRaisesRegex(LinkFailure,reason):
                code=bytes.fromhex(raw)
                bounded_body(self.pe(code),0x401000,0x401000+len(code))

    def test_no_fallthrough_to_adjacent_function(self):
        with self.assertRaisesRegex(LinkFailure,'exceeds_map_bound'):
            bounded_body(self.pe(b'\x90\xc3'),0x401000,0x401001)

    def test_external_runtime_callee_is_not_silently_cloned_or_guessed(self):
        code=bytes.fromhex('e8fb0f0000c3')
        with self.assertRaisesRegex(LinkFailure,'dependency_not_owned'):
            collect_graph(self.pe(code),{0x401000:{'name':'Root','va':0x401000,'upper_bound':0x401006}},[0x401000])

    def test_known_targets_must_be_instruction_boundaries(self):
        code=bytes.fromhex('ebff')
        # Bypass the CFG producer to verify the pure relocation gate too.
        from address_link import Field
        with self.assertRaisesRegex(LinkFailure,'internal_edge_not_instruction'):
            relocate_body({'va':0x401000,'code':code,'fields':[Field(1,1,'relative_branch',0x401001,True)]},0x900000,{})

    def test_native_setter_contract_is_not_inferred_from_a_procedure_name(self):
        for code in ('895008c3','66895008c3','885008c3'):
            self.assertTrue(setter_contract(bytes.fromhex(code),0x401000)['derived_from_native_instructions'])
        for code in ('8b4008c3','89500840c3','895008c20400','8911c3','31c0c3'):
            with self.subTest(code=code),self.assertRaisesRegex(LinkFailure,'not_pure_setter'):
                setter_contract(bytes.fromhex(code),0x401000)

    def test_setter_adapter_preserves_inputs_and_calls_moved_body(self):
        code=setter_adapter(0x900000,0x900100)
        rows=decode(code,0x900000)
        self.assertEqual([(i.mnemonic,i.op_str) for i in rows[:4]],
                         [('pushfd',''),('push','eax'),('push','edx'),('push','ecx')])
        self.assertEqual(rows[4].operands[0].imm,0x900100)
        self.assertEqual([i.mnemonic for i in rows[5:]],['pop','pop','pop','popfd','ret'])

    def test_actual_setter_adapter_matches_original_after_register_clobber(self):
        worker=ROOT/'.local/behavior-worker/pe_leaf_worker.exe'
        if os.name!='nt' or not worker.exists():
            self.skipTest('Build current x86 PE worker first')
        # Use a five-byte disp32 encoding to provide a legitimate entry slot.
        native_code=bytes.fromhex('899008000000c3')
        original=fixture(native_code)[:1024]
        index={'ranges':{str(0x401000):{'chunks':[{'start':0x401000,'end':0x401007}]}}}
        row={'name':'Root','va':0x401000,'size':7,'compiled_va':0x500000,
             'file_offset':512,'baseline_sha256':sha(native_code)}
        code=bytes.fromhex('895008b803000000b90400000083c207c3')
        body={0x500000:{'name':'Root','va':0x500000,'code':code,'fields':[]}}
        image,report=place_graph(original,index,[row],body,True)
        report['sha256']=sha(image)
        with tempfile.TemporaryDirectory() as temp:
            path=Path(temp)/'test.exe'
            path.write_bytes(image)
            result=verify_placement(path,report,{'Root':{'memory_size':16,'pointer_input':True,'cases':64,'compare_original':True}},worker)
            self.assertEqual(len(result['results']),2)
            self.assertTrue(result['results'][1]['entry_thunk_equal_to_compiled_body'])
            # The same edited body WITHOUT the adapter really changes native
            # volatile outputs. A source-level procedure heading isn't proof.
            naked,_=place_graph(original,index,[row],body,False)
            naked_path=Path(temp)/'naked.exe'
            naked_path.write_bytes(naked)
            plan=Path(temp)/'original.bin'
            plan.write_bytes(struct.pack('<IIIIII',0xc3450001,0x1000,len(native_code),16,64,1)+native_code)
            process=subprocess.run([str(worker),str(naked_path),str(plan)],capture_output=True,text=True,timeout=10)
            self.assertNotEqual(process.returncode,0)
            counterexample=json.loads(process.stdout)
            self.assertFalse(counterexample['entry_thunk_equal_to_compiled_body'])
            self.assertEqual(counterexample['reason_code'],3)
        with patch('runtime_verify.TARGET',sha(original)):
            evidence={'status':'experimental_edited_image_built','baseline_sha256':sha(original),'sha256':sha(image),**report}
            self.assertEqual(verify_edited_image(image,evidence,original)['kind'],'out_of_line_edit')

    def test_two_replacements_share_one_helper_and_keep_original_layout(self):
        code=bytes.fromhex('b801000000c3')+b'\x90'*10+bytes.fromhex('b802000000c3')
        data=fixture(code)[:1024]
        pe=load_pe(data)
        rows=[]
        index={'ranges':{}}
        bodies={}
        for native_va,compiled_va in ((0x401000,0x500000),(0x401010,0x500010)):
            rows.append({'name':str(native_va),'va':native_va,'size':6,'compiled_va':compiled_va,
                         'file_offset':pe.get_offset_from_rva(native_va-0x400000),
                         'baseline_sha256':sha(image_bytes(pe,native_va,6))})
            index['ranges'][str(native_va)]={'chunks':[{'start':native_va,'end':native_va+6}]}
            from address_link import Field
            bodies[compiled_va]={'name':str(compiled_va),'va':compiled_va,
                                 'code':b'\xe8'+struct.pack('<i',0x500100-(compiled_va+5))+b'\xc3',
                                 'fields':[Field(1,4,'relative_branch',0x500100,True)]}
        bodies[0x500100]={'name':'Helper','va':0x500100,'code':bytes.fromhex('83c001c3'),'fields':[]}
        result,report=place_graph(data,index,rows,bodies)
        self.assertEqual(len(report['placements']),2)
        self.assertEqual(len(report['bodies']),3)
        helper=report['bodies'][-1]['placed_va']
        self.assertEqual([r['patches'][0]['placed_target'] for r in report['bodies'][:2]],[helper,helper])
        mapped=load_pe(result)
        self.assertEqual(mapped.OPTIONAL_HEADER.AddressOfEntryPoint,pe.OPTIONAL_HEADER.AddressOfEntryPoint)
        self.assertEqual(mapped.get_data(0x1016,490),pe.get_data(0x1016,490))
        with patch('runtime_verify.TARGET',sha(data)):
            evidence={'status':'experimental_edited_image_built','baseline_sha256':sha(data),'sha256':sha(result),**report}
            self.assertEqual(verify_edited_image(result,evidence,data)['kind'],'out_of_line_edit')


class RuntimeProvenanceTests(unittest.TestCase):
    def setUp(self):
        self.original=fixture(bytes.fromhex('b801000000c3'))[:1024]
        index={'ranges':{str(0x401000):{'chunks':[{'start':0x401000,'end':0x401006}]}}}
        row={'va':0x401000,'size':6,'file_offset':512,'baseline_sha256':sha(self.original[512:518])}
        self.result,self.placement=place_leaf(self.original,index,row,bytes.fromhex('b802000000c3'),False)
        self.evidence={'status':'experimental_edited_image_built','baseline_sha256':sha(self.original),
                       'sha256':sha(self.result),'placement':self.placement}

    def test_declared_single_leaf_edit_reconstructs_every_byte(self):
        with patch('runtime_verify.TARGET',sha(self.original)):
            self.assertEqual(verify_edited_image(self.result,self.evidence,self.original)['kind'],'out_of_line_edit')

    def test_other_section_modification_rejected_even_with_matching_hash(self):
        damaged=bytearray(self.result)
        damaged[900]^=1
        evidence={**self.evidence,'sha256':sha(damaged)}
        with patch('runtime_verify.TARGET',sha(self.original)),self.assertRaisesRegex(ValueError,'outside the declared'):
            verify_edited_image(bytes(damaged),evidence,self.original)

    def test_entry_thunk_and_baseline_pins_cannot_be_reinterpreted(self):
        with patch('runtime_verify.TARGET',sha(self.original)):
            for evidence in ({**self.evidence,'baseline_sha256':'bad'},
                             {**self.evidence,'sha256':'bad'},
                             {**self.evidence,'placement':{**self.placement,'entry_thunk_hex':'00'}}):
                with self.subTest(evidence=evidence),self.assertRaises(ValueError):
                    verify_edited_image(self.result,evidence,self.original)

    def test_prepared_runtime_executable_must_remain_unchanged(self):
        with tempfile.TemporaryDirectory() as temp:
            root=Path(temp)
            (root/'cossacks.exe').write_bytes(self.result)
            (root/'deployment.json').write_text(json.dumps({'exe_sha256':sha(self.result),'evidence':{'kind':'out_of_line_edit'}}))
            self.assertEqual(deployment_image(root)['exe_sha256'],sha(self.result))
            (root/'cossacks.exe').write_bytes(b'changed')
            with self.assertRaisesRegex(ValueError,'changed after preparation'):
                deployment_image(root)


if __name__=='__main__':
    unittest.main()
