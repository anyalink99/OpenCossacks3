"""Source absorption v1 admits only declared accepted fragment rows inside a freshly proved whole routine (wave 13)."""
from copy import deepcopy
import hashlib
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project, inspect_ledger
import recovery_source_absorption as absorption
import recovery_source_extension as extension
import recovery_source_revision as revision

# TFGVertexIndexList.TriangleCount 0x506734 (87 bytes); the round-168 fragment sub_0050675B is its bytes 0x27..0x36
BODY = bytes.fromhex('8bc833c08a412083f8047748ff2485476750005b6750006a6750005b6750006a6750007a6750008b411c8b4008b9030000'
                     '0099f7f9c38b411c8b400883e80285c07d1333c0c38b411c8b4008d1f8790683d000c333c0c3')
HOST, FRAG = 0x506734, 0x50675B
SHA = lambda b: hashlib.sha256(b).hexdigest()


class Repository:
    def __init__(self, project, ledger=None):
        self.project, self.ledger = project, ledger

    def json_at(self, _, path):
        return self.ledger if path == 'recovery/accepted.json' else self.project


def row(va, size, body=None, unit='GB_OLD', name=None, start=0, profile=None):
    digest = SHA(body[start:start + size]) if body else f'{va:064x}'
    proof = dict(native_va=va, size=size, native_sha256=digest, compiled_va=va + 0x10000)
    if profile:
        proof['cfg_profile'] = profile
    return dict(va=va, size=size, indexed_bytes=0, file_offset=va - 0x400C00, baseline_sha256=digest,
                map_symbol=f'{unit}.{name or "sub_%08X" % va}', name=name or 'sub_%08X' % va, unit=unit, instructions=3,
                link_proof=proof)


class SourceAbsorptionTests(unittest.TestCase):
    def setUp(self):
        self.frag = row(FRAG, 15, BODY, start=FRAG - HOST)
        self.other, self.keep = row(0x404DC7, 6), row(0x880310, 18)
        old = dict(origin='recovered_pascal', module='round-168', source_directory='r168',
                   sources=[dict(path='r168/U.pas', sha256='0' * 64)], functions=[self.keep, self.other, self.frag])
        neighbour = dict(origin='recovered_pascal', module='round-7', source_directory='r7', functions=[row(0x50678C, 9)])
        self.before = dict(pascal={'functions': []}, pascal_layers=[old, neighbour])
        self.host = row(HOST, 87, BODY, unit='OSWVectorFileObjects', name='TriangleCount', profile='d7-guarded-dense-case-v1')
        self.layer = dict(origin='recovered_pascal', module='round-353', source_directory='r353', functions=[self.host],
                          source_absorption=dict(schema=1, absorbs=[dict(module='round-168', va=FRAG, position=2, row=self.frag)]))
        self.after = dict(self.before, pascal_layers=[dict(old, functions=[self.keep, self.other]), neighbour, self.layer])

    def inspect(self, candidate, base=None):
        return inspect_project(Repository(base or self.before), 'base', candidate)

    def test_declared_absorption_is_admitted(self):
        additions, intervals = self.inspect(deepcopy(self.after))
        self.assertEqual([layer['module'] for layer in additions], ['round-353'])
        self.assertEqual([bounds for bounds, *_ in intervals], [(HOST, HOST + 87)])
        found = absorption.retirements(self.before, self.after)
        self.assertEqual({va: (i, t, new['va']) for va, (i, t, _, new) in found.items()}, {FRAG: (0, 2, HOST)})
        self.assertEqual(revision.retirements(absorption.normalize_previous(self.before, self.after), self.after), {})
        self.assertEqual(extension.retirements(self.before, self.after), {})

    def test_several_fragments_and_an_emptied_layer(self):
        # sub_00518410 shape: four case branches of one routine, one of them the last row of its layer
        body = bytes(range(92))
        frags = [row(0x51843F + 12 * k, 6, body, start=0x2F + 12 * k) for k in range(4)]
        a = dict(origin='recovered_pascal', module='round-179', source_directory='r179', functions=[frags[0]])
        b = dict(origin='recovered_pascal', module='round-151', source_directory='r151', functions=[row(0x600000, 4)] + frags[1:])
        before = dict(pascal={'functions': []}, pascal_layers=[a, b])
        host = row(0x518410, 92, body, unit='U176', name='sub_00518410')
        absorbs = [dict(module='round-179', va=frags[0]['va'], position=0, row=frags[0])] + \
                  [dict(module='round-151', va=f['va'], position=k + 1, row=f) for k, f in enumerate(frags[1:])]
        layer = dict(origin='recovered_pascal', module='round-354', source_directory='r354', functions=[host],
                     source_absorption=dict(schema=1, absorbs=absorbs))
        after = dict(before, pascal_layers=[dict(a, functions=[]), dict(b, functions=[row(0x600000, 4)]), layer])
        additions, _ = self.inspect(after, before)
        self.assertEqual(len(additions), 1)
        self.assertEqual(set(absorption.retirements(before, after)), {f['va'] for f in frags})
        self.assertEqual(absorption.pre_absorption_manifest(after), before)

    def test_unchanged_manifest_is_untouched(self):
        self.assertIs(absorption.normalize_previous(self.before, self.before), self.before)
        self.assertEqual(absorption.retirements(self.before, self.before), {})
        self.assertEqual(absorption.absorbing(self.before), {})

    def test_undeclared_drop_is_refused(self):
        candidate = deepcopy(self.after)
        del candidate['pascal_layers'][2]['source_absorption']
        with self.assertRaises(Refusal):
            self.inspect(candidate)
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0]['functions'].pop()  # 0x404DC7 dropped as well, undeclared
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_old_row_still_installed_is_refused(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][0]['functions'].append(deepcopy(self.frag))
        with self.assertRaisesRegex(ValueError, 'still installed'):
            absorption.retirements(self.before, candidate)

    def test_row_not_wholly_inside_is_refused(self):
        for va, size in ((HOST, 0x27), (HOST + 0x28, 0x10), (HOST + 0x30, 0x20)):  # shorter / ends at 0x50675B+... / runs past
            candidate = deepcopy(self.after)
            candidate['pascal_layers'][2]['functions'] = [row(va, size)]
            with self.assertRaisesRegex(ValueError, 'wholly inside|own VA'):
                absorption.retirements(self.before, candidate)

    def test_same_va_is_extension_not_absorption(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'] = [row(FRAG, 0x30, BODY, start=FRAG - HOST)]
        with self.assertRaisesRegex(ValueError, 'own VA'):
            absorption.retirements(self.before, candidate)

    def test_indexed_or_misplaced_rows_are_refused(self):
        for key, value, message in (('indexed_bytes', 15, 'indexed bytes'), ('file_offset', 1, 'File offsets')):
            frag = dict(deepcopy(self.frag), **{key: value})
            before = deepcopy(self.before)
            before['pascal_layers'][0]['functions'][2] = frag
            candidate = deepcopy(self.after)
            candidate['pascal_layers'][2]['source_absorption']['absorbs'][0]['row'] = frag
            with self.assertRaisesRegex(ValueError, message):
                absorption.retirements(before, candidate)

    def test_declared_row_must_be_the_installed_row(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_absorption']['absorbs'][0]['row']['baseline_sha256'] = '1' * 64
        with self.assertRaisesRegex(ValueError, 'not the installed row'):
            absorption.retirements(self.before, candidate)
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_absorption']['absorbs'][0]['position'] = 1
        with self.assertRaisesRegex(ValueError, 'not the installed row'):
            absorption.retirements(self.before, candidate)

    def test_link_proofs_must_cover_their_rows(self):
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'][0]['link_proof']['size'] = 86
        with self.assertRaisesRegex(ValueError, 'do not cover'):
            absorption.retirements(self.before, candidate)
        before = deepcopy(self.before)
        before['pascal_layers'][0]['functions'][2]['link_proof']['native_va'] = HOST
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['source_absorption']['absorbs'][0]['row'] = before['pascal_layers'][0]['functions'][2]
        with self.assertRaisesRegex(ValueError, 'do not cover'):
            absorption.retirements(before, candidate)

    def test_unknown_layer_and_bad_declarations_are_refused(self):
        for change, message in ((lambda d: d['absorbs'][0].update(module='round-9'), 'not one earlier layer'),
                                (lambda d: d.update(schema=2), 'Invalid source_absorption declaration'),
                                (lambda d: d.update(absorbs=[]), 'Invalid source_absorption declaration'),
                                (lambda d: d['absorbs'][0].update(extra=1), 'Invalid source_absorption entry'),
                                (lambda d: d['absorbs'].append(deepcopy(d['absorbs'][0])), 'declared twice')):
            candidate = deepcopy(self.after)
            change(candidate['pascal_layers'][2]['source_absorption'])
            with self.assertRaisesRegex(ValueError, message):
                absorption.retirements(self.before, candidate)
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['origin'] = 'stock_dcu'
        with self.assertRaisesRegex(ValueError, 'must be recovered_pascal'):
            absorption.retirements(self.before, candidate)

    def test_absorbing_row_overlapping_another_installed_row_is_refused(self):
        # 0x506734 grown to 0x506790 runs into round 7's 0x50678C, which is not absorbed
        candidate = deepcopy(self.after)
        candidate['pascal_layers'][2]['functions'] = [row(HOST, 0x5C)]
        with self.assertRaises(Refusal):
            self.inspect(candidate)

    def test_slice(self):
        self.assertTrue(absorption.check_slice(self.frag, self.host, BODY))
        changed = bytearray(BODY)
        changed[FRAG - HOST + 3] ^= 1
        for body in (bytes(changed), BODY[:-1], BODY + b'\x90', BODY[1:] + b'\xc3'):
            with self.assertRaisesRegex(ValueError, 'slice'):
                absorption.check_slice(self.frag, self.host, body)

    def ledger_pair(self):
        def entry(va, end, sources, indexed=()):
            return dict(va=va, ranges=[[va, end]], indexed_ranges=list(indexed), proof_sources=sorted(sources))
        old = dict(schema=1, binary_sha256='b', index_sha256='i', denominator={}, experiments=['e168'], experiment_verifiers={'e168': 'v168'},
                   functions=[entry(0x404DC7, 0x404DCD, ['e168', 'recovered/project.json:set1']),
                              entry(FRAG, FRAG + 15, ['e168', 'recovered/project.json:set1']),
                              entry(0x50678C, 0x506795, ['e7', 'recovered/project.json:set2'], [[0x50678C, 0x506795]]),
                              entry(0x880310, 0x880322, ['e168', 'recovered/project.json:set1'])])
        new = deepcopy(old)
        new['experiments'] = ['e168', 'e353']
        new['experiment_verifiers'] = {'e168': 'v168', 'e353': 'v353'}
        new['functions'][1] = entry(HOST, HOST + 87, ['e168', 'e353', 'recovered/project.json:set3'])
        return old, new

    def check_ledger(self, new, absorbed, old=None):
        old = old or self.ledger_pair()[0]
        labels = frozenset({'recovered/project.json:set3'})
        _, fresh = self.inspect(deepcopy(self.after))
        return inspect_ledger(Repository(self.before, old), 'base', new, fresh, labels, {}, {}, absorbed)

    def test_ledger_entry_is_retired_into_the_new_one(self):
        _, new = self.ledger_pair()
        absorbed = absorption.retirements(self.before, self.after)
        self.assertEqual(self.check_ledger(new, absorbed), 4)
        with self.assertRaises(Refusal):
            self.check_ledger(new, {})
        bad = deepcopy(new)
        bad['functions'].insert(1, dict(va=FRAG, ranges=[[FRAG, FRAG + 15]], indexed_ranges=[],
                                        proof_sources=['e168', 'recovered/project.json:set1']))
        bad['functions'][2]['ranges'] = [[HOST, FRAG], [FRAG + 15, HOST + 87]]
        with self.assertRaises(Refusal):  # the old entry left in place: no transition
            self.check_ledger(bad, absorbed)
        for change in ({'ranges': [[HOST, HOST + 88]]}, {'ranges': [[HOST, FRAG], [FRAG + 15, HOST + 87]]},
                       {'proof_sources': sorted(['e353', 'recovered/project.json:set3'])},
                       {'proof_sources': sorted(['e168', 'e353'])},
                       {'proof_sources': ['recovered/project.json:set3', 'e168', 'e353']}):
            bad = deepcopy(new)
            bad['functions'][1].update(change)
            with self.assertRaises(Refusal, msg=str(change)):
                self.check_ledger(bad, absorbed)
        old, new = self.ledger_pair()
        old['functions'][1]['indexed_ranges'] = [[FRAG, FRAG + 15]]
        with self.assertRaises(Refusal):
            self.check_ledger(new, absorbed, old)

    def test_fold_retires_the_entry_into_its_host(self):
        functions = {HOST: dict(va=HOST, ranges=[[HOST, HOST + 87]], indexed_ranges=[], proof_sources=['e353', 'recovered/project.json:set3']),
                     FRAG: dict(va=FRAG, ranges=[[FRAG, FRAG + 15]], indexed_ranges=[], proof_sources=['e168']),
                     0x880310: dict(va=0x880310, ranges=[[0x880310, 0x880322]], indexed_ranges=[], proof_sources=['e168'])}
        self.assertEqual(absorption.fold(functions, self.after), 1)
        self.assertEqual(sorted(functions), [HOST, 0x880310])
        self.assertEqual(sorted(set(functions[HOST]['proof_sources'])), ['e168', 'e353', 'recovered/project.json:set3'])
        self.assertEqual(sorted(map(tuple, functions[HOST]['ranges'])), [(HOST, HOST + 87), (FRAG, FRAG + 15)])
        self.assertEqual(absorption.fold(functions, self.after), 0)
        untouched = {FRAG: dict(va=FRAG, ranges=[[FRAG, FRAG + 15]], indexed_ranges=[], proof_sources=['e168'])}
        self.assertEqual(absorption.fold(untouched, self.before), 0)
        self.assertIn(FRAG, untouched)
        stray = {HOST: dict(va=HOST, ranges=[[HOST, HOST + 87]], indexed_ranges=[], proof_sources=[]),
                 FRAG: dict(va=FRAG, ranges=[[FRAG, FRAG + 0x40]], indexed_ranges=[], proof_sources=['e168'])}
        with self.assertRaisesRegex(ValueError, 'not wholly inside'):
            absorption.fold(stray, self.after)
        with self.assertRaisesRegex(ValueError, 'no ledger entry'):
            absorption.fold({FRAG: dict(va=FRAG, ranges=[[FRAG, FRAG + 15]], indexed_ranges=[], proof_sources=[])}, self.after)

    def test_pre_absorption_view(self):
        self.assertEqual(absorption.pre_absorption_manifest(self.after), self.before)
        layer = self.after['pascal_layers'][2]
        both = dict(self.after, pascal_layers=self.after['pascal_layers'][:2] + [dict(layer, functions=layer['functions'] + [row(0x700000, 4)])])
        view = absorption.pre_absorption_manifest(both)
        self.assertEqual(view['pascal_layers'][2]['functions'], [row(0x700000, 4)])
        self.assertNotIn('source_absorption', view['pascal_layers'][2])

    def test_composes_with_a_source_revision(self):
        # the same transition also revises 0x880310 at its identical interval (v1): both normalizers, absorption first
        rev = dict(origin='recovered_pascal', module='revision-1', source_directory='rev',
                   source_revision=dict(schema=1, retires=[dict(module='round-168', va=self.keep['va'])]),
                   functions=[dict(self.keep, unit='GB_REV', link_proof=dict(self.keep['link_proof'], compiled_va=1))])
        cut = dict(self.before['pascal_layers'][0], functions=[self.other])
        candidate = dict(self.before, pascal_layers=[cut, self.before['pascal_layers'][1], self.layer, rev])
        additions, _ = inspect_project(Repository(self.before), 'base', candidate)
        self.assertEqual([layer['module'] for layer in additions], ['round-353', 'revision-1'])


if __name__ == '__main__':
    unittest.main()
