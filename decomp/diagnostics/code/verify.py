"""Host-only B tests. Native producer, hooks and DLL execution are not tested."""
import copy
import sys
import threading
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.contracts import wire
from decomp.diagnostics.contracts.verify import examples
from decomp.diagnostics.code.map_builder import MapBuilder, GenerationRegistry


class CodeMapping(unittest.TestCase):
    def setUp(self):
        self.s, self.g, self.f = examples()
        self.registry = GenerationRegistry(self.g['session_id'], self.g['build_sha256'])
        self.registry.register_source(self.s)

    def builder(self):
        return MapBuilder(self.s, **{k: self.g[k] for k in
                          ('session_id', 'build_sha256', 'generation_id', 'program_name')})

    def test_flatten_one_to_many_and_synthetic_zero_width(self):
        b = self.builder()
        b.origin('logical', 'Example', 'loc-1', precision='exact')
        b.append_final('symbol', function_name='Example', generated_reason='symbol marker')
        b.append_final('a', origin_id='logical')
        b.append_final('b', origin_id='logical')
        b.append_final('ret', function_name='Example', generated_reason='epilogue')
        for cid, lo, hi in [('symbol', 0, 0), ('a', 0, 1), ('b', 1, 2), ('ret', 2, 3)]:
            b.record_encoding(cid, lo, hi)
        g = b.seal(b'\x90\x90\xc3', base_address=0x10000000, allocation_size=4096, registered_seq=1)
        self.assertEqual(3, g['code_size'])
        self.assertEqual(4096, g['allocation_size'])
        self.assertEqual(['loc-1', 'loc-1', None], [r['location_id'] for r in g['spans']])
        wire.validate_generation(g, self.s)

    def test_final_order_and_position_are_checked(self):
        b = self.builder()
        b.append_final('a', function_name='Example', generated_reason='test')
        for cid, start, end in [('wrong', 0, 1), ('a', 1, 2), ('a', 0, -1)]:
            with self.assertRaises(wire.ContractError):
                b.record_encoding(cid, start, end)
        with self.assertRaises(wire.ContractError):
            b.seal(b'x', base_address=0, allocation_size=1, registered_seq=1)
        b.record_encoding('a', 0, 1)
        with self.assertRaises(wire.ContractError):
            b.seal(b'xx', base_address=0, allocation_size=2, registered_seq=1)

    def test_abort_and_source_precision(self):
        b = self.builder()
        b.abort('encoder failed')
        with self.assertRaises(wire.ContractError):
            b.seal(b'', base_address=0, allocation_size=0, registered_seq=1)
        self.s['locations'][0].update(precision='anchor', reason='transformed input')
        b = self.builder()
        with self.assertRaises(wire.ContractError):
            b.origin('x', 'Example', 'loc-1', precision='exact')

    def test_identity_and_idempotency(self):
        self.registry.register(self.g)
        self.registry.register(self.g)
        changed = copy.deepcopy(self.g)
        changed['program_name'] = 'another'
        with self.assertRaises(wire.ContractError):
            self.registry.register(changed)
        changed = copy.deepcopy(self.s)
        changed['files'][0]['origin'] = 'another-mod'
        with self.assertRaises(wire.ContractError):
            self.registry.register_source(changed)

    def test_reuse_address_and_old_snapshot(self):
        self.registry.register(self.g)
        old = self.registry.snapshot(2)
        self.registry.retire(self.g['generation_id'], 3)
        later = copy.deepcopy(self.g)
        later.update(generation_id='replacement', registered_seq=4)
        self.registry.register(later)
        self.assertEqual([], self.registry.snapshot(3)['generations'])
        self.assertEqual('replacement', self.registry.snapshot(4)['generations'][0]['generation_id'])
        self.assertIsNone(old['generations'][0]['retired_seq'])
        self.assertEqual(self.g['generation_id'], self.registry.snapshot(2)['generations'][0]['generation_id'])
        old['source_maps'][0]['locations'].clear()
        self.assertTrue(self.registry.snapshot(4)['source_maps'][0]['locations'])

    def test_overlap_foreign_session_and_time_fail_atomically(self):
        self.registry.register(self.g)
        for edits in [dict(generation_id='overlap', registered_seq=2),
                      dict(generation_id='foreign', session_id='wrong', registered_seq=2),
                      dict(generation_id='old', base_address=0x20000000, registered_seq=0)]:
            changed = copy.deepcopy(self.g); changed.update(edits)
            with self.assertRaises(wire.ContractError):
                self.registry.register(changed)
        self.assertEqual(1, len(self.registry.snapshot(2)['generations']))
        self.registry.retire(self.g['generation_id'], 2)
        self.registry.retire(self.g['generation_id'], 2)

    def test_host_race_cannot_register_overlapping_live_buffers(self):
        barrier = threading.Barrier(2)
        outcomes = []
        def worker(number):
            g = copy.deepcopy(self.g)
            g.update(generation_id=str(number), registered_seq=number)
            barrier.wait()
            try:
                self.registry.register(g)
                outcomes.append('ok')
            except wire.ContractError:
                outcomes.append('refused')
        threads = [threading.Thread(target=worker, args=(n,)) for n in (1, 2)]
        for t in threads: t.start()
        for t in threads: t.join(timeout=5)
        self.assertEqual(['ok', 'refused'], sorted(outcomes))


if __name__ == '__main__':
    unittest.main()
