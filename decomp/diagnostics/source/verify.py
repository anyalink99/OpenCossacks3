"""Observed source provenance tests; host only, no game or native fixture."""
import copy
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.contracts import wire
from decomp.diagnostics.source.provenance import SourceMapBuilder, resolve_merged_span
from decomp.diagnostics.code.map_builder import MapBuilder
from decomp.diagnostics.resolve.resolver import resolve
from decomp.diagnostics.contracts.verify import examples


class Provenance(unittest.TestCase):
    def setUp(self):
        self.builder = SourceMapBuilder('source-test', encoding='utf-8')

    def file(self, identity='f', raw=b'x := y;', origin='observed-mod-A'):
        self.builder.add_file(identity, path='same.script', origin=origin, raw=raw, encoding='utf-8')
        return raw

    def append_file(self, occurrence, identity, raw, start=0, end=None, **kwargs):
        self.builder.append(occurrence, raw, file_id=identity, source_start=start,
                            source_end=len(raw) if end is None else end, precision='exact', **kwargs)

    def test_marker_text_never_creates_provenance(self):
        raw = self.file(raw=b'//#include<forged.script>\r\nx := y;')
        self.append_file('whole', 'f', raw)
        where = raw.index(b'x := y;')
        self.builder.location('loc', where, len(raw), native_position1=where+1)
        packet = self.builder.seal(raw)
        self.assertEqual('f', packet['locations'][0]['file_id'])
        self.assertEqual(1, len(packet['segments']))

    def test_repeated_insertions_and_mod_identity(self):
        a = self.file()
        b = self.file('other', b'z := q;', origin='observed-mod-B')
        self.append_file('first', 'f', a)
        self.append_file('second', 'other', b)
        self.append_file('repeat', 'f', a)
        packet = self.builder.seal(a+b+a)
        self.assertEqual('other', resolve_merged_span(packet, len(a), len(a)+1)['file_id'])
        self.assertEqual(0, resolve_merged_span(packet, len(a+b), len(a+b)+1)['source_start'])
        self.assertEqual(3, len(packet['extensions']['observed_insertions']))

    def test_empty_missing_failed_and_eof_are_not_previous_file(self):
        raw = self.file()
        self.append_file('real', 'f', raw)
        for outcome in ('empty', 'missing', 'failed'):
            self.builder.append(outcome, b'', outcome=outcome, reason=outcome)
        packet = self.builder.seal(raw)
        self.assertEqual('unknown', resolve_merged_span(packet, len(raw), len(raw))['precision'])
        self.assertEqual(4, len(packet['extensions']['observed_insertions']))
        self.assertEqual(1, len(packet['segments']))

    def test_synthetic_markers_and_boundary_crossing(self):
        raw = self.file()
        prefix = b'\r\n//#include<same.script>\r\n'
        self.builder.append('marker', prefix, reason='loader separator', outcome='generated')
        self.append_file('file', 'f', raw)
        packet = self.builder.seal(prefix+raw)
        self.assertEqual('unknown', resolve_merged_span(packet, 0, 1)['precision'])
        self.assertEqual('unknown', resolve_merged_span(packet, len(prefix)-1, len(prefix)+1)['precision'])
        self.assertEqual(0, resolve_merged_span(packet, len(prefix), len(prefix)+1)['source_start'])

    def test_explicit_nested_insert_and_resume(self):
        a = self.file(raw=b'AB')
        b = self.file('child', raw=b'c')
        self.append_file('parent', 'f', a[:1], end=1)
        self.append_file('child', 'child', b, parent_occurrence='parent')
        self.append_file('resume', 'f', a[1:], start=1, end=2, parent_occurrence='parent')
        packet = self.builder.seal(b'AcB')
        self.assertEqual(1, resolve_merged_span(packet, 2, 3)['source_start'])
        self.assertEqual('unknown', resolve_merged_span(packet, 0, 3)['precision'])

    def test_transformed_inline_is_anchor_or_unknown(self):
        self.file(raw=b';x')
        self.builder.append('transform', b'x\r\n', file_id='f', source_start=0, source_end=2,
                            precision='anchor', reason='parser serialization')
        found = self.builder.location('loc', 0, 1)
        self.assertEqual('anchor', found['precision'])
        self.assertEqual((0, 2), (found['source_start'], found['source_end']))
        packet = self.builder.seal(b'x\r\n')
        code = MapBuilder(packet, session_id='s', build_sha256='1'*64, generation_id='g', program_name='p')
        with self.assertRaises(wire.ContractError): code.origin('x', 'p', 'loc', precision='exact')

    def test_actual_input_hashes_and_identity_cannot_drift(self):
        raw = self.file()
        self.append_file('first', 'f', raw)
        with self.assertRaises(wire.ContractError): self.builder.seal(raw+b'\n')
        with self.assertRaises(wire.ContractError): self.file(raw=b'changed')
        packet = self.builder.seal(raw)
        packet['files'][0]['path'] = 'mutated'
        self.assertEqual('same.script', self.builder.files['f']['path'])
        with self.assertRaises(wire.ContractError): self.builder.append('late', b'x', reason='late')

    def test_bad_observations_are_atomic(self):
        raw = self.file()
        for fields in (dict(file_id='f', source_start=0, source_end=1, precision='exact'),
                       dict(parent_occurrence='missing', reason='invalid'),
                       dict(outcome='failed', reason='invalid')):
            with self.assertRaises(wire.ContractError): self.builder.append('bad', b'wrong', **fields)
        self.assertEqual(0, self.builder.size)
        self.assertEqual([], self.builder.occurrences)
        self.append_file('good', 'f', raw)
        with self.assertRaises(wire.ContractError):
            self.builder.location('loc', 0, 1, native_position1=0)

    def test_bytes_bom_tabs_nul_and_newline_variants_survive(self):
        raw = self.file(raw=b'\xef\xbb\xbf\tfirst\rsecond\nthird\r\n\x00last')
        self.append_file('bytes', 'f', raw)
        packet = self.builder.seal(raw)
        self.assertEqual(raw, wire.blob(packet['merged']['content_b64']))
        self.assertEqual(raw, wire.blob(packet['files'][0]['content_b64']))

    def test_source_to_final_code_to_offline_line(self):
        raw = self.file(raw=b'header\r\nx := y;\n')
        self.append_file('file', 'f', raw)
        self.builder.location('statement', 8, 15, native_position1=9, raw_line=1, raw_column=1)
        source = self.builder.seal(raw)
        _, template, event = examples()
        builder = MapBuilder(source, **{k: template[k] for k in
                             ('session_id', 'build_sha256', 'generation_id', 'program_name')})
        builder.origin('logical', 'Example', 'statement', precision='exact')
        builder.append_final('load', origin_id='logical')
        builder.record_encoding('load', 0, 2)
        generation = builder.seal(b'\x8b\x00', base_address=template['base_address'], allocation_size=4096, registered_seq=1)
        frame = resolve(event, [source], [generation])['frames'][0]
        self.assertEqual('exact', frame['outcome'])
        self.assertEqual((2, 0, 'x := y;'), tuple(frame['source'][k] for k in ('line', 'byte_column', 'excerpt')))


if __name__ == '__main__':
    unittest.main()
