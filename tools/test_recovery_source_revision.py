"""Source revision v1 admits only declared, exact same-interval replacements of accepted Pascal rows."""
from copy import deepcopy
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project
import recovery_source_revision as revision


class Repository:
    def __init__(self, project):
        self.project = project

    def json_at(self, *_):
        return self.project


def row(va, size, unit='GB_OLD'):
    return dict(va=va, size=size, indexed_bytes=size, file_offset=va - 0x400000, baseline_sha256=f'{va:064x}',
                map_symbol=f'{unit}.F{va:X}', name=f'F{va:X}', unit=unit,
                link_proof=dict(native_va=va, size=size, native_sha256=f'{va:064x}', compiled_va=va + 0x10000))


def replacement(old, unit='GB_NEW'):
    return dict(old, unit=unit, map_symbol=f'{unit}.F{old["va"]:X}',
                link_proof=dict(old['link_proof'], compiled_va=old['va'] + 0x20000))


class SourceRevisionTests(unittest.TestCase):
    def setUp(self):
        self.lever, self.keep = row(0x500000, 40), row(0x500100, 20)
        old = dict(origin='recovered_pascal', module='round-1', source_directory='r1',
                   sources=[dict(path='r1/U.pas', sha256='0' * 64)], functions=[self.lever, self.keep])
        other = dict(origin='recovered_pascal', module='round-2', source_directory='r2', functions=[row(0x600000, 8)])
        self.before = dict(pascal={'functions': []}, pascal_layers=[old, other])
        new = dict(origin='recovered_pascal', module='revision-1', source_directory='rev',
                   source_revision=dict(schema=1, retires=[dict(module='round-1', va=0x500000)]),
                   functions=[replacement(self.lever)])
        self.after = dict(self.before, pascal_layers=[dict(old, functions=[self.keep]), other, new])

    def inspect(self, candidate):
        return inspect_project(Repository(self.before), 'base', candidate)

    def test_declared_exact_revision_is_admitted(self):
        additions, intervals = self.inspect(deepcopy(self.after))
        self.assertEqual([layer['module'] for layer in additions], ['revision-1'])
        self.assertEqual([bounds for bounds, *_ in intervals], [(0x500000, 0x500028)])
        self.assertEqual(revision.retirements(self.before, self.after), {0x500000: (0, 2)})

    def test_unchanged_manifest_is_untouched(self):
        self.assertIs(revision.normalize_previous(self.before, self.before), self.before)
        self.assertEqual(revision.retirements(self.before, self.before), {})

    def test_overlap_without_retirement_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0] = deepcopy(self.before['pascal_layers'][0])
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_undeclared_retirement_is_refused(self):
        candidate = deepcopy(self.after)
        del candidate['pascal_layers'][2]['source_revision']
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_changed_native_hash_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'][0]['link_proof']['native_sha256'] = 'f' * 64
        with self.assertRaisesRegex(Refusal, 'interval'):
            self.inspect(candidate)

    def test_changed_size_or_offset_is_refused(self):
        for key, value in (('size', 41), ('file_offset', 1), ('indexed_bytes', 39), ('baseline_sha256', 'e' * 64)):
            candidate = deepcopy(self.after)
            candidate['pascal_layers'][2]['functions'][0][key] = value
            with self.assertRaises(Refusal, msg=key):
                self.inspect(candidate)

    def test_other_change_to_earlier_layer_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0]['sources'] = []
        with self.assertRaisesRegex(Refusal, 'whole rows'):
            self.inspect(candidate)

    def test_declared_but_not_retired_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_revision']['retires'].append(dict(module='round-2', va=0x600000))
        candidate['pascal_layers'][2]['functions'].append(replacement(row(0x600000, 8)))
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_emptying_a_layer_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][1] = dict(candidate['pascal_layers'][1], functions=[])
        candidate['pascal_layers'][2]['source_revision']['retires'].append(dict(module='round-2', va=0x600000))
        candidate['pascal_layers'][2]['functions'].append(replacement(row(0x600000, 8)))
        with self.assertRaisesRegex(ValueError, 'keep at least one'):  # v1's own rule (tool unchanged)
            revision.retirements(self.before, candidate)
        # owner decision Q-ANONI3 (2026-12-04): the preflight uses source revision v3, which admits a fully retired
        # layer (tools/test_recovery_source_revision_v3.py); v1 and v2 still refuse it
        self.inspect(candidate)

    def test_stock_layer_is_not_a_source_revision(self):
        before = deepcopy(self.before)
        before['pascal_layers'][0]['origin'] = 'stock_dcu'
        after = deepcopy(self.after)
        after['pascal_layers'][0]['origin'] = 'stock_dcu'
        with self.assertRaises(ValueError):
            revision.retirements(before, after)

    def test_ledger_entry_moves_only_its_layer_label(self):
        revised = revision.retirements(self.before, self.after)
        before = dict(va=0x500000, ranges=[[0x500000, 0x500028]], indexed_ranges=[[0x500000, 0x500028]],
                      proof_sources=['experiments/r1/proof.json', revision.label(0)])
        labels = {'experiments/rev/proof.json'}
        good = dict(before, proof_sources=sorted(['experiments/r1/proof.json', 'experiments/rev/proof.json', revision.label(2)]))
        self.assertTrue(revision.revised_entry(before, good, revised, labels))
        for bad in (dict(good, ranges=[[0x500000, 0x500029]]),
                    dict(good, proof_sources=sorted(['experiments/rev/proof.json', revision.label(2)])),
                    dict(good, proof_sources=sorted(['experiments/r1/proof.json', 'experiments/x/proof.json', revision.label(2)])),
                    dict(good, proof_sources=sorted(['experiments/r1/proof.json', 'experiments/rev/proof.json']))):
            self.assertFalse(revision.revised_entry(before, bad, revised, labels))
        other = dict(before, va=0x500100)
        self.assertFalse(revision.revised_entry(other, dict(other, proof_sources=good['proof_sources']), revised, labels))


if __name__ == '__main__':
    unittest.main()
