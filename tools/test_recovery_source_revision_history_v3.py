import copy
import json
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import recovery_source_revision_history_v2 as v2  # noqa: E402
import recovery_source_revision_history_v3 as history  # noqa: E402

ROOT = HERE.parent
STORAGE = ('save-replay-20-storage', 'decomp/experiments/save-replay-20/proof.json')  # module != experiment directory
PAYLOAD = ('save-replay-13', 'decomp/experiments/save-replay-13/proof.json')  # proof functions without 'symbol'


def reader(changes=None):
    changes = changes or {}

    def read(path):
        if path in changes:
            return changes[path]
        return (ROOT / path).read_bytes()
    return read


def load(path):
    return json.loads((ROOT / path).read_bytes())


class RecordV3Tests(unittest.TestCase):
    """Record v3 accepts what record v2 accepts, locates C3 layers' proofs through the ledger, refuses mismatches."""

    @classmethod
    def setUpClass(cls):
        cls.manifest = load(history.PROJECT)
        cls.ledger = load(history.LEDGER)
        cls.record = history.load_record(reader())

    def synthetic(self, module, proof_path):
        """A revision layer `fake-revision-v3` appended to the manifest that took on the first row of `module`, its
        recorded entry (original proof `proof_path`) and the ledger after that revision."""
        layers = self.manifest['pascal_layers']
        source, = [n for n, layer in enumerate(layers) if layer.get('module') == module]
        row = layers[source]['functions'][0]
        fake = dict(module='fake-revision-v3', origin='recovered_pascal', functions=[copy.deepcopy(row)])
        manifest = dict(self.manifest, pascal_layers=layers + [fake])
        ledger = copy.deepcopy(self.ledger)
        entry_ledger, = [r for r in ledger['functions'] if r['va'] == row['va']]
        entry_ledger['proof_sources'] = sorted(entry_ledger['proof_sources']
                                               + [history.v1.revision.label(len(layers))])
        data = (ROOT / proof_path).read_bytes()
        entry = dict(module=module, va=row['va'], position=0, proof=proof_path, proof_sha256=history.sha(data),
                     row=copy.deepcopy(row))
        record = dict(self.record, revisions=[dict(commit='0' * 40, parent='0' * 40, subject='synthetic',
                                                   layer='fake-revision-v3', retired=[entry])])
        return manifest, ledger, record, entry_ledger

    def test_same_summary_as_record_v2_on_the_tree(self):
        self.assertEqual(history.check_record(reader(), self.manifest, self.record),
                         v2.check_record(reader(), self.manifest, self.record))

    def test_v2_code_is_pinned(self):
        for path, digest in history.V2_CODE.items():
            self.assertEqual(history.sha((ROOT / path).read_bytes()), digest)

    def test_proof_symbol_order(self):
        self.assertEqual(history.proof_symbol(dict(symbol='a', map_symbol='b', name='c')), 'a')
        self.assertEqual(history.proof_symbol(dict(map_symbol='b', name='c')), 'b')
        self.assertEqual(history.proof_symbol(dict(name='c')), 'c')
        self.assertIsNone(history.proof_symbol({}))

    def test_proof_directory(self):
        self.assertEqual(history.proof_directory('decomp/experiments/save-replay-20/proof.json'), 'save-replay-20')
        for path in ('decomp/experiments/save-replay-20/other.json', 'decomp/experiments/../x/proof.json',
                     'recovered/project.json:set78', 'decomp/experiments/a/b/proof.json', None):
            self.assertIsNone(history.proof_directory(path))

    def test_c3_layers_are_accepted_where_record_v2_refuses(self):
        for module, proof in (STORAGE, PAYLOAD):
            manifest, ledger, record, _ = self.synthetic(module, proof)
            summary = history.check_record(reader(), manifest, record, ledger)
            self.assertEqual((summary['revisions'], summary['rows'], summary['proofs']), (1, 1, 1))
            with self.assertRaises((ValueError, KeyError)):
                v2.check_record(reader(), manifest, record, ledger)

    def test_wrong_proof_path_is_refused(self):
        manifest, ledger, record, entry_ledger = self.synthetic(*STORAGE)
        entry = record['revisions'][0]['retired'][0]
        for path in ('decomp/experiments/save-replay-21/proof.json',  # a frozen proof the ledger does not name
                     'decomp/experiments/save-replay-20-storage/proof.json',  # record v2's derived path
                     'decomp/experiments/save-replay-20/README.md'):
            entry.update(proof=path)
            with self.assertRaisesRegex(ValueError, 'Unexpected original proof'):
                history.check_record(reader(), manifest, record, ledger)
        # a ledger-named experiment proof that is not the row's original
        other = 'decomp/experiments/save-replay-21/proof.json'
        entry_ledger['proof_sources'] = sorted(entry_ledger['proof_sources'] + [other])
        entry.update(proof=other, proof_sha256=history.sha((ROOT / other).read_bytes()))
        with self.assertRaisesRegex(ValueError, 'Original proof changed|differs from its original proof'):
            history.check_record(reader(), manifest, record, ledger)

    def test_wrong_digest_is_refused(self):
        manifest, ledger, record, _ = self.synthetic(*STORAGE)
        record['revisions'][0]['retired'][0]['proof_sha256'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            history.check_record(reader(), manifest, record, ledger)
        # the proof file changed under the recorded digest
        path = STORAGE[1]
        proof = load(path)
        proof['functions'] = proof['functions'][:]
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            history.check_record(reader({path: history.encode(proof)}), manifest, record, ledger)

    def test_proof_module_other_than_its_directory_is_refused(self):
        manifest, ledger, record, _ = self.synthetic(*STORAGE)
        path = STORAGE[1]
        proof = load(path)
        proof['module'] = STORAGE[0]
        data = history.encode(proof)
        record['revisions'][0]['retired'][0]['proof_sha256'] = history.sha(data)
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            history.check_record(reader({path: data}), manifest, record, ledger)

    def test_wrong_symbol_is_refused(self):
        for module, path in (STORAGE, PAYLOAD):
            manifest, ledger, record, _ = self.synthetic(module, path)
            entry = record['revisions'][0]['retired'][0]
            # the recorded row names another symbol
            entry['row']['map_symbol'] = entry['row']['map_symbol'] + 'X'
            with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
                history.check_record(reader(), manifest, record, ledger)
            # the proof function names another symbol (digest consistent with the changed proof)
            manifest, ledger, record, _ = self.synthetic(module, path)
            entry = record['revisions'][0]['retired'][0]
            proof = load(path)
            function, = [f for f in proof['functions'] if f.get('va') == entry['va']]
            function['map_symbol'] = function['map_symbol'] + 'X'
            function.pop('symbol', None)
            data = history.encode(proof)
            entry['proof_sha256'] = history.sha(data)
            with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
                history.check_record(reader({path: data}), manifest, record, ledger)
            # a 'symbol' key takes precedence over map_symbol
            function['map_symbol'] = entry['row']['map_symbol']
            function['symbol'] = 'Other.Symbol'
            data = history.encode(proof)
            entry['proof_sha256'] = history.sha(data)
            with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
                history.check_record(reader({path: data}), manifest, record, ledger)

    def test_ledger_without_the_revision_layer_is_refused(self):
        manifest, ledger, record, entry_ledger = self.synthetic(*STORAGE)
        label = history.v1.revision.label(len(manifest['pascal_layers']) - 1)
        entry_ledger['proof_sources'] = [s for s in entry_ledger['proof_sources'] if s != label]
        with self.assertRaisesRegex(ValueError, 'does not name both proofs'):
            history.check_record(reader(), manifest, record, ledger)

    def test_original_proof_located_through_the_ledger(self):
        layers = self.manifest['pascal_layers']
        ledger = {r['va']: r for r in self.ledger['functions']}

        def git(*args):
            self.assertEqual(args[0], 'show')
            return (ROOT / args[1].split(':', 1)[1]).read_bytes()

        for module, proof in (STORAGE, PAYLOAD):
            source, = [n for n, layer in enumerate(layers) if layer.get('module') == module]
            row = layers[source]['functions'][0]
            path, data = history.original_proof(git, 'HEAD', ledger, source, module, row)
            self.assertEqual(path, proof)
            self.assertEqual(data, (ROOT / proof).read_bytes())
            # the retired layer's label must be in the ledger entry
            with self.assertRaisesRegex(ValueError, 'does not name its retired layer'):
                history.original_proof(git, 'HEAD', ledger, source + 1, module, row)
            # a row that differs from every ledger proof is refused
            changed = dict(row, map_symbol=row['map_symbol'] + 'X')
            with self.assertRaisesRegex(ValueError, 'No single original proof'):
                history.original_proof(git, 'HEAD', ledger, source, module, changed)

    def test_original_proof_of_recorded_rows_is_record_v2s_path(self):
        """Every row of the stored record: the ledger-located proof (current ledger, current files) is its path."""
        modules, _ = history.v1._layers(self.manifest)
        ledger = {r['va']: r for r in self.ledger['functions']}

        def git(*args):
            return (ROOT / args[1].split(':', 1)[1]).read_bytes()

        later = history.chains(self.record)
        for item in self.record['revisions']:
            for entry in item['retired']:
                holder = history.final_layer(later, item['layer'], entry['va'])
                self.assertEqual(entry['proof'], f'decomp/experiments/{entry["module"]}/proof.json')
                path, _ = history.original_proof(git, 'HEAD', ledger, modules[holder], entry['module'], entry['row'])
                self.assertEqual(path, entry['proof'])


if __name__ == '__main__':
    unittest.main()
