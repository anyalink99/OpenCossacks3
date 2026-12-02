"""Source revision v2: v1 plus chained revisions inside one unpublished transition, and the chained record (v2)."""
from copy import deepcopy
import hashlib
import json
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
from recovery_coordination import Refusal
from recovery_preflight import inspect_project
import recovery_source_revision as revision_v1
import recovery_source_revision_v2 as revision
import recovery_source_revision_history_v2 as history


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


class ChainedTransitionTests(unittest.TestCase):
    """BASE: round-270 (x, k1), round-277 (z, k2). Candidate: rev-a retires 270:x and 277:z but installs only z; rev-b
    retires rev-a:x and installs it (the XDScriptSteamAPP / XDScriptSteamAPPProgress split)."""

    def setUp(self):
        self.x, self.k1, self.z, self.k2 = row(0x70444C, 190), row(0x500000, 8), row(0x705024, 712), row(0x600000, 8)
        r270 = dict(origin='recovered_pascal', module='round-270', functions=[self.x, self.k1])
        r277 = dict(origin='recovered_pascal', module='round-277', functions=[self.z, self.k2])
        self.before = dict(pascal={'functions': []}, pascal_layers=[r270, r277])
        self.rev_a = dict(origin='recovered_pascal', module='rev-a', source_directory='a',
                          source_revision=declare(('round-270', self.x['va']), ('round-277', self.z['va'])),
                          functions=[replacement(self.z, 'XA', 0x20000)])
        self.rev_b = dict(origin='recovered_pascal', module='rev-b', source_directory='b',
                          source_revision=declare(('rev-a', self.x['va'])),
                          functions=[replacement(self.x, 'XA', 0x30000)])
        self.after = dict(self.before, pascal_layers=[dict(r270, functions=[self.k1]), dict(r277, functions=[self.k2]),
                                                      self.rev_a, self.rev_b])

    def inspect(self, candidate):
        return inspect_project(Repository(self.before), 'base', candidate)

    def test_chain_is_admitted_and_points_at_the_last_layer(self):
        self.assertEqual(revision.retirements(self.before, self.after), {self.x['va']: (0, 3), self.z['va']: (1, 2)})
        additions, intervals = self.inspect(deepcopy(self.after))
        self.assertEqual([layer['module'] for layer in additions], ['rev-a', 'rev-b'])
        normalized = revision.normalize_previous(self.before, self.after)
        self.assertEqual(normalized['pascal_layers'], self.after['pascal_layers'][:2])

    def test_v1_refuses_the_chain(self):
        with self.assertRaisesRegex(ValueError, 'does not install'):
            revision_v1.retirements(self.before, self.after)

    def test_without_links_v2_is_v1(self):
        single = dict(self.after, pascal_layers=self.after['pascal_layers'][:2] + [
            dict(self.rev_a, functions=[replacement(self.z, 'XA', 0x20000), replacement(self.x, 'XA', 0x20000)])])
        self.assertEqual(revision.retirements(self.before, single), revision_v1.retirements(self.before, single))
        self.assertEqual(revision.normalize_previous(self.before, single),
                         revision_v1.normalize_previous(self.before, single))
        self.assertEqual(revision.retirements(self.before, self.before), {})

    def test_unrecorded_change_of_the_earlier_layer_is_refused(self):
        dropped = dict(self.after, pascal_layers=self.after['pascal_layers'][:3])  # no later declaration takes x
        with self.assertRaisesRegex(ValueError, 'does not install'):
            revision.retirements(self.before, dropped)
        with self.assertRaises(Refusal):
            self.inspect(dropped)

    def test_row_retired_twice_is_refused(self):
        twice = deepcopy(self.after)
        twice['pascal_layers'].append(dict(self.rev_b, module='rev-c', source_directory='c'))
        with self.assertRaisesRegex(ValueError, 'declared twice'):
            revision.retirements(self.before, twice)

    def test_emptied_layer_is_refused(self):
        emptied = deepcopy(self.after)
        emptied['pascal_layers'][2]['functions'] = []
        emptied['pascal_layers'][3]['source_revision'] = declare(('rev-a', self.x['va']), ('rev-a', self.z['va']))
        emptied['pascal_layers'][3]['functions'].append(replacement(self.z, 'XA', 0x30000))
        with self.assertRaisesRegex(ValueError, 'empties'):
            revision.retirements(self.before, emptied)

    def test_published_layer_is_not_a_chain(self):
        # rev-a published (in BASE): taking x from it is v1's ordinary revision, with v1's conditions
        base = dict(self.before, pascal_layers=self.after['pascal_layers'][:2]
                    + [dict(self.rev_a, functions=[replacement(self.z, 'XA', 0x20000), replacement(self.x, 'XA', 0x20000)])])
        ordinary = dict(base, pascal_layers=base['pascal_layers'][:2]
                        + [dict(base['pascal_layers'][2], functions=[replacement(self.z, 'XA', 0x20000)]), self.rev_b])
        self.assertEqual(revision.retirements(base, ordinary), revision_v1.retirements(base, ordinary))
        touched = deepcopy(ordinary)
        touched['pascal_layers'][2]['source_revision'] = declare(('round-277', self.z['va']))
        with self.assertRaisesRegex(ValueError, 'only drop whole rows'):
            revision.retirements(base, touched)
        published = deepcopy(self.after)
        published['pascal_layers'][3]['source_revision'] = declare(('round-270', self.x['va']))
        with self.assertRaisesRegex(ValueError, 'does not install'):  # rev-a still declares x: v1 refuses
            revision.retirements(self.before, published)

    def test_link_to_a_layer_that_still_installs_the_row_is_refused(self):
        both = deepcopy(self.after)
        both['pascal_layers'][2]['functions'].append(replacement(self.x, 'XA', 0x20000))
        with self.assertRaisesRegex(ValueError, 'still installs'):
            revision.retirements(self.before, both)

    def test_link_to_a_row_the_earlier_layer_did_not_revise_is_refused(self):
        foreign = deepcopy(self.after)
        foreign['pascal_layers'][3]['source_revision'] = declare(('rev-a', self.k1['va']))
        with self.assertRaisesRegex(ValueError, 'did not revise it'):
            revision.retirements(self.before, foreign)

    def test_changed_interval_at_the_end_of_the_chain_is_refused(self):
        for key, value in (('size', 191), ('file_offset', 1), ('baseline_sha256', 'e' * 64)):
            moved = deepcopy(self.after)
            moved['pascal_layers'][3]['functions'][0][key] = value
            with self.assertRaisesRegex(ValueError, 'interval', msg=key):
                revision.retirements(self.before, moved)


def proof(module, rows):
    functions = [dict(va=r['va'], size=r['size'], name=r['name'], map_symbol=r['map_symbol'], symbol=r['map_symbol'],
                      native_sha256=r['baseline_sha256'], compiled_va=r['link_proof']['compiled_va'],
                      compiled_sha256=r['link_proof']['compiled_sha256']) for r in rows]
    return (json.dumps(dict(module=module, functions=functions)) + '\n').encode()


class ChainedRecordTests(unittest.TestCase):
    def setUp(self):
        t = ChainedTransitionTests('test_chain_is_admitted_and_points_at_the_last_layer')
        t.setUp()
        self.t = t
        a_x, a_z = replacement(t.x, 'XA', 0x20000), replacement(t.z, 'XA', 0x20000)
        b_x = t.rev_b['functions'][0]
        self.files = {'decomp/experiments/round-270/proof.json': proof('round-270', [t.x, t.k1]),
                      'decomp/experiments/round-277/proof.json': proof('round-277', [t.z, t.k2]),
                      'decomp/experiments/rev-a/proof.json': proof('rev-a', [a_z, a_x])}
        self.record = dict(schema=1, rule='source_revision', revisions=[
            self.revision('c1', 'rev-a', [('round-270', 0, t.x), ('round-277', 0, t.z)]),
            self.revision('c2', 'rev-b', [('rev-a', 1, a_x)])])
        self.middle = dict(t.before, pascal_layers=[dict(t.before['pascal_layers'][0], functions=[t.k1]),
                                                    dict(t.before['pascal_layers'][1], functions=[t.k2]),
                                                    dict(t.rev_a, functions=[a_z, a_x])])
        sources = {t.x['va']: ['decomp/experiments/round-270/proof.json', 'decomp/experiments/rev-a/proof.json',
                               'recovered/project.json:set4'],
                   t.z['va']: ['decomp/experiments/round-277/proof.json', 'recovered/project.json:set3']}
        self.ledger = dict(functions=[dict(va=r['va'], ranges=[[r['va'], r['va'] + r['size']]],
                                           proof_sources=sorted(sources[r['va']])) for r in (t.x, t.z)])
        self.b_x = b_x

    def revision(self, commit, layer, entries):
        return dict(commit=commit, parent=commit + '^', subject='', layer=layer, retired=[
            dict(module=m, va=r['va'], position=p, proof=f'decomp/experiments/{m}/proof.json',
                 proof_sha256=hashlib.sha256(self.files[f'decomp/experiments/{m}/proof.json']).hexdigest(),
                 row=deepcopy(r)) for m, p, r in entries])

    def read(self, path):
        return self.files[path]

    def test_chain_undoes_newest_first_to_every_parent(self):
        partial = history.pre_revision_manifest(self.t.after, self.record, 1)
        self.assertEqual(partial['pascal_layers'], self.middle['pascal_layers'])
        whole = history.pre_revision_manifest(self.t.after, self.record)
        self.assertEqual(whole['pascal_layers'], self.t.before['pascal_layers'])

    def test_chain_is_tied_to_the_last_layer(self):
        summary = history.check_record(self.read, self.t.after, self.record, self.ledger)
        self.assertEqual((summary['rows'], summary['bytes'], summary['proofs']), (3, 902, 3))

    def test_ledger_without_the_last_label_is_refused(self):
        self.ledger['functions'][0]['proof_sources'] = sorted(
            ['decomp/experiments/round-270/proof.json', 'decomp/experiments/rev-a/proof.json',
             'recovered/project.json:set3'])
        with self.assertRaisesRegex(ValueError, 'does not name both proofs'):
            history.check_record(self.read, self.t.after, self.record, self.ledger)

    def test_unrecorded_link_is_refused(self):
        record = dict(self.record, revisions=self.record['revisions'][:1])
        with self.assertRaisesRegex(ValueError, 'Unrecorded or missing'):
            history.pre_revision_manifest(self.t.after, record)
        with self.assertRaisesRegex(ValueError, 'Missing revision layer|not installed'):
            history.check_record(self.read, dict(self.t.after, pascal_layers=self.t.after['pascal_layers'][:3]),
                                 record, self.ledger)

    def test_changed_interval_at_the_end_of_the_chain_is_refused(self):
        moved = deepcopy(self.t.after)
        moved['pascal_layers'][3]['functions'][0]['file_offset'] += 1
        with self.assertRaisesRegex(ValueError, 'changes the interval'):
            history.check_record(self.read, moved, self.record, self.ledger)

    def test_build_accepts_exactly_the_linked_rows(self):
        a_z, a_x = self.middle['pascal_layers'][2]['functions']
        added = self.middle['pascal_layers'][2]
        self.assertTrue(history.unchained(added, dict(added, functions=[a_z]), {a_x['va']}))
        self.assertTrue(history.unchained(added, added, set()))
        self.assertFalse(history.unchained(added, dict(added, functions=[a_z]), set()))  # unrecorded change
        self.assertFalse(history.unchained(added, dict(added, functions=[]), {a_x['va']}))  # more than the link
        self.assertFalse(history.unchained(added, dict(added, functions=[a_z], claim='x'), {a_x['va']}))
        self.assertFalse(history.unchained(added, added, {0x123}))  # a link to a row the layer never had

    def test_cyclic_chain_is_refused(self):
        with self.assertRaisesRegex(ValueError, 'Cyclic'):
            history.final_layer({('a', 1): 'b', ('b', 1): 'a'}, 'a', 1)


if __name__ == '__main__':
    unittest.main()
