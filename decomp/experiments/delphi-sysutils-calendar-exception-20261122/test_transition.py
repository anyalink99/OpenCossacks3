"""Ensure the reviewed migration preserves all other preflight checks."""
from copy import deepcopy
from hashlib import sha256
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project
import recovery_sysutils_transition as migration
from native_catalog_overlay import CATALOG, OVERLAY, load


class Repository:
    def __init__(self, project):
        self.project = project

    def json_at(self, *_):
        return self.project


class TransitionTests(unittest.TestCase):
    def setUp(self):
        self.slots = [dict(va=va, size=size, file_offset=va - 0x400000,
                           baseline_sha256=f'{va:064x}', map_symbol=f'SysUtils.F{va:X}')
                      for va, size in migration.SLOTS.items()]
        keep = dict(va=0x402000, size=20)
        stock = dict(origin='stock_dcu', source_directory=migration.STOCK, functions=[*self.slots, keep])
        seed = dict(origin='recovered_pascal', source_directory='sources', module=migration.SEED, functions=[])
        self.before = dict(pascal={'functions': []}, pascal_layers=[stock, seed])
        retained = dict(stock, functions=[keep])
        source = dict(seed, module=migration.SOURCE, functions=[
            dict(slot, indexed_bytes=slot['size'], link_proof=dict(
                native_va=slot['va'], size=slot['size'], native_sha256=slot['baseline_sha256'],
                compiled_va=slot['va'] + 0x10000)) for slot in self.slots])
        self.after = deepcopy(dict(self.before, pascal_layers=[retained, seed, source]))
        pins = patch.multiple(migration, BEFORE=migration.digest(stock), AFTER=migration.digest(retained))
        pins.start()
        self.addCleanup(pins.stop)

    def inspect(self, candidate):
        return inspect_project(Repository(self.before), 'base', candidate)

    def test_exact_trade_preserves_the_old_source_layer(self):
        additions, intervals = self.inspect(self.after)
        self.assertEqual([layer['module'] for layer in additions], [migration.SOURCE])
        self.assertEqual([bounds for bounds, *_ in intervals],
                         [(va, va + size) for va, size in migration.SLOTS.items()])
        self.assertEqual(self.before['pascal_layers'][0]['functions'][:2], self.slots)

    def test_append_without_retirement_is_still_rejected(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0] = self.before['pascal_layers'][0]
        with self.assertRaisesRegex(Refusal, 'overlaps'):
            self.inspect(candidate)

    def test_wrong_source_or_additional_retirement_is_rejected(self):
        for change in ('hash', 'carrier', 'unrelated', 'missing'):
            with self.subTest(change=change):
                candidate = deepcopy(self.after)
                stock, _, source = candidate['pascal_layers']
                if change == 'hash':
                    source['functions'][0]['baseline_sha256'] = 'bad'
                elif change == 'carrier':
                    source['source_directory'] = 'other'
                elif change == 'unrelated':
                    stock['functions'].clear()
                else:
                    source['functions'].pop()
                with self.assertRaises(Refusal) as error:
                    self.inspect(candidate)
                self.assertEqual(error.exception.code, 'manifest_prefix_changed')

    def test_another_historical_layer_still_cannot_change(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][1]['source_directory'] = 'different'
        with self.assertRaisesRegex(Refusal, 'Previously installed Pascal layers changed'):
            self.inspect(candidate)

    def test_catalog_overlay_protects_the_base_and_all_other_rows(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            (root / CATALOG).parent.mkdir(parents=True)
            unchanged = dict(va=0x402000, ownership_status='frozen_owner')
            rows = [unchanged, *(dict(va=va, ownership_status='frozen_owner') for va in migration.SLOTS)]
            raw = json.dumps(dict(schema=2, input_sha256={}, rows=rows)).encode()
            (root / CATALOG).write_bytes(raw)
            overlay = dict(schema=1, base_sha256=sha256(raw).hexdigest(), ledger_sha256='ledger',
                           accepted_overlay={}, rows=[dict(row, ownership_status='accepted_owner') for row in rows[1:]])
            (root / OVERLAY).write_text(json.dumps(overlay), encoding='utf-8')
            self.assertEqual(load(root)['rows'], [unchanged, *overlay['rows']])
            (root / CATALOG).write_bytes(raw + b' ')
            with self.assertRaisesRegex(ValueError, 'different historical input'):
                load(root)
            (root / CATALOG).write_bytes(raw)
            overlay['rows'].append(unchanged)
            (root / OVERLAY).write_text(json.dumps(overlay), encoding='utf-8')
            with self.assertRaisesRegex(ValueError, 'exactly the two SysUtils slots'):
                load(root)


if __name__ == '__main__':
    unittest.main()
