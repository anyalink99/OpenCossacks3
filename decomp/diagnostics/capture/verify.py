"""Helper/spool synthetic checks. Does not load or execute CaptureCoreProbe.dll."""
import copy
import struct
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.contracts import wire
from decomp.diagnostics.contracts.verify import examples
from decomp.diagnostics.code.map_builder import GenerationRegistry
from decomp.diagnostics.code.map_builder import MapBuilder
from decomp.diagnostics.source.provenance import SourceMapBuilder
from decomp.diagnostics.capture.spool import Spool, Broker, load_report
from decomp.diagnostics.capture.decode_core import fault_from_core, REGISTER_OFFSETS
from decomp.diagnostics.resolve.resolver import resolve


class CapturePersistence(unittest.TestCase):
    def setUp(self):
        self.s, self.g, self.f = examples()
        self.registry = GenerationRegistry(self.g['session_id'], self.g['build_sha256'])
        self.registry.register_source(self.s); self.registry.register(self.g)
        self.snapshot = self.registry.snapshot(self.f['sequence'])
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.spool = Spool(self.temp.name)
        self.broker = Broker(self.spool, max_pending=2)

    def emit(self, event=None):
        event = event or self.f
        self.broker.observe(event, self.snapshot)
        return self.broker.report(event['session_id'], event['event_id'], thread_id=event['thread_id'], classification='reported')

    def test_archival_roundtrip_and_resolution(self):
        path = self.emit()
        event, sources, generations, manifest = load_report(path)
        self.assertEqual('reported', manifest['classification'])
        self.assertEqual('exact', resolve(event, sources, generations)['frames'][0]['outcome'])
        self.assertEqual(self.f, event)

    def test_duplicate_delivery_and_distinct_same_pc_events(self):
        self.assertTrue(self.broker.observe(self.f, self.snapshot))
        self.assertTrue(self.broker.observe(self.f, self.snapshot))
        second = dict(self.f, event_id='second')
        self.assertTrue(self.broker.observe(second, self.snapshot))
        self.assertEqual(2, len(self.broker.pending))
        changed = copy.deepcopy(self.f); changed['registers']['eax'] = 42
        with self.assertRaises(wire.ContractError): self.broker.observe(changed, self.snapshot)

    def test_first_chance_never_infers_fatal_and_bounds_pending(self):
        for n in range(3): self.broker.observe(dict(self.f, event_id=str(n)), self.snapshot)
        self.assertEqual(1, self.broker.dropped)
        self.assertEqual([], list(self.spool.reports.iterdir()))
        path = self.broker.report(self.f['session_id'], '0', thread_id=1, classification='unclassified-first-chance')
        self.assertEqual('unclassified-first-chance', load_report(path)[3]['classification'])
        self.assertEqual(1, load_report(path)[3]['dropped_before'])

    def test_wrong_thread_unknown_marker_and_foreign_snapshot_refused(self):
        self.broker.observe(self.f, self.snapshot)
        for identity, thread in ((self.f['event_id'], 2), ('absent', 1)):
            with self.assertRaises(wire.ContractError):
                self.broker.report(self.f['session_id'], identity, thread_id=thread, classification='reported')
        with self.assertRaises(wire.ContractError):
            self.spool.persist(self.f, dict(self.snapshot, sequence=0), 'reported')
        with self.assertRaises(wire.ContractError):
            self.spool.persist(self.f, dict(self.snapshot, generations=[]), 'reported')

    def test_write_failure_keeps_pending_and_no_manifest(self):
        self.broker.observe(self.f, self.snapshot)
        with patch('decomp.diagnostics.capture.spool.os.replace', side_effect=OSError('disk unavailable')):
            with self.assertRaises(OSError): self.emit()
        self.assertEqual(1, len(self.broker.pending))
        self.assertEqual([], list(self.spool.reports.iterdir()))
        self.assertEqual([], list(self.spool.packets.glob('*.partial')))
        self.assertTrue(self.emit().exists())

    def test_snapshot_survives_address_reuse_and_idempotent_files(self):
        self.broker.observe(self.f, self.snapshot)
        self.registry.retire(self.g['generation_id'], 3)
        self.registry.register(dict(self.g, generation_id='later', registered_seq=4))
        path = self.emit()
        event, sources, generations, _ = load_report(path)
        self.assertEqual(self.g['generation_id'], generations[0]['generation_id'])
        self.assertEqual('exact', resolve(event, sources, generations)['frames'][0]['outcome'])
        self.assertEqual(path, self.emit())
        self.assertEqual(3, len(list(self.spool.packets.glob('*.json'))))

    def test_packet_corruption_does_not_resolve(self):
        path = self.emit()
        packet = next(self.spool.packets.glob('*.json'))
        packet.write_bytes(packet.read_bytes() + b' ')
        with self.assertRaises(wire.ContractError): load_report(path)

    def core_bytes(self):
        words = [0] * 29
        words[0:7] = [116, 1, 1, 0xc0000005, 0, self.g['base_address'], 2]
        words[7:9] = [0, 123]
        words[23], words[24], words[27] = 204, self.f['stack_address'], 2
        context = bytearray(204)
        struct.pack_into('<I', context, 0, 0x10003)
        for name, offset in REGISTER_OFFSETS.items(): struct.pack_into('<I', context, offset, self.f['registers'][name])
        return struct.pack('<29I', *words) + context

    def decode(self, raw):
        return fault_from_core(raw, session_id=self.f['session_id'], build_sha256=self.f['build_sha256'],
                               event_id=self.f['event_id'], generation_ids=self.f['generation_ids'])

    def test_core_descriptor_to_archived_fault(self):
        event = self.decode(self.core_bytes())
        self.assertEqual(self.f['registers'], event['registers'])
        event, sources, generations, _ = load_report(self.emit(event))
        self.assertEqual('exact', resolve(event, sources, generations)['frames'][0]['outcome'])
        self.assertEqual([0, 123], event['exception']['parameters'])

    def test_core_truncation_pointer_and_context_flags(self):
        raw = self.core_bytes()
        for broken in (raw[:115], raw[:-1], raw[:88]+struct.pack('<I', 1)+raw[92:]):
            with self.assertRaises(wire.ContractError): self.decode(broken)
        broken = raw[:116]+b'\0\0\0\0'+raw[120:]
        event = self.decode(broken)
        self.assertEqual(0, event['registers']['eip'])
        self.assertNotEqual('exact', resolve(event, [self.s], [self.g])['frames'][0]['outcome'])

    def test_observed_source_final_map_capture_spool_and_resolver(self):
        raw = b'line1\nx := y;\n'
        source = SourceMapBuilder('pipeline', encoding='utf-8')
        source.add_file('f', path='scripts/pipeline.script', origin='synthetic-owned-stream', raw=raw, encoding='utf-8')
        source.append('load', raw, file_id='f', source_start=0, source_end=len(raw), precision='exact')
        source.location('statement', 6, 13, native_position1=7)
        source_map = source.seal(raw)
        builder = MapBuilder(source_map, **{k: self.g[k] for k in
                             ('session_id', 'build_sha256', 'generation_id', 'program_name')})
        builder.origin('statement', 'Example', 'statement', precision='exact')
        builder.append_final('load', origin_id='statement')
        builder.record_encoding('load', 0, 2)
        generation = builder.seal(b'\x8b\x00', base_address=self.g['base_address'], allocation_size=4096, registered_seq=1)
        registry = GenerationRegistry(self.g['session_id'], self.g['build_sha256'])
        registry.register_source(source_map); registry.register(generation)
        self.snapshot = registry.snapshot(2)
        event, sources, generations, _ = load_report(self.emit(self.decode(self.core_bytes())))
        result = resolve(event, sources, generations)['frames'][0]
        self.assertEqual('exact', result['outcome'])
        self.assertEqual(('scripts/pipeline.script', 2, 'x := y;'),
                         tuple(result['source'][k] for k in ('path', 'line', 'excerpt')))


if __name__ == '__main__':
    unittest.main()
