"""Source revision v3 (owner decision Q-ANONI3, 2026-12-04): a revision may retire every row of an earlier Pascal layer;
record v4 builds such rounds. Every other condition stays v2's / v1's."""
from copy import deepcopy
import hashlib
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project
import recovery_preflight
import recovery_source_revision as revision_v1
import recovery_source_revision_v2 as revision_v2
import recovery_source_revision_v3 as revision
import recovery_source_revision_history_v3 as history_v3
import recovery_source_revision_history_v4 as history


class Repository:
    def __init__(self, project):
        self.project = project

    def json_at(self, *_):
        return self.project


def row(va, size, unit='GB_OLD'):
    return dict(va=va, size=size, indexed_bytes=size, file_offset=va - 0x400000, baseline_sha256=f'{va:064x}',
                map_symbol=f'{unit}.F{va:X}', name=f'F{va:X}', unit=unit,
                link_proof=dict(native_va=va, size=size, native_sha256=f'{va:064x}', compiled_va=va + 0x10000,
                                compiled_sha256=f'{va + 1:064x}'))


def replacement(old, unit, shift):
    return dict(old, unit=unit, map_symbol=f'{unit}.F{old["va"]:X}',
                link_proof=dict(old['link_proof'], compiled_va=old['va'] + shift, compiled_sha256=f'{shift:064x}'))


def declare(*items):
    return dict(schema=1, retires=[dict(module=m, va=va) for m, va in items])


class FullyRetiredLayerTests(unittest.TestCase):
    """BASE: round-203 (w: its only row, like 0x51323C of game-template-bodies-203), round-270 (x, k). Candidate: rev
    (unit OSWSoundFileObjects) retires 203:w and installs it again; round-203 stays in place with no rows."""

    def setUp(self):
        self.w, self.x, self.k = row(0x51323C, 59), row(0x70444C, 190), row(0x500000, 8)
        self.r203 = dict(origin='recovered_pascal', module='round-203', source_directory='r203', functions=[self.w])
        self.r270 = dict(origin='recovered_pascal', module='round-270', source_directory='r270',
                         functions=[self.x, self.k])
        self.before = dict(pascal={'functions': []}, pascal_layers=[self.r203, self.r270])
        self.rev = dict(origin='recovered_pascal', module='rev', source_directory='rev',
                        source_revision=declare(('round-203', self.w['va'])),
                        functions=[replacement(self.w, 'OSWSoundFileObjects', 0x20000)])
        self.after = dict(self.before, pascal_layers=[dict(self.r203, functions=[]), self.r270, self.rev])

    def inspect(self, candidate):
        return inspect_project(Repository(self.before), 'base', candidate)

    def test_preflight_uses_v3(self):
        self.assertIs(recovery_preflight.source_revision, revision)
        self.assertEqual(revision.v2.V1_SHA256, revision_v2.V1_SHA256)

    def test_fully_retired_layer_is_admitted(self):
        self.assertEqual(revision.fully_retired(self.before, self.after), [0])
        self.assertEqual(revision.retirements(self.before, self.after), {self.w['va']: (0, 2)})
        normalized = revision.normalize_previous(self.before, self.after)
        self.assertEqual(normalized['pascal_layers'], self.after['pascal_layers'][:2])
        additions, _ = self.inspect(deepcopy(self.after))
        self.assertEqual([layer['module'] for layer in additions], ['rev'])

    def test_v1_and_v2_refuse_it(self):
        for old in (revision_v1, revision_v2):
            with self.assertRaisesRegex(ValueError, 'keep at least one'):
                old.retirements(self.before, self.after)

    def test_with_a_partial_revision_in_the_same_layer(self):
        both = deepcopy(self.after)
        both['pascal_layers'][1]['functions'] = [self.k]
        both['pascal_layers'][2]['source_revision'] = declare(('round-203', self.w['va']), ('round-270', self.x['va']))
        both['pascal_layers'][2]['functions'].append(replacement(self.x, 'OSWSoundFileObjects', 0x20000))
        self.assertEqual(revision.retirements(self.before, both), {self.w['va']: (0, 2), self.x['va']: (1, 2)})
        self.inspect(both)

    def test_two_layers_fully_retired(self):
        both = deepcopy(self.after)
        both['pascal_layers'][1]['functions'] = []
        both['pascal_layers'][2]['source_revision'] = declare(('round-203', self.w['va']), ('round-270', self.x['va']),
                                                              ('round-270', self.k['va']))
        both['pascal_layers'][2]['functions'] += [replacement(self.x, 'U', 1), replacement(self.k, 'U', 2)]
        self.assertEqual(revision.retirements(self.before, both),
                         {self.w['va']: (0, 2), self.x['va']: (1, 2), self.k['va']: (1, 2)})

    def test_without_a_fully_retired_layer_v3_is_v2(self):
        partial = deepcopy(self.after)
        partial['pascal_layers'][0] = self.r203
        partial['pascal_layers'][1]['functions'] = [self.k]
        partial['pascal_layers'][2] = dict(self.rev, source_revision=declare(('round-270', self.x['va'])),
                                           functions=[replacement(self.x, 'U', 1)])
        self.assertEqual(revision.fully_retired(self.before, partial), [])
        self.assertEqual(revision.retirements(self.before, partial), revision_v2.retirements(self.before, partial))
        self.assertEqual(revision.normalize_previous(self.before, partial),
                         revision_v2.normalize_previous(self.before, partial))
        self.assertEqual(revision.retirements(self.before, self.before), {})

    def test_ledger_moves_to_the_declaring_layer(self):
        revised = revision.retirements(self.before, self.after)
        entry = dict(va=self.w['va'], ranges=[[self.w['va'], self.w['va'] + 59]],
                     proof_sources=['decomp/experiments/round-203/proof.json', 'recovered/project.json:set1'])
        moved = dict(entry, proof_sources=sorted(['decomp/experiments/round-203/proof.json',
                                                  'decomp/experiments/rev/proof.json', 'recovered/project.json:set3']))
        self.assertTrue(revision.revised_entry(entry, moved, revised, {'decomp/experiments/rev/proof.json'}))
        stale = dict(entry, proof_sources=sorted(entry['proof_sources'] + ['recovered/project.json:set2']))
        self.assertFalse(revision.revised_entry(entry, stale, revised, set()))

    # ---------------------------------------------------------------- negatives: every other condition stays

    def test_emptied_layer_that_changes_otherwise_is_refused(self):
        changed = deepcopy(self.after)
        changed['pascal_layers'][0]['source_directory'] = 'other'
        with self.assertRaisesRegex(ValueError, 'only drop whole rows'):
            revision.retirements(self.before, changed)
        with self.assertRaises(Refusal):
            self.inspect(changed)

    def test_undeclared_row_is_refused(self):
        two = deepcopy(self.before)
        extra = row(0x513280, 12)
        two['pascal_layers'][0]['functions'].append(extra)
        with self.assertRaisesRegex(ValueError, 'without a declared revision'):
            revision.retirements(two, self.after)
        with self.assertRaises(Refusal):
            inspect_project(Repository(two), 'base', deepcopy(self.after))

    def test_emptied_without_any_revision_is_refused(self):
        bare = dict(self.after, pascal_layers=self.after['pascal_layers'][:2])
        with self.assertRaisesRegex(ValueError, 'without a declared revision'):
            revision.retirements(self.before, bare)
        with self.assertRaises(Refusal):
            self.inspect(bare)

    def test_declared_row_not_installed_is_refused(self):
        missing = deepcopy(self.after)
        missing['pascal_layers'][2]['functions'] = [row(0x600000, 8)]
        with self.assertRaisesRegex(ValueError, 'does not install'):
            revision.retirements(self.before, missing)

    def test_changed_interval_is_refused(self):
        for key, value in (('size', 60), ('indexed_bytes', 0), ('file_offset', 1), ('baseline_sha256', 'e' * 64)):
            moved = deepcopy(self.after)
            moved['pascal_layers'][2]['functions'][0][key] = value
            with self.assertRaisesRegex(ValueError, 'interval', msg=key):
                revision.retirements(self.before, moved)
        for key, value in (('native_va', 1), ('size', 60), ('native_sha256', 'e' * 64)):
            moved = deepcopy(self.after)
            moved['pascal_layers'][2]['functions'][0]['link_proof'][key] = value
            with self.assertRaisesRegex(ValueError, 'interval', msg=key):
                revision.retirements(self.before, moved)

    def test_declared_twice_is_refused(self):
        twice = deepcopy(self.after)
        twice['pascal_layers'].append(dict(self.rev, module='rev-2', source_directory='rev-2'))
        with self.assertRaisesRegex(ValueError, 'declared twice'):
            revision.retirements(self.before, twice)
        doubled = deepcopy(self.after)
        doubled['pascal_layers'][2]['source_revision'] = declare(('round-203', self.w['va']), ('round-203', self.w['va']))
        with self.assertRaisesRegex(ValueError, 'declared twice'):
            revision.retirements(self.before, doubled)

    def test_invalid_entry_and_origin_are_refused(self):
        bad = deepcopy(self.after)
        bad['pascal_layers'][2]['source_revision']['retires'][0]['extra'] = 1
        with self.assertRaisesRegex(ValueError, 'Invalid source_revision entry'):
            revision.retirements(self.before, bad)
        foreign = deepcopy(self.after)
        foreign['pascal_layers'][2]['origin'] = 'recovered_dcu'
        with self.assertRaisesRegex(ValueError, 'recovered_pascal'):
            revision.retirements(self.before, foreign)

    def test_ambiguous_module_is_refused(self):
        twin = deepcopy(self.before)
        twin['pascal_layers'].append(dict(self.r203, source_directory='twin', functions=[row(0x700000, 4)]))
        after = deepcopy(self.after)
        after['pascal_layers'].insert(2, twin['pascal_layers'][2])
        with self.assertRaisesRegex(ValueError, 'not one addressable layer'):
            revision.retirements(twin, after)

    def test_other_declarations_keep_v1_checks(self):
        other = deepcopy(self.after)
        other['pascal_layers'][2]['source_revision'] = declare(('round-203', self.w['va']), ('round-270', self.x['va']))
        with self.assertRaisesRegex(ValueError, 'does not install'):  # x declared but not installed: v1 refuses
            revision.retirements(self.before, other)
        undeclared = deepcopy(self.after)
        undeclared['pascal_layers'][1]['functions'] = [self.x]  # k dropped from a partly revised layer, undeclared
        with self.assertRaisesRegex(ValueError, 'without a declared revision'):
            revision.retirements(self.before, undeclared)
        with self.assertRaises(Refusal):
            self.inspect(undeclared)

    def test_appended_layer_still_cannot_be_emptied_by_a_chain(self):
        chain = deepcopy(self.after)
        chain['pascal_layers'][2]['functions'] = []
        chain['pascal_layers'].append(dict(self.rev, module='rev-b', source_directory='rev-b',
                                           source_revision=declare(('rev', self.w['va']))))
        with self.assertRaises(ValueError):
            revision.retirements(self.before, chain)

    def test_already_empty_layer_is_not_fully_retired(self):
        empty = dict(self.before, pascal_layers=[dict(self.r203, functions=[]), self.r270])
        self.assertEqual(revision.fully_retired(empty, dict(empty, pascal_layers=empty['pascal_layers'] + [self.rev])), [])


class RecordV4Tests(unittest.TestCase):
    def test_pins_and_binding(self):
        data = (Path(history.__file__).parent / 'recovery_source_revision_history_v3.py').read_bytes()
        self.assertEqual(hashlib.sha256(data).hexdigest(), history.V3_SHA256)
        self.assertIs(history.v3.v1.revision.retirements, revision.retirements)
        self.assertIs(history_v3.v1.revision.retirements, revision_v1.retirements)  # the imported v3 is untouched
        self.assertEqual(history.v3.v1.revision.FIELD, revision_v1.FIELD)
        self.assertIs(history.v3.v1.SCHEMA, history_v3.v1.SCHEMA)

    def test_pre_revision_view_restores_the_emptied_layer_in_place(self):
        w = row(0x51323C, 59)
        r203 = dict(origin='recovered_pascal', module='round-203', functions=[])
        k = dict(origin='recovered_pascal', module='round-270', functions=[row(0x500000, 8)])
        rev = dict(origin='recovered_pascal', module='rev', source_revision=declare(('round-203', w['va'])),
                   functions=[replacement(w, 'OSWSoundFileObjects', 0x20000)])
        manifest = dict(pascal={'functions': []}, pascal_layers=[r203, k, rev])
        record = dict(revisions=[dict(commit='c', parent='p', subject='s', layer='rev', retired=[
            dict(module='round-203', va=w['va'], position=0, proof='decomp/experiments/round-203/proof.json',
                 proof_sha256='0' * 64, row=w)])])
        view = history.pre_revision_manifest(manifest, record)
        self.assertEqual(view['pascal_layers'], [dict(r203, functions=[w]), k])
        bad = deepcopy(record)
        bad['revisions'][0]['retired'][0]['row'] = dict(w, size=60)
        with self.assertRaisesRegex(ValueError, 'native identity'):
            history.pre_revision_manifest(manifest, bad)


if __name__ == '__main__':
    unittest.main(verbosity=2)
