"""Source extension v1 admits only declared growth of accepted Pascal rows by freshly proved bytes (RULES4)."""
from copy import deepcopy
import hashlib
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project, inspect_ledger
import recovery_source_extension as extension
import recovery_source_revision as revision

BODY = bytes.fromhex('b800000000e8860d0000ffe0c3')  # WS2Stub_WSACleanup with its dead end-RET (13 bytes)
SHA = lambda b: hashlib.sha256(b).hexdigest()


class Repository:
    def __init__(self, project, ledger=None):
        self.project, self.ledger = project, ledger

    def json_at(self, _, path):
        return self.ledger if path == 'recovery/accepted.json' else self.project


def row(va, size, body=None, unit='GB_OLD', profile='d7-basm-indirect-v1'):
    digest = SHA(body[:size]) if body else f'{va:064x}'
    return dict(va=va, size=size, indexed_bytes=0, file_offset=va - 0x400000, baseline_sha256=digest,
                map_symbol=f'{unit}.WS2Stub_{va:X}', name=f'WS2Stub_{va:X}', unit=unit, instructions=3,
                link_proof=dict(cfg_profile=profile, native_va=va, size=size, native_sha256=digest, compiled_va=va + 0x10000))


def grown(old, size, body=None, unit='GB_NEW'):
    new = row(old['va'], size, body, unit, 'd7-basm-indirect-dead-end-ret-v1')
    new['link_proof']['compiled_va'] = old['va'] + 0x20000
    return new


class SourceExtensionTests(unittest.TestCase):
    def setUp(self):
        self.a, self.b, self.keep = row(0x5ADD48, 12, BODY), row(0x5ADD58, 12), row(0x5ADD68, 12)
        old = dict(origin='recovered_pascal', module='round-326', source_directory='r326',
                   sources=[dict(path='r326/U.pas', sha256='0' * 64)], functions=[self.a, self.b, self.keep])
        other = dict(origin='recovered_pascal', module='round-327', source_directory='r327', functions=[row(0x600000, 8)])
        self.before = dict(pascal={'functions': []}, pascal_layers=[old, other])
        self.new_a, self.new_b = grown(self.a, 13, BODY), grown(self.b, 13)
        layer = dict(origin='recovered_pascal', module='round-1980', source_directory='r1980', functions=[self.new_a, self.new_b],
                     source_extension=dict(schema=1, extends=[dict(module='round-326', va=self.a['va'], position=0, row=self.a),
                                                              dict(module='round-326', va=self.b['va'], position=1, row=self.b)]))
        self.after = dict(self.before, pascal_layers=[dict(old, functions=[self.keep]), other, layer])

    def inspect(self, candidate):
        return inspect_project(Repository(self.before), 'base', candidate)

    def test_declared_extension_is_admitted(self):
        additions, intervals = self.inspect(deepcopy(self.after))
        self.assertEqual([layer['module'] for layer in additions], ['round-1980'])
        self.assertEqual([bounds for bounds, *_ in intervals], [(0x5ADD48, 0x5ADD55), (0x5ADD58, 0x5ADD65)])
        found = extension.retirements(self.before, self.after)
        self.assertEqual({va: (i, t) for va, (i, t, _, _) in found.items()}, {0x5ADD48: (0, 2), 0x5ADD58: (0, 2)})
        self.assertEqual(revision.retirements(extension.normalize_previous(self.before, self.after), self.after), {})

    def test_earlier_layer_may_be_left_empty_in_place(self):
        layer = deepcopy(self.after['pascal_layers'][2])
        layer['functions'].append(grown(self.keep, 13))
        layer['source_extension']['extends'].append(dict(module='round-326', va=self.keep['va'], position=2, row=self.keep))
        candidate = dict(self.after, pascal_layers=[dict(self.after['pascal_layers'][0], functions=[]),
                                                    self.after['pascal_layers'][1], layer])
        additions, _ = self.inspect(candidate)
        self.assertEqual(len(additions), 1)

    def test_unchanged_manifest_is_untouched(self):
        self.assertIs(extension.normalize_previous(self.before, self.before), self.before)
        self.assertEqual(extension.retirements(self.before, self.before), {})

    def test_undeclared_drop_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_extension']['extends'].pop()
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_old_row_still_installed_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0]['functions'].insert(0, deepcopy(self.a))
        with self.assertRaisesRegex(ValueError, 'still installed'):
            extension.retirements(self.before, candidate)

    def test_same_or_smaller_size_is_refused(self):
        for size in (12, 11):
            candidate = deepcopy(self.after)
            candidate['pascal_layers'][2]['functions'][0] = grown(self.a, size, BODY)
            with self.assertRaisesRegex(ValueError, 'does not grow'):
                extension.retirements(self.before, candidate)

    def test_identity_changes_are_refused(self):
        for key, value in (('file_offset', 1), ('indexed_bytes', 1), ('name', 'Other')):
            candidate = deepcopy(self.after)
            candidate['pascal_layers'][2]['functions'][0][key] = value
            with self.assertRaisesRegex(ValueError, 'identity'):
                extension.retirements(self.before, candidate)

    def test_declared_row_must_be_the_installed_row(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_extension']['extends'][0]['row']['baseline_sha256'] = '1' * 64
        with self.assertRaisesRegex(ValueError, 'not the installed row'):
            extension.retirements(self.before, candidate)
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_extension']['extends'][0]['position'] = 1
        with self.assertRaisesRegex(ValueError, 'not the installed row'):
            extension.retirements(self.before, candidate)

    def test_link_proof_must_cover_the_new_row(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'][0]['link_proof']['size'] = 12
        with self.assertRaisesRegex(ValueError, 'do not cover'):
            extension.retirements(self.before, candidate)

    def test_unknown_layer_and_bad_declaration_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_extension']['extends'][0]['module'] = 'round-9'
        with self.assertRaisesRegex(ValueError, 'not one earlier layer'):
            extension.retirements(self.before, candidate)
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_extension']['schema'] = 2
        with self.assertRaisesRegex(ValueError, 'Invalid source_extension declaration'):
            extension.retirements(self.before, candidate)

    def test_extension_overlapping_another_row_refused(self):
        # a 20-byte growth of 005ADD48 runs into the kept row 005ADD58's successor 005ADD68 territory: overlap
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'][0] = grown(self.a, 0x5ADD70 - 0x5ADD48)
        candidate['pascal_layers'][2]['functions'][1] = grown(self.b, 12 + 1)
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_prefix(self):
        self.assertTrue(extension.check_prefix(self.a, BODY))
        with self.assertRaisesRegex(ValueError, 'prefix'):
            extension.check_prefix(self.a, BODY[:11] + b'\x90\xc3')
        with self.assertRaisesRegex(ValueError, 'prefix'):
            extension.check_prefix(self.a, BODY[:12])

    def ledger_pair(self):
        def entry(va, end, sources):
            return dict(va=va, ranges=[[va, end]], indexed_ranges=[], proof_sources=sorted(sources))
        old = dict(schema=1, binary_sha256='b', index_sha256='i', denominator={}, experiments=['e326'], experiment_verifiers={'e326': 'v326'},
                   functions=[entry(0x5ADD48, 0x5ADD54, ['e326', 'recovered/project.json:set1']),
                              entry(0x5ADD58, 0x5ADD64, ['e326', 'recovered/project.json:set1']),
                              entry(0x5ADD68, 0x5ADD74, ['e326', 'recovered/project.json:set1'])])
        new = deepcopy(old)
        new['experiments'] = ['e1980', 'e326']
        new['experiment_verifiers'] = {'e326': 'v326', 'e1980': 'v1980'}
        for f in new['functions'][:2]:
            f['ranges'] = [[f['va'], f['va'] + 13]]
            f['proof_sources'] = sorted(['e326', 'e1980', 'recovered/project.json:set3'])
        return old, new

    def test_ledger_entries_grow_with_the_proof_source_move(self):
        old, new = self.ledger_pair()
        extended = extension.retirements(self.before, self.after)
        labels = frozenset({'recovered/project.json:set3'})
        _, fresh = self.inspect(deepcopy(self.after))
        self.assertEqual(inspect_ledger(Repository(self.before, old), 'base', new, fresh, labels, {}, extended), 3)
        with self.assertRaises(Refusal):
            inspect_ledger(Repository(self.before, old), 'base', new, fresh, labels, {}, {})
        for change in ({'ranges': [[0x5ADD48, 0x5ADD56]]}, {'indexed_ranges': [[0x5ADD48, 0x5ADD49]]},
                       {'proof_sources': sorted(['e326', 'e1980', 'recovered/project.json:set3', 'elsewhere'])},
                       {'proof_sources': sorted(['e326', 'e1980'])}):
            bad = deepcopy(new)
            bad['functions'][0].update(change)
            with self.assertRaises(Refusal):
                inspect_ledger(Repository(self.before, old), 'base', bad, fresh, labels, {}, extended)

    def test_revise_returns_the_accepted_entries(self):
        old, new = self.ledger_pair()
        labels = frozenset({'recovered/project.json:set3', 'e1980'})
        manifest, ledger = extension.revise(self.before, self.after, old, new, labels)
        self.assertEqual(ledger['functions'], old['functions'])
        self.assertEqual(manifest['pascal_layers'][0]['functions'], [self.keep])

    def test_pre_extension_view(self):
        view = extension.pre_extension_manifest(self.after)
        self.assertEqual(view, self.before)
        layer = self.after['pascal_layers'][2]
        both = dict(self.after, pascal_layers=self.after['pascal_layers'][:2] + [dict(layer, functions=layer['functions'] + [row(0x700000, 4)])])
        view = extension.pre_extension_manifest(both)
        self.assertEqual(view['pascal_layers'][2]['functions'], [row(0x700000, 4)])
        self.assertNotIn('source_extension', view['pascal_layers'][2])

    def test_composes_with_a_source_revision(self):
        # the same transition also revises 005ADD68 at its identical interval (v1): both normalizers, extension first
        rev = dict(origin='recovered_pascal', module='revision-1', source_directory='rev',
                   source_revision=dict(schema=1, retires=[dict(module='round-326', va=self.keep['va'])]),
                   functions=[dict(self.keep, unit='GB_REV', link_proof=dict(self.keep['link_proof'], compiled_va=1))])
        base = deepcopy(self.before)
        base['pascal_layers'][0]['functions'].append(row(0x5ADD78, 12))
        cut = dict(base['pascal_layers'][0], functions=[row(0x5ADD78, 12)])
        candidate = dict(base, pascal_layers=[cut, base['pascal_layers'][1], self.after['pascal_layers'][2], rev])
        additions, _ = inspect_project(Repository(base), 'base', candidate)
        self.assertEqual([layer['module'] for layer in additions], ['round-1980', 'revision-1'])


if __name__ == '__main__':
    unittest.main()
