"""Record v8: record v7 with (d) pass-report original proofs (glscene-lifecycle pass06 shape) admitted under the ties of
its docstring; everything else record v7's. Positive and negative tests on synthetic data and on the real pass06
report of PushModelViewMatrix 0x4D1950."""
import copy
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import recovery_source_revision_history_v8 as history

ROOT = history.ROOT
v3 = history.v3
v7 = history.v7
REPORT = 'decomp/experiments/x-20261025/pass06/report.json'
LAYER = 'decomp/experiments/x-20261025/layer-svn-A.json'
MODULE = 'x-svn-A'


def _encode(value):
    return json.dumps(value, indent=1).encode()


def _row(**change):
    row = {'va': 16, 'name': 'F_00000010', 'size': 4, 'baseline_sha256': 'n', 'unit': 'U',
           'link_proof': {'native_va': 16, 'size': 4, 'native_sha256': 'n', 'compiled_sha256': 'c', 'compiled_va': 32}}
    row.update(change)
    return {k: v for k, v in row.items() if v is not None}


def _function(**change):
    f = {'va': 16, 'name': 'F_00000010', 'symbol': 'U.T.F', 'size': 4, 'compiled_size': 4, 'baseline_sha256': 'n',
         'compiled_sha256': 'c', 'compiled_va': 32, 'status': 'address_resolved_exact'}
    f.update(change)
    return {k: v for k, v in f.items() if v is not None}


def _report(**change):
    return {'functions': [_function(**change)], 'accepted_count': 1}


class Pins(unittest.TestCase):
    def test_v7_is_pinned(self):
        self.assertEqual(hashlib.sha256(history.V7_PATH.read_bytes()).hexdigest(), history.V7_SHA256)

    def test_bindings(self):
        self.assertIs(v3.original_proof, history.original_proof)
        self.assertIs(history._v7_original_proof, v7.original_proof)
        self.assertIs(v3.v1._history, v7._history)
        self.assertIs(history.build, v7.build)
        for name in ('load_record', 'encode', 'split', 'compose', 'pre_revision_manifest', 'replay_history'):
            self.assertIs(getattr(history, name), getattr(v7, name))
        self.assertEqual(history.TOOLS, ('tools/recovery_source_revision_history_v8.py', *v7.TOOLS))


class Paths(unittest.TestCase):
    def test_report_directory(self):
        self.assertEqual(history.report_directory(REPORT), 'x-20261025')
        for bad in ('decomp/experiments/x/pass6/report.json', 'decomp/experiments/x/pass06/proof.json',
                    'decomp/experiments/x/report.json', 'experiments/x/pass06/report.json',
                    'decomp/experiments/x/y/pass06/report.json', 'decomp/experiments/x/proof.json', None):
            self.assertIsNone(history.report_directory(bad), bad)

    def test_layer_paths(self):
        self.assertEqual(history.layer_paths('d', 'a-b-c'),
                         ['decomp/experiments/d/layer-a-b-c.json', 'decomp/experiments/d/layer-b-c.json',
                          'decomp/experiments/d/layer-c.json'])


class Matches(unittest.TestCase):
    def test_positive(self):
        self.assertTrue(history.report_matches(_function(), _row(), 16))

    def test_negatives(self):
        row = _row()
        for change in ({'status': 'address_resolved_partial'}, {'status': None}, {'native_sha256': 'n'},
                       {'map_symbol': 'U.T.F'}, {'name': 'G_00000010'}, {'size': 5}, {'compiled_size': 5},
                       {'compiled_size': None}, {'baseline_sha256': 'm'}, {'baseline_sha256': None},
                       {'compiled_sha256': 'd'}, {'compiled_sha256': None}, {'compiled_va': 33},
                       {'compiled_va': None}, {'va': 17}):
            self.assertFalse(history.report_matches(_function(**change), row, 16), change)
        self.assertFalse(history.report_matches(None, row, 16))

    def test_row_negatives(self):
        f = _function()
        link = _row()['link_proof']
        for row in (_row(map_symbol='U.T.F'), _row(size=None), _row(baseline_sha256=None),
                    _row(link_proof=dict(link, native_va=17)), _row(link_proof=dict(link, size=5)),
                    _row(link_proof=dict(link, native_sha256='m')), _row(link_proof=dict(link, compiled_va=33)),
                    _row(link_proof=dict(link, compiled_sha256='d')), _row(link_proof=None)):
            self.assertFalse(history.report_matches(f, row, 16), row)

    def test_record_v7_refuses_the_shape(self):
        self.assertFalse(v7.matches_row(_function(), _row(), 16))


class Tie(unittest.TestCase):
    def tie(self, files, report=None, module=MODULE, row=None, path=REPORT):
        return history.report_tie(path, _report() if report is None else report,
                                  lambda p: _encode(files[p]) if p in files else None, module, row or _row(), 16)

    def files(self, **layer_change):
        layer = {'module': MODULE, 'functions': [_row(), _row(va=20, name='G')]}
        layer.update(layer_change)
        return {LAYER: layer}

    def test_positive(self):
        self.assertTrue(self.tie(self.files()))

    def test_negative_no_layer_file(self):
        self.assertFalse(self.tie({}))

    def test_negative_layer_names_other_module(self):
        self.assertFalse(self.tie(self.files(module='x-svn-B')))

    def test_negative_layer_row_differs(self):
        self.assertFalse(self.tie(self.files(functions=[_row(unit='V')])))

    def test_negative_layer_row_missing_or_twice(self):
        self.assertFalse(self.tie(self.files(functions=[_row(va=20)])))
        self.assertFalse(self.tie(self.files(functions=[_row(), _row()])))

    def test_negative_two_layer_files_name_the_module(self):
        files = self.files()
        files['decomp/experiments/x-20261025/layer-x-svn-A.json'] = files[LAYER]
        self.assertFalse(self.tie(files))

    def test_negative_report_with_module(self):
        self.assertFalse(self.tie(self.files(), report=dict(_report(), module='x-20261025')))

    def test_negative_report_function_twice(self):
        self.assertFalse(self.tie(self.files(), report={'functions': [_function(), _function()]}))

    def test_negative_path_shape(self):
        self.assertFalse(self.tie(self.files(), path='decomp/experiments/x-20261025/pass06/proof.json'))

    def test_negative_layer_in_another_experiment(self):
        files = {'decomp/experiments/y-20261025/layer-svn-A.json': self.files()[LAYER]}
        self.assertFalse(self.tie(files))


class BuildProof(unittest.TestCase):
    """original_proof (build): record v7's choice first; (d) only when record v7 finds no single proof."""
    LABEL = v3.v1.revision.label(5)

    def run_proof(self, files, sources, module=MODULE, row=None):
        def git(*args):
            path = args[1].split(':', 1)[1]
            if path not in files:
                raise subprocess.CalledProcessError(128, ['git', *args])
            return _encode(files[path])
        ledger = {16: {'proof_sources': sorted(sources) + [self.LABEL]}}
        return history.original_proof(git, 'c', ledger, 5, module, row or _row())

    def layer(self):
        return {'module': MODULE, 'functions': [_row()]}

    def test_report_admitted(self):
        path, data = self.run_proof({REPORT: _report(), LAYER: self.layer()}, [REPORT])
        self.assertEqual((path, json.loads(data)), (REPORT, _report()))

    def test_record_v7_refuses_it(self):
        def git(*args):
            return _encode({REPORT: _report(), LAYER: self.layer()}[args[1].split(':', 1)[1]])
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v7'):
            v7.original_proof(git, 'c', {16: {'proof_sources': [REPORT, self.LABEL]}}, 5, MODULE, _row())

    def test_record_v7_choice_kept(self):
        proof = {'module': 'x-20261025', 'functions': [dict(_function(status=None, symbol=None, compiled_size=None,
                                                                      baseline_sha256=None), native_sha256='n')]}
        files = {'decomp/experiments/x-20261025/proof.json': proof, REPORT: _report(), LAYER: self.layer()}
        self.assertEqual(self.run_proof(files, list(files)[:2])[0], 'decomp/experiments/x-20261025/proof.json')

    def test_negative_no_layer(self):
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v8'):
            self.run_proof({REPORT: _report()}, [REPORT])

    def test_negative_report_absent(self):
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v8'):
            self.run_proof({LAYER: self.layer()}, [REPORT])

    def test_negative_report_not_a_ledger_source(self):
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v8'):
            self.run_proof({REPORT: _report(), LAYER: self.layer()}, [])

    def test_negative_two_qualifying_reports(self):
        second = 'decomp/experiments/x-20261025/pass07/report.json'
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v8'):
            self.run_proof({REPORT: _report(), second: _report(), LAYER: self.layer()}, [REPORT, second])

    def test_negative_mismatch(self):
        with self.assertRaisesRegex(ValueError, r'No single original proof .*record v8'):
            self.run_proof({REPORT: _report(compiled_va=33), LAYER: self.layer()}, [REPORT])

    def test_ledger_must_name_the_retired_layer(self):
        def git(*args):
            return _encode(_report())
        with self.assertRaisesRegex(ValueError, 'does not name its retired layer'):
            history.original_proof(git, 'c', {16: {'proof_sources': [REPORT]}}, 5, MODULE, _row())


class SyntheticCheck(unittest.TestCase):
    """check_record on a one-entry record whose original proof is the real pass06 report of 0x4D1950."""
    PATH = 'decomp/experiments/glscene-lifecycle-20261025/pass06/report.json'
    MODULE = 'glscene-lifecycle-svn-2004-06-30-GLScene'
    VA = 0x4D1950

    @classmethod
    def setUpClass(cls):
        cls.data = (ROOT / cls.PATH).read_bytes()
        layer = json.loads((ROOT / 'decomp/experiments/glscene-lifecycle-20261025/layer-svn-2004-06-30-GLScene.json')
                           .read_bytes())
        cls.row = [r for r in layer['functions'] if r['va'] == cls.VA][0]

    def setUp(self):
        self.manifest = {'pascal_layers': [
            {'module': self.MODULE, 'functions': []},
            {'module': 'rev', 'functions': [dict(self.row, name='TOSWSceneBuffer.PushModelViewMatrix')]}]}
        self.record = {'revisions': [{'layer': 'rev', 'retired': [
            {'module': self.MODULE, 'va': self.VA, 'row': copy.deepcopy(self.row), 'proof': self.PATH,
             'proof_sha256': v3.sha(self.data)}]}]}
        self.ledger = {'functions': [{'va': self.VA, 'ranges': [[self.VA, self.VA + self.row['size']]],
                                      'proof_sources': sorted([self.PATH, v3.v1.revision.label(1)])}]}
        self.overrides = {}

    def read(self, path):
        if path in self.overrides:
            if self.overrides[path] is None:
                raise FileNotFoundError(path)
            return self.overrides[path]
        return (ROOT / path).read_bytes()

    def check(self):
        return history.check_record(self.read, self.manifest, self.record, self.ledger)

    def test_positive(self):
        self.assertEqual(self.check(), dict(revisions=1, rows=1, bytes=91, proofs=1))

    def test_record_v7_refuses_it(self):
        with self.assertRaisesRegex(ValueError, 'Unexpected original proof'):
            v7.check_record(self.read, self.manifest, self.record, self.ledger)

    def test_negative_proof_bytes_changed(self):
        self.overrides[self.PATH] = self.data + b' '
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            self.check()

    def test_negative_report_gains_module(self):
        report = dict(json.loads(self.data), module='glscene-lifecycle-20261025')
        self.overrides[self.PATH] = _encode(report)
        self.record['revisions'][0]['retired'][0]['proof_sha256'] = v3.sha(self.overrides[self.PATH])
        with self.assertRaisesRegex(ValueError, 'Original proof changed'):
            self.check()

    def test_negative_report_function_changed(self):
        report = json.loads(self.data)
        [f for f in report['functions'] if f['va'] == self.VA][0]['compiled_sha256'] = '0' * 64
        self.overrides[self.PATH] = _encode(report)
        self.record['revisions'][0]['retired'][0]['proof_sha256'] = v3.sha(self.overrides[self.PATH])
        with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
            self.check()

    def test_negative_experiment_layer_absent(self):
        self.overrides['decomp/experiments/glscene-lifecycle-20261025/layer-svn-2004-06-30-GLScene.json'] = None
        with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
            self.check()

    def test_negative_recorded_row_differs(self):
        self.record['revisions'][0]['retired'][0]['row']['unit'] = 'Other'
        with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
            self.check()

    def test_negative_wrong_module(self):
        self.manifest['pascal_layers'][0]['module'] = 'glscene-lifecycle-svn-2003-12-31-GLScene'
        self.record['revisions'][0]['retired'][0]['module'] = 'glscene-lifecycle-svn-2003-12-31-GLScene'
        with self.assertRaisesRegex(ValueError, 'differs from its original proof'):
            self.check()

    def test_negative_proof_not_a_ledger_source(self):
        self.ledger['functions'][0]['proof_sources'] = [v3.v1.revision.label(1)]
        with self.assertRaisesRegex(ValueError, 'Unexpected original proof'):
            self.check()

    def test_negative_ledger_without_revision_label(self):
        self.ledger['functions'][0]['proof_sources'] = [self.PATH]
        with self.assertRaisesRegex(ValueError, 'does not name both proofs'):
            self.check()

    def test_negative_interval_changed(self):
        self.manifest['pascal_layers'][1]['functions'][0]['size'] = 92
        with self.assertRaisesRegex(ValueError, 'changes the interval'):
            self.check()


class RealRecord(unittest.TestCase):
    """record v8's check on the working tree's record equals record v7's."""

    def test_same_summary_as_record_v7(self):
        def read(path):
            return (ROOT / path).read_bytes()
        first, second = history.split(read)
        record = history.compose(first, second)
        manifest = json.loads(read(history.PROJECT))
        ledger = json.loads(read(v3.LEDGER))
        self.assertEqual(history.check_record(read, manifest, record, ledger),
                         v7.check_record(read, manifest, record, ledger))


if __name__ == '__main__':
    unittest.main(verbosity=2)
