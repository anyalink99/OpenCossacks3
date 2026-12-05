"""Record v7: record v6 with (a) module-less original proofs at the retired layer's experiment, (b) symbol-only proof
functions, (c) recorded absorption commits in a retired layer's history admitted; everything else record v6's."""
import copy
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import recovery_source_revision_history_v7 as history

ROOT = history.ROOT
v3 = history.v3


def _encode(value):
    return json.dumps(value, indent=1).encode()


class Pins(unittest.TestCase):
    def test_v6_is_pinned(self):
        self.assertEqual(hashlib.sha256(history.V6_PATH.read_bytes()).hexdigest(), history.V6_SHA256)

    def test_bindings(self):
        self.assertIs(v3.original_proof, history.original_proof)
        self.assertIs(v3.v1._history, history._history)
        self.assertIs(v3.v1._first_parent, history.v5._first_parent)
        self.assertIs(v3.v1.revision.retirements, history.v5._bound.revision.retirements)
        self.assertIs(history.build, history.v6.build)
        for name in ('load_record', 'encode', 'split', 'compose', 'pre_revision_manifest', 'replay_history'):
            self.assertIs(getattr(history, name), getattr(history.v6, name))


class Ties(unittest.TestCase):
    ROW = {'va': 16, 'name': 'F', 'map_symbol': 'U.F', 'size': 4, 'baseline_sha256': 'n',
           'link_proof': {'native_va': 16, 'size': 4, 'native_sha256': 'n', 'compiled_sha256': 'c', 'compiled_va': 32}}

    @staticmethod
    def function(**change):
        f = {'va': 16, 'name': 'F', 'map_symbol': 'U.F', 'size': 4, 'native_sha256': 'n', 'compiled_sha256': 'c',
             'compiled_va': 32}
        f.update(change)
        return {k: v for k, v in f.items() if v is not None}

    def test_module_rules(self):
        self.assertTrue(history.proof_module_ok({'module': 'old'}, 'old', 'other'))      # record v3
        self.assertFalse(history.proof_module_ok({'module': 'x'}, 'old', 'old'))         # record v3 refusal kept
        self.assertTrue(history.proof_module_ok({}, 'old', 'old'))                       # (a)
        self.assertFalse(history.proof_module_ok({}, 'save-replay-20', 'old'))           # (a) wrong directory
        self.assertFalse(history.proof_module_ok({}, None, None))

    def test_symbol_rules(self):
        row = self.ROW
        self.assertTrue(history.matches_row(self.function(), row, 16))
        symbol_only = self.function(map_symbol=None, symbol='U.F')
        self.assertTrue(history.matches_row(symbol_only, row, 16))                      # (b)
        self.assertFalse(v3.matches_row(symbol_only, row, 16))                          # record v3 refuses it
        self.assertFalse(history.matches_row(self.function(map_symbol=None, symbol='U.G'), row, 16))  # mismatch
        self.assertFalse(history.matches_row(self.function(map_symbol=None), row, 16))  # neither key
        self.assertFalse(history.matches_row(self.function(map_symbol='U.G', symbol='U.F'), row, 16))  # map_symbol kept
        self.assertFalse(history.matches_row(self.function(map_symbol=None, symbol='U.F', size=5), row, 16))
        self.assertFalse(history.matches_row(self.function(map_symbol=None, symbol='U.F', compiled_va=33), row, 16))


class BuildProof(unittest.TestCase):
    """original_proof (build): record v3's choice first; (a)/(b) only when record v3 finds no single proof."""
    ROW = Ties.ROW
    LABEL = v3.v1.revision.label(5)

    def run_proof(self, proofs, module='old'):
        def git(*args):
            return _encode(proofs[args[1].split(':', 1)[1]])
        ledger = {16: {'proof_sources': sorted(proofs) + [self.LABEL]}}
        return history.original_proof(git, 'c', ledger, 5, module, self.ROW)

    @staticmethod
    def proof(module=None, **change):
        function = Ties.function(**change)
        return dict({'functions': [function]}, **({'module': module} if module else {}))

    def test_record_v3_choice_kept(self):
        proofs = {'decomp/experiments/old/proof.json': self.proof(),
                  'decomp/experiments/new/proof.json': self.proof('new')}
        self.assertEqual(self.run_proof(proofs)[0], 'decomp/experiments/new/proof.json')

    def test_a_module_less_at_layer_experiment(self):
        proofs = {'decomp/experiments/old/proof.json': self.proof()}
        with self.assertRaisesRegex(ValueError, 'No single original proof'):
            history._v3_original_proof(lambda *a: _encode(proofs['decomp/experiments/old/proof.json']), 'c',
                                       {16: {'proof_sources': [*proofs, self.LABEL]}}, 5, 'old', self.ROW)
        self.assertEqual(self.run_proof(proofs)[0], 'decomp/experiments/old/proof.json')

    def test_a_negative_wrong_directory(self):
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v7'):
            self.run_proof({'decomp/experiments/other/proof.json': self.proof()})

    def test_b_symbol_only(self):
        path = 'decomp/experiments/old/proof.json'
        self.assertEqual(self.run_proof({path: self.proof('old', map_symbol=None, symbol='U.F')})[0], path)
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v7'):
            self.run_proof({path: self.proof('old', map_symbol=None, symbol='U.G')})

    def test_ledger_must_name_the_retired_layer(self):
        def git(*args):
            return _encode(self.proof())
        with self.assertRaisesRegex(ValueError, 'does not name its retired layer'):
            history.original_proof(git, 'c', {16: {'proof_sources': ['decomp/experiments/old/proof.json']}}, 5,
                                   'old', self.ROW)


class RealRecord(unittest.TestCase):
    """record v7's check on the working tree's record, and mutations of one real entry's original proof."""

    @classmethod
    def setUpClass(cls):
        def read(path):
            return (ROOT / path).read_bytes()
        cls.read = staticmethod(read)
        first, second = history.split(read)
        cls.record = history.compose(first, second)
        cls.manifest = json.loads(read(history.PROJECT))
        cls.ledger = json.loads(read(v3.LEDGER))

    def check(self, record, overrides=None):
        def read(path):
            return (overrides or {}).get(path) or self.read(path)
        return history.check_record(read, self.manifest, record, self.ledger)

    def entry(self, same_directory):
        for n, item in enumerate(self.record['revisions']):
            for k, entry in enumerate(item['retired']):
                directory = v3.proof_directory(entry['proof'])
                if (directory == entry['module']) == same_directory and 'map_symbol' in entry['row']:
                    proof = json.loads(self.read(entry['proof']))
                    function = v3.proof_function(proof, entry['va'])
                    if 'module' in proof and 'map_symbol' in function:
                        return n, k, entry, proof
        self.skipTest('no such entry')

    def mutated(self, n, entry, proof):
        """A record copy whose entries of `entry`'s proof name the mutated proof's hash, and the read override."""
        data = _encode(proof)
        record = copy.deepcopy(self.record)
        for item in record['revisions']:
            for other in item['retired']:
                if other['proof'] == entry['proof']:
                    other['proof_sha256'] = v3.sha(data)
        return record, {entry['proof']: data}

    def test_same_summary_as_record_v3(self):
        self.assertEqual(self.check(self.record),
                         v3.check_record(self.read, self.manifest, self.record, self.ledger))

    def test_a_module_less_proof_at_the_layer_experiment(self):
        n, k, entry, proof = self.entry(True)
        del proof['module']
        record, overrides = self.mutated(n, entry, proof)
        self.check(record, overrides)
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            v3.check_record(lambda p: overrides.get(p) or self.read(p), self.manifest, record, self.ledger)

    def test_a_negative_wrong_directory(self):
        n, k, entry, proof = self.entry(False)
        del proof['module']
        record, overrides = self.mutated(n, entry, proof)
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            self.check(record, overrides)

    def test_b_symbol_only_function(self):
        n, k, entry, proof = self.entry(True)
        function = v3.proof_function(proof, entry['va'])
        del function['map_symbol']
        function['symbol'] = entry['row']['map_symbol']
        record, overrides = self.mutated(n, entry, proof)
        self.check(record, overrides)

    def test_b_negative_symbol_mismatch(self):
        n, k, entry, proof = self.entry(True)
        function = v3.proof_function(proof, entry['va'])
        del function['map_symbol']
        function['symbol'] = entry['row']['map_symbol'] + 'X'
        record, overrides = self.mutated(n, entry, proof)
        with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
            self.check(record, overrides)

    def test_negative_changed_proof_bytes(self):
        n, k, entry, proof = self.entry(True)
        del proof['module']
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            self.check(self.record, {entry['proof']: _encode(proof)})  # hash not updated


def _git(cwd, *args):
    return subprocess.run(['git', *args], cwd=cwd, check=True, capture_output=True,
                          creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0)).stdout.decode().strip()


class AbsorptionHistory(unittest.TestCase):
    """(c) on a scratch Git repository: retired layer `old` (rows 1..4), absorbing layer `abs` (absorbs row 2), revision
    layer `rev` (retires row 3)."""
    OLD = 'decomp/recovered/layers/0000-old.json'
    ABS = 'decomp/recovered/layers/0001-abs.json'
    REV = 'decomp/recovered/layers/0002-rev.json'

    def setUp(self):
        self.repo = Path(tempfile.mkdtemp(prefix='rec7t'))
        _git(self.repo, 'init', '-q')
        _git(self.repo, 'config', 'user.email', 't@t')
        _git(self.repo, 'config', 'user.name', 't')
        _git(self.repo, 'config', 'core.autocrlf', 'false')
        self.rows = [{'va': va, 'size': 1, 'name': f'f{va}'} for va in (1, 2, 3, 4)]
        self.old = {'module': 'old', 'origin': 'recovered_pascal', 'functions': self.rows}
        self.write(self.OLD, self.old)
        self.round = self.commit('round old')

    def tearDown(self):
        shutil.rmtree(self.repo, ignore_errors=True)

    def write(self, path, value):
        target = self.repo / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(_encode(value))

    def commit(self, message):
        _git(self.repo, 'add', '-A')
        _git(self.repo, 'commit', '-q', '-m', message)
        return _git(self.repo, 'rev-parse', 'HEAD')

    def absorb(self, declared=None, old_after=None, separate=False):
        declaration = {'schema': 1, 'absorbs': declared or [{'module': 'old', 'va': 2, 'position': 1,
                                                              'row': self.rows[1]}]}
        self.declaration = declaration
        absorbing = {'module': 'abs', 'origin': 'recovered_pascal', 'functions': [], 'source_absorption': declaration}
        self.write(self.ABS, absorbing)
        if separate:
            self.commit('absorbing layer alone')
        self.write(self.OLD, old_after if old_after is not None
                   else dict(self.old, functions=[r for r in self.rows if r['va'] != 2]))
        return self.commit('absorption round')

    def revise(self):
        current_old = json.loads((self.repo / self.OLD).read_bytes())
        self.write(self.OLD, dict(current_old, functions=[r for r in current_old['functions'] if r['va'] != 3]))
        self.write(self.REV, {'module': 'rev', 'functions': [self.rows[2]], 'source_revision': {}})
        return self.commit('revision')

    def run_history(self, revision):
        current = {'pascal_layers': [json.loads((self.repo / p).read_bytes()) for p in (self.OLD, self.ABS, self.REV)]}
        index = {'pascal_layers': [{'path': p[len('decomp/recovered/'):]} for p in (self.OLD, self.ABS, self.REV)]}
        record = {'revisions': [{'commit': revision, 'layer': 'rev',
                                 'retired': [{'module': 'old', 'va': 3, 'row': self.rows[2]}]}]}
        history._history(record, index, current, cwd=self.repo)

    def test_recorded_absorption_admitted(self):
        self.absorb()
        self.run_history(self.revise())

    def test_absorption_commit_is_outside_record_v5s_rule(self):
        absorption = self.absorb()
        revision = self.revise()
        added, commits = history.v5._first_parent(self.OLD, self.repo)
        self.assertEqual(added, self.round)
        self.assertEqual(set(commits) - {added} - {revision}, {absorption})  # record v5's _history refuses this

    def test_negative_unrecorded_change(self):
        self.write(self.OLD, dict(self.old, note='edited'))
        self.commit('unrecorded edit')
        self.write(self.ABS, {'module': 'abs', 'functions': []})
        self.commit('abs without absorption')
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(self.revise())

    def test_negative_absorption_plus_other_change(self):
        self.absorb(old_after=dict(self.old, functions=[r for r in self.rows if r['va'] != 2], note='x'))
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(self.revise())

    def test_negative_dropped_row_not_declared(self):
        self.absorb(old_after=dict(self.old, functions=[r for r in self.rows if r['va'] != 4]))
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(self.revise())

    def test_negative_wrong_position(self):
        self.absorb(declared=[{'module': 'old', 'va': 2, 'position': 0, 'row': self.rows[1]}])
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(self.revise())

    def test_negative_other_module_declared(self):
        self.absorb(declared=[{'module': 'another', 'va': 2, 'position': 1, 'row': self.rows[1]}])
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(self.revise())

    def test_negative_change_not_at_the_absorbing_round(self):
        self.absorb(separate=True)  # the absorbing layer file was added one commit before the layer change
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(self.revise())

    def test_negative_declaration_changed_later(self):
        self.absorb()
        revision = self.revise()
        absorbing = json.loads((self.repo / self.ABS).read_bytes())
        absorbing['source_absorption']['absorbs'][0]['row'] = dict(self.rows[1], name='other')
        self.write(self.ABS, absorbing)
        self.commit('declaration edited')
        with self.assertRaisesRegex(ValueError, 'changed outside its recorded revisions'):
            self.run_history(revision)

    def test_retired_row_still_tied_to_the_round(self):
        self.absorb()
        revision = self.revise()
        current = {'pascal_layers': [json.loads((self.repo / p).read_bytes()) for p in (self.OLD, self.ABS, self.REV)]}
        index = {'pascal_layers': [{'path': p[len('decomp/recovered/'):]} for p in (self.OLD, self.ABS, self.REV)]}
        record = {'revisions': [{'commit': revision, 'layer': 'rev',
                                 'retired': [{'module': 'old', 'va': 3, 'row': dict(self.rows[2], size=2)}]}]}
        with self.assertRaisesRegex(ValueError, 'differs from its originally installed row'):
            history._history(record, index, current, cwd=self.repo)


if __name__ == '__main__':
    unittest.main(verbosity=2)
