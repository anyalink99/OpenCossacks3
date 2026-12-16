"""Offline resolution tests with synthetic x86 bytes, never native execution."""
import base64
import contextlib
import copy
import io
import json
import struct
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.contracts import wire
from decomp.diagnostics.contracts.verify import examples
from decomp.diagnostics.resolve.resolver import resolve, text_report, main, ebp_frames


class OfflineResolution(unittest.TestCase):
    def setUp(self):
        self.s, self.g, self.f = examples()

    def report(self, **kwargs):
        return resolve(self.f, [self.s], [self.g], **kwargs)

    def pc(self, offset):
        pc = self.g['base_address'] + offset
        self.f['exception']['address'] = self.f['registers']['eip'] = pc
        self.f['frames'][0]['pc'] = pc

    def code(self, code, spans):
        self.g.update(code_b64=base64.b64encode(code).decode(), code_size=len(code),
                      code_sha256=wire.digest(code), spans=spans)

    def span(self, start, end):
        return dict(start=start, end=end, function_name='Example', location_id='loc-1', precision='exact', reason='')

    def test_exact_archived_source_and_instruction(self):
        original = copy.deepcopy((self.s, self.g, self.f))
        r = self.report()
        f = r['frames'][0]
        self.assertEqual('exact', f['outcome'])
        self.assertEqual('mov', f['instruction']['mnemonic'])
        self.assertEqual(('scripts/example.script', 1, 0, 'x := y;'),
                         tuple(f['source'][k] for k in ('path', 'line', 'byte_column', 'excerpt')))
        self.assertIn('scripts/example.script:1', text_report(r))
        self.assertEqual(original, (self.s, self.g, self.f))

    def test_middle_of_instruction_cannot_be_exact(self):
        self.pc(1)
        f = self.report()['frames'][0]
        self.assertEqual('symbol-only', f['outcome'])
        self.assertIn('inside an instruction', f['reason'])

    def test_gap_epilogue_slack_and_end(self):
        for offset in (2, 3, 4095):
            self.pc(offset)
            self.assertNotEqual('exact', self.report()['frames'][0]['outcome'])
        self.g['spans'] = []
        self.pc(0)
        self.assertIn('gap', self.report()['frames'][0]['reason'])

    def test_return_pc_uses_actual_call_start(self):
        self.code(bytes.fromhex('90e800000000c3'), [self.span(0, 6), self.span(6, 7)])
        self.pc(6)
        self.f['frames'][0].update(pc_kind='return', method='ebp')
        r = self.report()
        ret = next(f for f in r['frames'] if f['pc_kind'] == 'return')
        self.assertEqual('callsite', ret['outcome'])
        self.assertEqual(self.g['base_address'] + 1, ret['instruction']['address'])
        self.assertIn('heuristic', ret['reason'])

    def test_return_at_code_end_and_indirect_call(self):
        self.code(bytes.fromhex('ff10'), [self.span(0, 2)])
        self.pc(2)
        self.f['frames'][0].update(pc_kind='return', method='ebp')
        f = next(f for f in self.report()['frames'] if f['pc_kind'] == 'return')
        self.assertEqual('callsite', f['outcome'])
        self.assertEqual(self.g['base_address'], f['instruction']['address'])

    def test_false_return_and_callsite_not_promoted(self):
        self.pc(2)
        self.f['frames'][0].update(pc_kind='return', method='ebp')
        f = next(f for f in self.report()['frames'] if f['pc_kind'] == 'return')
        self.assertIn('not CALL', f['reason'])
        self.pc(0)
        self.f['frames'][0].update(pc_kind='callsite', method='instrumented')
        f = next(f for f in self.report()['frames'] if f['pc_kind'] == 'callsite')
        self.assertEqual('symbol-only', f['outcome'])

    def test_foreign_build_session_and_missing_source(self):
        for changes in ({'build_sha256': '2' * 64}, {'session_id': 'another'}):
            g = dict(self.g, **changes)
            r = resolve(self.f, [self.s], [g])
            self.assertEqual('unknown', r['frames'][0]['outcome'])
            self.assertTrue(any('Foreign' in w for w in r['warnings']))
        r = resolve(self.f, [], [self.g])
        self.assertEqual('symbol-only', r['frames'][0]['outcome'])
        self.assertIsNone(r['frames'][0]['source'])

    def test_corrupt_source_and_code_hashes(self):
        self.s['files'][0]['sha256'] = '0' * 64
        self.assertIsNone(self.report()['frames'][0]['source'])
        self.g['code_sha256'] = '0' * 64
        self.assertEqual('unknown', self.report()['frames'][0]['outcome'])

    def test_address_reuse_and_retirement_updates(self):
        old = dict(self.g, retired_seq=3)
        new = dict(self.g, generation_id='new', registered_seq=4)
        self.f['sequence'] = 4
        self.f['generation_ids'].append('new')
        self.assertEqual('unknown', resolve(self.f, [self.s], [old, new])['frames'][0]['outcome'])
        self.f['frames'][0]['generation_id'] = 'new'
        self.assertEqual('exact', resolve(self.f, [self.s], [old, new])['frames'][0]['outcome'])
        self.f['sequence'] = 2
        self.f['frames'][0]['generation_id'] = self.g['generation_id']
        for packets in ([self.g, old], [old, self.g]):
            self.assertEqual('exact', resolve(self.f, [self.s], packets)['frames'][0]['outcome'])
        self.f['sequence'] = 3
        self.assertEqual('unknown', resolve(self.f, [self.s], [old])['frames'][0]['outcome'])

    def test_overlap_and_conflicting_identity(self):
        other = dict(self.g, generation_id='overlap')
        self.f['generation_ids'].append('overlap')
        r = resolve(self.f, [self.s], [self.g, other])
        self.assertIn('overlapping', r['frames'][0]['reason'])
        other = dict(self.g, program_name='different')
        self.assertEqual('unknown', resolve(self.f, [self.s], [self.g, other])['frames'][0]['outcome'])
        source = copy.deepcopy(self.s)
        source['files'][0]['path'] = 'wrong.script'
        self.assertIsNone(resolve(self.f, [self.s, source], [self.g])['frames'][0]['source'])

    def test_anchor_scan_and_context_disagreement(self):
        self.s['locations'][0].update(precision='anchor', reason='transformed')
        self.assertEqual('symbol-only', self.report()['frames'][0]['outcome'])
        self.s['locations'][0].update(precision='exact', reason='')
        self.f['frames'][0]['method'] = 'scan'
        scanned = next(f for f in self.report()['frames'] if f['method'] == 'scan')
        self.assertEqual('symbol-only', scanned['outcome'])
        self.f['frames'][0]['method'] = 'context'
        self.f['registers']['eip'] += 1
        self.assertEqual('symbol-only', self.report()['frames'][0]['outcome'])

    def test_conflicting_slack_and_zero_width_source(self):
        other = dict(self.g, generation_id='overlap', base_address=self.g['base_address']+100)
        self.f['generation_ids'].append('overlap')
        result = resolve(self.f, [self.s], [self.g, other])
        self.assertIn('overlapping live allocations', result['frames'][0]['reason'])
        self.f['generation_ids'].pop()
        self.s['locations'][0]['source_end'] = 0
        self.assertEqual('symbol-only', self.report()['frames'][0]['outcome'])

    def test_native_module_is_only_rva_and_mixed_callsite(self):
        module = dict(module_id='engine', path='cossacks.exe', sha256='1' * 64,
                      base_address=0x400000, image_size=0x600000)
        self.f['modules'] = [module]
        self.f['exception']['address'] = self.f['registers']['eip'] = 0x501234
        self.code(bytes.fromhex('e800000000'), [self.span(0, 5)])
        self.f['frames'] = [dict(pc=0x501234, pc_kind='fault', method='context', generation_id=None, module_id='engine'),
                            dict(pc=self.g['base_address'] + 5, pc_kind='return', method='ebp', generation_id=None, module_id=None)]
        r = self.report()
        self.assertEqual(['symbol-only', 'callsite'], [f['outcome'] for f in r['frames']])
        self.assertEqual(0x101234, r['frames'][0]['rva'])

    def test_display_newlines_and_byte_columns(self):
        for encoding in ('utf-8', 'cp1251'):
            raw = 'first\r\n\u00a7 x := y;\rfinal'.encode(encoding)
            content = dict(content_b64=base64.b64encode(raw).decode(), sha256=wire.digest(raw), encoding=encoding)
            self.s['files'][0].update(content)
            self.s['merged'].update(content)
            self.s['segments'][0].update(merged_end=len(raw), source_end=len(raw))
            start = raw.index(b'x := y;')
            self.s['locations'][0].update(source_start=start, source_end=start+7)
            source = self.report()['frames'][0]['source']
            self.assertEqual(2, source['line'])
            self.assertEqual(len('\u00a7 '.encode(encoding)), source['byte_column'])
            self.assertEqual('x := y;', source['excerpt'])

    def test_last_observed_is_separate_stale_and_thread_specific(self):
        self.g['retired_seq'] = 2
        row = dict(thread_id=1, generation_id=self.g['generation_id'], location_id='loc-1', sequence=1)
        self.f['last_observed'] = [row, dict(row, thread_id=2)]
        r = self.report()
        self.assertEqual('unknown', r['frames'][0]['outcome'])
        self.assertEqual('last-observed', r['last_observed'][0]['outcome'])
        self.assertIn('retired', r['last_observed'][0]['reason'])
        self.assertIsNotNone(r['last_observed'][0]['source'])
        self.assertIsNone(r['last_observed'][1]['source'])

    def test_ebp_corruption_and_bounds(self):
        base = self.f['stack_address']
        self.f['registers']['ebp'] = base
        self.f['stack_b64'] = base64.b64encode(struct.pack('<IIII', base+8, 0x10000002, base+8, 0x10000002)).decode()
        frames, warnings = ebp_frames(self.f)
        self.assertEqual(2, len(frames))
        self.assertTrue(any('non-increasing' in w for w in warnings))
        self.f['registers']['ebp'] += 1
        self.assertEqual([], ebp_frames(self.f)[0])
        self.f['registers']['ebp'] = base - 4
        self.assertEqual([], ebp_frames(self.f)[0])

    def test_access_type_and_malformed_fault(self):
        for code, name in ((0, 'read'), (1, 'write'), (8, 'execute'), (2, 'unknown')):
            self.f['exception']['parameters'] = [code, 123]
            self.assertEqual(name, self.report()['access']['operation'])
        self.f['sequence'] = -1
        self.assertIsNone(self.report()['event_id'])
        self.assertEqual([], resolve(None)['frames'])

    def test_cli_preserves_inputs_and_reports_broken_packet(self):
        with tempfile.TemporaryDirectory() as temporary:
            folder = Path(temporary)
            event, source, generation = [folder / (name + '.json') for name in ('event', 'source', 'generation')]
            for path, obj in ((event, self.f), (source, self.s), (generation, self.g)):
                path.write_bytes(wire.canonical(obj))
            before = event.read_bytes()
            output, readable = folder / 'report.json', folder / 'report.txt'
            self.assertEqual(0, main(['--event', str(event), '--source-map', str(source), '--generation', str(generation),
                                      '--json-out', str(output), '--text-out', str(readable)]))
            self.assertEqual('exact', json.loads(output.read_text(encoding='utf-8'))['frames'][0]['outcome'])
            self.assertEqual(before, event.read_bytes())
            with self.assertRaises(SystemExit), contextlib.redirect_stderr(io.StringIO()):
                main(['--event', str(event), '--json-out', str(event)])
            corrupt = folder / 'broken.json'
            corrupt.write_text('{"kind":"fault_event","kind":"fault_event"}', encoding='utf-8')
            with contextlib.redirect_stdout(io.StringIO()) as stdout:
                self.assertEqual(2, main(['--event', str(corrupt)]))
            self.assertTrue(any('Duplicate' in w for w in json.loads(stdout.getvalue())['warnings']))


if __name__ == '__main__':
    unittest.main()
