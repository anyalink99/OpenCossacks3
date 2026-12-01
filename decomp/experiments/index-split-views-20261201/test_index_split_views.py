"""Tests of the index-split-v1 ledger view (index_split.py), inventory v3 and data checks v3 of this directory.

    python decomp/experiments/index-split-views-20261201/test_index_split_views.py

Synthetic index and ledger (the three joint-ownership shapes of RULES4: a partner row owning one chunk of the entry
of another row, a row with merges and a foreign split, a row owning only part of its own entry), the agreement with
v1 on a ledger without split rows, every refusal, and the real ledger of the working tree (and of ddf7f3286, the
commit with the six index-split-v1 rounds 331-336, when that object exists).
"""
import copy
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import subprocess
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SPLIT_ROUNDS = 'ddf7f3286'  # rounds 331-336 (RULES4 r2..r7, index-split-v1) on main before their revert


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


split = load('_test_index_split', HERE / 'index_split.py')
merge = load('_test_index_merge_v1', ROOT / split.MERGE_V1)
MODULES = {path: (ROOT / path).read_bytes() for path in (split.MERGE_V1, split.RULE)}

# Fixed index of the fixture: A as 00405B84 (a 7-byte chunk of the partner W, its own 36-byte chunk), B as 0040E0B8
# (one chunk inside C, two inside D), M/E/H entries merged by rows C, D, G, P an ordinary entry.
A, M, B, D, E, P, G, H = 0x1100, 0x1260, 0x1300, 0x12F0, 0x1360, 0x1400, 0x1500, 0x1510
W, C = 0x1000, 0x1230
INDEX = {
    A: [(0x1000, 0x1007), (0x1100, 0x1124)],
    M: [(0x1260, 0x1270)],
    B: [(0x1240, 0x1250), (0x1300, 0x1320), (0x1340, 0x1360)],
    D: [(0x12F0, 0x1300)],
    E: [(0x1360, 0x1370)],
    P: [(0x1400, 0x1420)],
    G: [(0x1500, 0x1510)],
    H: [(0x1510, 0x1520)],
}
# rows: va -> (extent, selection item extras, proof indexed_bytes)
ROWS = {
    W: (8, dict(splits=[A]), 7),
    A: (0x24, dict(splits=[A]), 0x24),
    C: (0x50, dict(merges=[M], splits=[B]), 0x10 + 0x10),
    D: (0x80, dict(merges=[E], splits=[B]), 0x10 + 0x20 + 0x20 + 0x10),
    P: (0x20, {}, 0x20),
    G: (0x20, dict(merges=[H]), 0x20),
}


def union(ranges):
    return merge.union(ranges)


class Fixture:
    """Files of one synthetic tree served through `read`; `ledger()` is what source_coverage would write."""

    def __init__(self, rows=ROWS, index=INDEX):
        self.index = {'ranges': {str(k): {'chunks': [dict(start=a, end=b) for a, b in v]} for k, v in index.items()}}
        self.rows = copy.deepcopy(rows)
        self.ranges = {va: [[va, va + extent]] for va, (extent, _, _) in self.rows.items()}
        self.files = {}

    def read(self, path):
        if path in MODULES:
            return MODULES[path]
        if path == merge.INDEX:
            return json.dumps(self.index).encode()
        return self.files[path]

    def own_indexed(self, va):
        entry = self.index['ranges'].get(str(va))
        return [[c['start'], c['end']] for c in (entry['chunks'] if entry else [])
                if any(lo <= c['start'] and c['end'] <= hi for lo, hi in self.ranges[va])]

    def ledger(self):
        functions, selections, proofs = [], {}, {}
        for n, (va, (extent, extra, indexed)) in enumerate(sorted(self.rows.items())):
            experiment = f'decomp/experiments/round-{n}/'
            selections[experiment] = [dict(va=va, size=extent, **extra)]
            proofs[experiment] = dict(functions=[dict(va=va, size=extent, indexed_bytes=indexed)])
            functions.append(dict(va=va, ranges=self.ranges[va], indexed_ranges=self.own_indexed(va),
                                  proof_sources=[experiment + 'proof.json', f'recovered/project.json:set{n}']))
        for experiment in selections:
            self.files[experiment + 'selection.json'] = json.dumps(selections[experiment]).encode()
            self.files[experiment + 'proof.json'] = json.dumps(proofs[experiment]).encode()
        full = merge.size([r for f in functions for r in f['ranges']])
        indexed = merge.size([r for f in functions for r in f['indexed_ranges']])
        total = merge.size([[c['start'], c['end']] for r in self.index['ranges'].values() for c in r['chunks']])
        return dict(index_sha256=hashlib.sha256(self.read(merge.INDEX)).hexdigest(),
                    denominator=dict(indexed_bytes=total), functions=functions,
                    source=dict(full_proved_bytes=full, indexed_bytes=indexed, outside_index_bytes=full - indexed,
                                unique_bodies=len(functions), byte_percentage=indexed * 100 / total,
                                unique_indexed_bodies=sum(1 for f in functions if f['indexed_ranges'])))

    def view(self, ledger=None):
        ledger = ledger if ledger is not None else self.ledger()
        return split.ledger_view(self.read, json.dumps(ledger).encode())


def only(*vas):
    return {va: ROWS[va] for va in vas}


def classifier_indexed(fixture, functions):
    """Bytes of proved ranges inside index chunks: what the frozen classifier counts as indexed Pascal."""
    chunks = [[c['start'], c['end']] for r in fixture.index['ranges'].values() for c in r['chunks']]
    proved = merge.union([r for f in functions for r in f['ranges']])
    return sum(max(0, min(b, d) - max(a, c)) for a, b in proved for c, d in chunks)


class AgreementWithV1(unittest.TestCase):
    def test_merge_rows_only_equal_v1(self):
        fixture = Fixture(only(P, G))
        ledger = fixture.ledger()
        data = json.dumps(ledger).encode()
        self.assertEqual(split.ledger_view(fixture.read, data)[0], merge.ledger_view(fixture.read, data)[0])
        facts = split.ledger_view(fixture.read, data)[1]
        self.assertEqual({k: facts[k] for k in ('rows', 'bytes', 'changed')}, merge.ledger_view(fixture.read, data)[1])
        self.assertEqual(facts['rows'], 1)
        self.assertEqual(facts['splits'], dict(rows=0, unchanged=[], entries={}, pending_bytes=0))

    def test_no_foreign_entry_returns_the_ledger(self):
        fixture = Fixture(only(P))
        ledger = fixture.ledger()
        view, facts = fixture.view(ledger)
        self.assertIs(type(view), dict)
        self.assertEqual(view, ledger)
        self.assertEqual(facts['rows'], 0)

    def test_v1_refuses_the_split_partner(self):
        fixture = Fixture()
        with self.assertRaisesRegex(ValueError, '00001000 overlaps index entries outside index-merge-v1: 00001100'):
            merge.ledger_view(fixture.read, json.dumps(fixture.ledger()).encode())


class SplitView(unittest.TestCase):
    def test_all_partners(self):
        fixture = Fixture()
        ledger = fixture.ledger()
        view, facts = fixture.view(ledger)
        rows = {f['va']: f for f in view['functions']}
        self.assertEqual(rows[W]['indexed_ranges'], [[0x1000, 0x1007]])
        self.assertEqual(rows[C]['indexed_ranges'], [[0x1240, 0x1250], [0x1260, 0x1270]])
        self.assertEqual(rows[D]['indexed_ranges'], [[0x12F0, 0x1320], [0x1340, 0x1370]])
        self.assertEqual(rows[A], next(f for f in ledger['functions'] if f['va'] == A))  # own split: unchanged
        self.assertEqual(facts['splits']['unchanged'], [dict(va=A, merges=[], splits=[A], indexed_bytes=0x24)])
        self.assertEqual(sorted(c['va'] for c in facts['changed']), [W, C, D, G])
        self.assertEqual(facts['bytes'], 7 + 0x20 + 0x50 + 0x10)
        self.assertEqual(view['source']['indexed_bytes'], ledger['source']['indexed_bytes'] + facts['bytes'])
        self.assertEqual(view['source']['indexed_bytes'], classifier_indexed(fixture, view['functions']))
        self.assertEqual(view['source']['outside_index_bytes'] + view['source']['indexed_bytes'],
                         ledger['source']['full_proved_bytes'])
        self.assertEqual(facts['splits']['pending_bytes'], 0)
        self.assertEqual(facts['splits']['entries'][f'{A:08X}'],
                         [dict(start=0x1000, end=0x1007, owner=f'{W:08X}'), dict(start=0x1100, end=0x1124, owner=f'{A:08X}')])
        self.assertEqual([p['owner'] for p in facts['splits']['entries'][f'{B:08X}']], [f'{C:08X}', f'{D:08X}', f'{D:08X}'])
        for f in view['functions']:  # VA, ranges and proof sources unchanged
            old = next(g for g in ledger['functions'] if g['va'] == f['va'])
            self.assertEqual({k: v for k, v in f.items() if k != 'indexed_ranges'},
                             {k: v for k, v in old.items() if k != 'indexed_ranges'})

    def test_pending_partner_is_reported_not_credited(self):
        fixture = Fixture(only(A, P))
        view, facts = fixture.view()
        self.assertEqual(facts['rows'], 0)
        self.assertEqual(facts['splits']['pending_bytes'], 7)
        self.assertEqual(facts['splits']['entries'][f'{A:08X}'][0]['owner'], None)
        fixture = Fixture(only(W, P))
        view, facts = fixture.view()
        self.assertEqual((facts['rows'], facts['bytes'], facts['splits']['pending_bytes']), (1, 7, 0x24))


class Refusals(unittest.TestCase):
    def refused(self, fixture, pattern, ledger=None):
        with self.assertRaisesRegex(ValueError, pattern):
            fixture.view(ledger)

    def test_row_touching_an_entry_not_listed_as_split(self):
        rows = {**ROWS, W: (8, {}, 7)}
        self.refused(Fixture(rows), 'overlaps index entries outside index-merge-v1 and index-split-v1: 00001100')
        rows = {**ROWS, C: (0x50, dict(merges=[M], splits=[A]), 0x20)}  # lists another entry than B
        self.refused(Fixture(rows), 'overlaps index entries outside .*: 00001300')
        rows = {**ROWS, C: (0x50, dict(merges=[M, B]), 0x20)}  # B listed as merged
        self.refused(Fixture(rows), 'straddles')

    def test_listed_split_not_overlapped(self):
        rows = {**ROWS, W: (8, dict(splits=[A, B]), 7)}
        self.refused(Fixture(rows), 'split entries')

    def test_split_chunk_not_wholly_inside_the_row(self):
        rows = {**ROWS, C: (0x18, dict(splits=[B]), 0x8)}  # [1230, 1248) cuts B's chunk [1240, 1250)
        self.refused(Fixture(rows), 'straddles the extent of 00001230')
        rows = {**ROWS, W: (4, dict(splits=[A]), 4)}  # [1000, 1004) cuts A's chunk [1000, 1007)
        self.refused(Fixture(rows), 'straddles the extent of 00001000')

    def test_wholly_inside_entry_is_not_a_split(self):
        rows = {**ROWS, G: (0x20, dict(splits=[H]), 0x20)}
        self.refused(Fixture(rows), 'split entries')

    def test_own_entry_partly_outside_without_split(self):
        rows = {**ROWS, A: (0x24, {}, 0x24)}
        self.refused(Fixture(rows), 'owns part of its own index entry outside index-split-v1')

    def test_indexed_bytes_from_the_proof(self):
        rows = {**ROWS, W: (8, dict(splits=[A]), 8)}
        self.refused(Fixture(rows), '00001000 indexed bytes differ from its proof')
        rows = {**ROWS, A: (0x24, dict(splits=[A]), 0x23)}
        self.refused(Fixture(rows), '00001100 indexed bytes differ from its proof')

    def test_split_row_is_one_extent_of_its_proof_size(self):
        fixture = Fixture()
        ledger = fixture.ledger()
        row = next(f for f in ledger['functions'] if f['va'] == C)
        row['ranges'] = [[C, C + 0x28], [C + 0x28, C + 0x50]]
        self.refused(fixture, 'not the one extent of its proof', ledger)

    def test_ledger_indexed_ranges_are_the_generator_rule(self):
        fixture = Fixture()
        ledger = fixture.ledger()
        row = next(f for f in ledger['functions'] if f['va'] == C)
        row['indexed_ranges'] = [[0x1240, 0x1250]]
        self.refused(fixture, 'indexed ranges are not its own chunks inside the row', ledger)

    def test_merged_entry_accepted_on_its_own(self):
        rows = {**ROWS, M: (0x10, {}, 0x10)}
        self.refused(Fixture(rows), 'Merged entry 00001260 is also accepted on its own')

    def test_two_owners_of_one_chunk(self):
        rows = {**ROWS, 0x0FFC: (0x10, dict(splits=[A]), 7)}
        self.refused(Fixture(rows), 'two owners')

    def test_bytes_already_counted_elsewhere(self):
        fixture = Fixture()
        ledger = fixture.ledger()
        ledger['source']['indexed_bytes'] -= 7
        self.refused(fixture, 'already counted elsewhere', ledger)

    def test_pinned_modules(self):
        for path in (split.MERGE_V1, split.RULE):
            fixture = Fixture()
            data = json.dumps(fixture.ledger()).encode()
            files = dict(MODULES, **{path: MODULES[path] + b'\n'})
            read = lambda p, files=files, fixture=fixture: files[p] if p in files else fixture.read(p)
            with self.assertRaisesRegex(ValueError, 'Pinned module changed: ' + re.escape(path)):
                split.ledger_view(read, data)

    def test_wrong_index(self):
        fixture = Fixture()
        ledger = fixture.ledger()
        ledger['index_sha256'] = '0' * 64
        self.refused(fixture, 'Wrong fixed index', ledger)


class Wiring(unittest.TestCase):
    def test_inventory_v3_runs_pinned_v2(self):
        inventory = load('_test_inventory_v3', HERE / 'inventory.py')
        self.assertEqual(Path(inventory.v2.__file__).resolve(), (ROOT / inventory.V2).resolve())
        self.assertEqual(inventory.v2.SELF, inventory.V2)
        self.assertTrue(issubclass(inventory.Views, inventory.v2.Views))
        self.assertEqual(set(inventory.PINNED), {inventory.SELF, inventory.VIEW, split.MERGE_V1, split.RULE})
        self.assertIs(inventory.frozen_inventory, inventory.v2.frozen_inventory)
        with self.assertRaisesRegex(ValueError, 'Pinned module changed'):
            inventory.load_pinned(inventory.V2, '0' * 64, '_refused')
        data, facts = inventory.ledger_view(True)
        self.assertEqual((data, facts), ((ROOT / inventory.LEDGER).read_bytes(), dict(applied=False)))

    def test_views_pin_v3_inputs_through_the_reader(self):
        inventory = load('_test_inventory_v3_views', HERE / 'inventory.py')
        read = []

        class Stop(Exception):
            pass

        def reader(path):
            read.append(path)
            if path == inventory.v2.VIEWS:
                raise Stop
            return (ROOT / path).read_bytes()

        with self.assertRaises(Stop):
            inventory.Views().load(reader, {})
        self.assertEqual(read[:len(inventory.PINNED)], list(inventory.PINNED))

    def test_check_data_v3_rebinds_only_the_inventory_directory(self):
        check = load('_test_check_data_v3', HERE / 'check_data.py')
        self.assertEqual(check.v2.HERE, HERE)
        self.assertEqual(check.v2.ROOT, ROOT)
        self.assertEqual(Path(check.v2.__file__).resolve(), (ROOT / check.V2).resolve())
        # the rebinding assumption: v2 names HERE only for ROOT and for the two inventory.py references
        text = (ROOT / check.V2).read_text(encoding='utf-8')
        uses = [line.strip() for line in text.splitlines() if re.search(r'\bHERE\b', line)]
        self.assertEqual(len(uses), 4, uses)
        self.assertEqual(sum("HERE / 'inventory.py'" in line for line in uses), 2, uses)


def git_read(commit):
    def read(path):
        return subprocess.run(['git', '-c', 'core.autocrlf=false', 'show', f'{commit}:{path}'], cwd=ROOT,
                              capture_output=True, check=True).stdout
    return read


class RealLedger(unittest.TestCase):
    def test_working_tree(self):
        read = lambda path: (ROOT / path).read_bytes()
        data = read('recovery/accepted.json')
        view, facts = split.ledger_view(read, data)
        if not facts['splits']['rows']:
            self.assertEqual((view, {k: facts[k] for k in ('rows', 'bytes', 'changed')}), merge.ledger_view(read, data))
        else:
            self.assertEqual(facts['splits']['pending_bytes'], 0)

    @unittest.skipUnless(subprocess.run(['git', 'cat-file', '-e', SPLIT_ROUNDS + '^{commit}'], cwd=ROOT,
                                        capture_output=True).returncode == 0, 'split rounds not in this repository')
    def test_split_rounds_331_336(self):
        read = git_read(SPLIT_ROUNDS)
        data = read('recovery/accepted.json')
        with self.assertRaisesRegex(ValueError, '00405B18 overlaps index entries outside index-merge-v1: 00405B84'):
            merge.ledger_view(read, data)
        view, facts = split.ledger_view(read, data)
        splits = {c['va']: c for c in facts['changed'] if 'splits' in c}
        self.assertEqual({va: (c['splits'], c['indexed_bytes']) for va, c in splits.items()},
                         {0x405B18: ([0x405B84], 7), 0x409854: ([0x409D48], 151), 0x40C6F8: ([0x40E0B8], 96),
                          0x40DF78: ([0x40E0B8], 883)})
        self.assertEqual([(c['va'], c['indexed_bytes']) for c in facts['splits']['unchanged']],
                         [(0x405B84, 36), (0x409D48, 422)])
        self.assertEqual(sorted(facts['splits']['entries']), ['00405B84', '00409D48', '0040E0B8'])
        self.assertEqual(facts['splits']['pending_bytes'], 0)
        ledger = json.loads(data)
        self.assertEqual(view['source']['indexed_bytes'] - ledger['source']['indexed_bytes'], facts['bytes'])
        self.assertEqual(view['source']['full_proved_bytes'], ledger['source']['full_proved_bytes'])


if __name__ == '__main__':
    unittest.main()
