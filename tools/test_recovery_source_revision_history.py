"""Source revision history v1 rebuilds the exact pre-revision manifest and refuses anything it cannot tie to a record."""
from copy import deepcopy
import hashlib
import json
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import recovery_source_revision as revision
import recovery_source_revision_history as history


def row(va, size, unit='GB_OLD'):
    return dict(va=va, size=size, indexed_bytes=size, file_offset=va - 0x400000, baseline_sha256=f'{va:064x}',
                map_symbol=f'{unit}.F{va:X}', name=f'F{va:X}', unit=unit,
                link_proof=dict(native_va=va, size=size, native_sha256=f'{va:064x}', compiled_va=va + 0x10000,
                                compiled_sha256=f'{va + 1:064x}'))


def replacement(old, unit='GB_NEW'):
    return dict(old, unit=unit, map_symbol=f'{unit}.F{old["va"]:X}',
                link_proof=dict(old['link_proof'], compiled_va=old['va'] + 0x20000, compiled_sha256='e' * 64))


def proof(module, rows):
    functions = [dict(va=r['va'], size=r['size'], name=r['name'], map_symbol=r['map_symbol'], symbol=r['map_symbol'],
                      native_sha256=r['baseline_sha256'], compiled_va=r['link_proof']['compiled_va'],
                      compiled_sha256=r['link_proof']['compiled_sha256']) for r in rows]
    return (json.dumps(dict(module=module, functions=functions)) + '\n').encode()


class HistoryTests(unittest.TestCase):
    def setUp(self):
        a, b, c = row(0x500000, 40), row(0x500100, 20), row(0x500200, 12)
        d = row(0x600000, 8)
        self.round1 = dict(origin='recovered_pascal', module='round-1', functions=[a, b, c])
        self.round2 = dict(origin='recovered_pascal', module='round-2', functions=[d])
        self.before = dict(pascal={'functions': []}, pascal_layers=[self.round1, self.round2], chunks=[1])
        # revision 1 retires a and c of round-1; revision 2 (later) retires b of round-1 and d of round-2
        rev1 = dict(origin='recovered_pascal', module='revision-1', functions=[replacement(c), replacement(a)],
                    source_revision=dict(schema=1, retires=[dict(module='round-1', va=c['va']),
                                                            dict(module='round-1', va=a['va'])]))
        self.middle = dict(self.before, pascal_layers=[dict(self.round1, functions=[b]), self.round2, rev1])
        later = dict(origin='recovered_pascal', module='round-3', functions=[row(0x700000, 4)])
        rev2 = dict(origin='recovered_pascal', module='revision-2', functions=[replacement(b), replacement(d)],
                    source_revision=dict(schema=1, retires=[dict(module='round-1', va=b['va']),
                                                            dict(module='round-2', va=d['va'])]))
        self.after = dict(self.before, pascal_layers=[dict(self.round1, functions=[]), dict(self.round2, functions=[]),
                                                      rev1, later, rev2])
        self.files = {'decomp/experiments/round-1/proof.json': proof('round-1', [a, b, c]),
                      'decomp/experiments/round-2/proof.json': proof('round-2', [d])}
        self.record = dict(schema=1, rule='source_revision', revisions=[
            self.revision('c1', 'revision-1', [('round-1', 2, c), ('round-1', 0, a)]),
            self.revision('c2', 'revision-2', [('round-1', 0, b), ('round-2', 0, d)])])
        labels = {a['va']: 3, c['va']: 3, b['va']: 5, d['va']: 5}
        self.ledger = dict(functions=[dict(va=r['va'], ranges=[[r['va'], r['va'] + r['size']]], proof_sources=sorted([
            f'decomp/experiments/{m}/proof.json', f'recovered/project.json:set{labels[r["va"]]}']))
            for m, r in (('round-1', a), ('round-1', b), ('round-1', c), ('round-2', d))])

    def revision(self, commit, layer, entries):
        return dict(commit=commit, parent=commit + '^', subject='', layer=layer, retired=[
            dict(module=m, va=r['va'], position=p, proof=f'decomp/experiments/{m}/proof.json',
                 proof_sha256=hashlib.sha256(self.files[f'decomp/experiments/{m}/proof.json']).hexdigest(),
                 row=deepcopy(r)) for m, p, r in entries])

    def read(self, path):
        return self.files[path]

    def test_round_trip_to_every_parent(self):
        # the record matches what revision v1 itself admits at each step
        self.assertEqual(set(revision.retirements(self.before, self.middle)), {0x500000, 0x500200})
        whole = history.pre_revision_manifest(self.after, self.record)
        self.assertEqual(dict(whole, pascal_layers=whole['pascal_layers'][:2]), self.before)
        self.assertEqual([layer['module'] for layer in whole['pascal_layers'][2:]], ['round-3'])
        partial = history.pre_revision_manifest(self.after, self.record, 1)
        self.assertEqual(partial['pascal_layers'][:3], self.middle['pascal_layers'])
        self.assertEqual(partial['pascal_layers'][3]['module'], 'round-3')
        self.assertIs(history.pre_revision_manifest(self.after, self.record, 2)['pascal_layers'][4],
                      self.after['pascal_layers'][4])

    def test_record_ties_rows_to_proofs_and_ledger(self):
        summary = history.check_record(self.read, self.after, self.record, self.ledger)
        self.assertEqual((summary['rows'], summary['bytes'], summary['proofs']), (4, 80, 2))

    def test_changed_proof_is_refused(self):
        self.files['decomp/experiments/round-1/proof.json'] += b' '
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            history.check_record(self.read, self.after, self.record, self.ledger)

    def test_record_row_differing_from_proof_is_refused(self):
        self.record['revisions'][0]['retired'][0]['row']['map_symbol'] = 'X.Y'
        with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
            history.check_record(self.read, self.after, self.record, self.ledger)

    def test_ledger_without_revision_label_is_refused(self):
        self.ledger['functions'][0]['proof_sources'] = ['decomp/experiments/round-1/proof.json']
        with self.assertRaisesRegex(ValueError, 'does not name both proofs'):
            history.check_record(self.read, self.after, self.record, self.ledger)

    def test_interval_change_is_refused(self):
        moved = deepcopy(self.after)
        moved['pascal_layers'][2]['functions'][1]['file_offset'] += 1
        with self.assertRaisesRegex(ValueError, 'native identity'):
            history.pre_revision_manifest(moved, self.record)
        with self.assertRaisesRegex(ValueError, 'changes the interval'):
            history.check_record(self.read, moved, self.record, self.ledger)

    def test_unrecorded_revision_is_refused(self):
        extra = deepcopy(self.after)
        extra['pascal_layers'].append(dict(origin='recovered_pascal', module='revision-3', functions=[],
                                           source_revision=dict(schema=1, retires=[])))
        with self.assertRaisesRegex(ValueError, 'Unrecorded or missing'):
            history.pre_revision_manifest(extra, self.record)

    def test_changed_declaration_is_refused(self):
        changed = deepcopy(self.after)
        changed['pascal_layers'][4]['source_revision']['retires'].reverse()
        with self.assertRaisesRegex(ValueError, 'differs from its record'):
            history.pre_revision_manifest(changed, self.record)

    def test_view_is_not_applied_twice(self):
        view = history.pre_revision_manifest(self.after, self.record)
        with self.assertRaisesRegex(ValueError, 'Unrecorded or missing'):
            history.pre_revision_manifest(view, self.record)

    def test_row_already_back_is_refused(self):
        doubled = deepcopy(self.after)
        doubled['pascal_layers'][0]['functions'] = [row(0x500100, 20)]
        with self.assertRaisesRegex(ValueError, 'cannot return'):
            history.pre_revision_manifest(doubled, self.record)


if __name__ == '__main__':
    unittest.main()
