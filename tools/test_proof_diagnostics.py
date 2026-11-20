"""Diagnostic counterexamples; no compiler, verifier or native execution."""
import contextlib
import copy
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest import mock

import proof_diagnostics as p
import recovery


class DiagnosticTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory();self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name).resolve()
        self.report=dict(pins=dict(binary_sha256='native-module'),deferred=[
            dict(va=0x1000,symbol='Example',error='non_address_bytes_differ')])
        self.write('report.json',self.report)
        self.bundle=dict(schema=1,report_sha256=p.sha((self.root/'report.json').read_bytes()),record='/deferred/0',
                         association='recorded',sides={},bindings=[])

    def write(self,name,value):
        (self.root/name).write_text(json.dumps(value),encoding='utf-8')

    def side(self,hex,entry,module):
        return dict(entry=entry,module=dict(name=module,sha256=module),cfg=dict(edges=[],frames=[]),
                    chunks=[dict(va=entry,hex=hex,sha256=p.sha(bytes.fromhex(hex)),kind='code')])

    def run_case(self,left,right,edit=None):
        self.bundle['sides']=dict(compiled=self.side(left,0x2000,'compiled-module'),native=self.side(right,0x1000,'native-module'))
        if edit:edit(self.bundle)
        self.write('bundle.json',self.bundle)
        return p.explain(self.root,'report.json',0x1000,'bundle.json')

    def test_large_numeric_constants_never_normalized(self):
        r=self.run_case('b856341200c3','b821436500c3')
        self.assertIn('numeric operand',r['first_difference']['kind'])
        self.assertNotEqual(r['first_difference']['compiled']['operands'],r['first_difference']['native']['operands'])
        self.assertEqual(r['original']['error'],'non_address_bytes_differ')
        self.assertEqual(r['source_credit'],0)

    def test_distinct_globals_and_ambiguous_bindings_remain_visible(self):
        def edit(b):b['bindings']=[dict(offset=1,symbol='first',native_module='A'),dict(offset=1,symbol='second',native_module='B')]
        r=self.run_case('a100304000c3','a100404000c3',edit)
        self.assertIn('memory operand',r['first_difference']['kind'])
        self.assertEqual(len(r['first_difference']['recorded_bindings']),2)

    def test_branch_after_early_return_retains_tail(self):
        r=self.run_case('85c07401c390c3','85c07401c340c3')
        self.assertEqual(len(r['sides']['compiled']['instructions']),5)
        self.assertEqual(r['sides']['compiled']['instructions'][-1]['va'],0x2006)
        self.assertEqual(r['sides']['compiled']['instructions'][1]['direct_target'],0x2005)
        self.assertTrue(any(d['compiled'] and d['compiled']['va']==0x2005 for d in r['differences']))

    def test_noncontiguous_chunks_and_exception_evidence_preserved(self):
        def edit(b):
            for name in ('native','compiled'):
                side=b['sides'][name]
                side['chunks'].append(dict(va=side['entry']+0x80,hex='90c3',sha256=p.sha(bytes.fromhex('90c3')),kind='code'))
                side['cfg']=dict(edges=[dict(kind='exception',target=side['entry']+0x80)],frames=[dict(handler=side['entry']+0x80)])
        r=self.run_case('c3','c3',edit)
        self.assertEqual(len(r['sides']['native']['chunks']),2)
        self.assertEqual(r['sides']['native']['instructions'][-1]['va'],0x1081)
        self.assertEqual(r['sides']['native']['cfg']['edges'][0]['kind'],'exception')

    def test_module_identity_not_collapsed_by_equal_bytes(self):
        r=self.run_case('c3','c3')
        self.assertNotEqual(r['sides']['native']['module'],r['sides']['compiled']['module'])
        self.assertIn('unchanged',r['verdict_policy'])
        self.assertNotIn('match',r)

    def test_hash_mismatch_blocks_decode_and_keeps_verdict(self):
        r=self.run_case('c3','c3',lambda b:b['sides']['compiled']['chunks'][0].update(sha256='wrong'))
        self.assertEqual(r['diagnostic_status'],'blocked')
        self.assertIsNone(r['sides'])
        self.assertEqual(r['original']['error'],'non_address_bytes_differ')

    def test_stale_map_blocks_even_when_code_equal(self):
        self.write('map.json',dict(symbol='changed'))
        r=self.run_case('c3','c3',lambda b:b.update(artifacts=[dict(role='map',path='map.json',sha256='wrong')]))
        self.assertEqual(r['diagnostic_status'],'blocked')
        self.assertIn('Artifact hash mismatch',r['error'])

    def test_missing_map_and_context_keep_comparison_partial(self):
        r=self.run_case('c3','c3')
        self.assertEqual(r['diagnostic_status'],'partial')
        self.assertIn('map artifact missing or ambiguous',r['gaps'])
        self.assertTrue(any('context unavailable' in x for x in r['gaps']))

    def test_context_conflicts_are_retained(self):
        context=dict(origins=['cfg','dof'],conflicts=['optimization'],effective=None)
        r=self.run_case('c3','c3',lambda b:b.update(compiler_context=context))
        self.assertEqual(r['compiler_context'],context)
        self.assertTrue(any('conflicts' in x for x in r['gaps']))

    def test_undecodable_tail_is_not_silently_dropped(self):
        r=self.run_case('c30f','c3')
        self.assertEqual(r['sides']['compiled']['chunks'][0]['undecoded_hex'],'0f')
        self.assertTrue(any('undecoded' in x for x in r['gaps']))

    def test_data_difference_visible_without_fake_instructions(self):
        def edit(b):
            for name,hex in [('compiled','12345678'),('native','12345679')]:
                b['sides'][name]['chunks'].append(dict(va=b['sides'][name]['entry']+8,kind='data',hex=hex,sha256=p.sha(bytes.fromhex(hex))))
        r=self.run_case('c3','c3',edit)
        self.assertEqual(len(r['sides']['compiled']['instructions']),1)
        self.assertEqual(r['raw_region_differences'][0]['first_byte_offset'],3)

    def test_stack_register_changes_and_calls_are_explicit(self):
        r=self.run_case('8b45fcc3','8b45f8c3')
        self.assertIn('stack location',r['first_difference']['kind'])
        self.assertFalse(r['stack_comparison']['sides']['compiled']['canonical_frame'])
        self.assertEqual(r['stack_comparison']['differing_fields'], ['slots'])
        r=self.run_case('89d8c3','89c8c3')
        self.assertIn('register usage',r['first_difference']['kind'])
        r=self.run_case('e800000000c3','e800000000c3')
        self.assertIn('target difference',r['first_difference']['kind'])

    def test_stack_summary_reports_frame_slot_width_and_return_cleanup(self):
        result = self.run_case('558bec8b45085dc20400', '558bec668b45085dc20800')
        stacks = result['stack_comparison']
        self.assertEqual(stacks['differing_fields'], ['return_cleanup', 'slots'])
        compiled, native = stacks['sides']['compiled'], stacks['sides']['native']
        self.assertTrue(compiled['canonical_frame'])
        self.assertEqual(compiled['slots'][0]['region'], 'above_frame_header')
        self.assertEqual((compiled['slots'][0]['width'], native['slots'][0]['width']), (4, 2))
        self.assertEqual((compiled['return_cleanup'], native['return_cleanup']), ([4], [8]))

    def test_summary_only_failure_reports_missing_bytes(self):
        self.write('report.json',[dict(va=0x1000,symbol='Example',error='body_size_differs')])
        r=p.explain(self.root,'report.json',0x1000)
        self.assertEqual(r['original']['error'],'body_size_differs')
        self.assertEqual(r['diagnostic_status'],'partial')
        self.assertIn('compiled bytes/extent unavailable',r['gaps'])
        self.assertIn('do not pad',p.text_report(r))

    def test_proof_control_preserves_accepted_record_and_relocations(self):
        self.report['functions']=[dict(va=0x1000,compiled_va=0x2000,symbol='Control',status='full_pascal_exact',
            code='c3',native='c3',compiled_sha256=p.sha(b'\xc3'),native_sha256=p.sha(b'\xc3'),
            graph=dict(edges=[]),native_graph=dict(edges=[]),native_chunks=[dict(start=0x1000,end=0x1001)],patches=[])]
        self.report['deferred']=[];self.write('report.json',self.report)
        r=p.explain(self.root,'report.json',0x1000)
        self.assertEqual(r['original']['status'],'full_pascal_exact')
        self.assertEqual(r['sides']['native']['reported_native_chunks'],[dict(start=0x1000,end=0x1001)])

    def test_saved_instruction_inventory_preserves_unclassified_inline_bytes(self):
        hex='c31234567890c3';raw=bytes.fromhex(hex)
        self.report['deferred'][0].update(compiled_va=0x2000,code=hex,native=hex,
            compiled_sha256=p.sha(raw),native_sha256=p.sha(raw),
            graph=dict(instructions=[[0,1],[5,1],[6,1]]),native_graph=dict(instructions=[[0,1],[5,1],[6,1]]))
        self.write('report.json',self.report)
        r=p.explain(self.root,'report.json',0x1000)
        self.assertEqual([c['kind'] for c in r['sides']['compiled']['chunks']],['code','unclassified','code'])
        self.assertEqual(len(r['sides']['compiled']['instructions']),3)
        self.report['deferred'][0]['compiled_sha256']='wrong';self.write('report.json',self.report)
        r=p.explain(self.root,'report.json',0x1000)
        self.assertEqual(r['diagnostic_status'],'blocked')
        self.assertEqual(r['original']['error'],'non_address_bytes_differ')

    def test_bundle_wrong_report_path_escape_and_overlap_block(self):
        for edit in [lambda b:b.update(report_sha256='wrong'),
                     lambda b:b.update(artifacts=[dict(role='map',path='../escape',sha256='x')]),
                     lambda b:b['sides']['native']['chunks'].append(copy.deepcopy(b['sides']['native']['chunks'][0]))]:
            self.bundle=dict(schema=1,report_sha256=p.sha((self.root/'report.json').read_bytes()),record='/deferred/0',association='recorded')
            r=self.run_case('c3','c3',edit)
            self.assertEqual(r['diagnostic_status'],'blocked')

    def test_renderer_read_only_and_no_verifier_import(self):
        self.run_case('c3','c3')
        before={f.name:p.sha(f.read_bytes()) for f in self.root.iterdir()}
        with mock.patch('subprocess.run',side_effect=AssertionError('No process may run')):
            r=p.explain(self.root,'report.json',0x1000,'bundle.json')
            self.assertIn('original',r)
        self.assertEqual(before,{f.name:p.sha(f.read_bytes()) for f in self.root.iterdir()})

    def test_cli_dispatch_does_not_open_coordination_or_execute_proofs(self):
        with mock.patch('recovery_setup.load_config',return_value={}), mock.patch.object(p,'main',return_value=0) as call:
            self.assertEqual(recovery.main(['--repo',str(self.root),'diagnose','--report','report.json',
                                           '--va','0x1000','--format','json']),0)
        self.assertEqual(call.call_args.kwargs['root'],self.root)
        self.assertEqual(call.call_args.args[0],['--report','report.json','--va','0x1000','--format','json'])


if __name__=='__main__':
    unittest.main()
