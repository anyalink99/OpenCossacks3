"""Route 13 additions: revision transition, DCC transport v2, build entry, history views, ledger at freeze, mixed runner.

    python decomp/experiments/run-20261130-publication-13/test_route.py
"""
from copy import deepcopy
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


route = load('_route13_runner', HERE / 'runner.py')
transport = load('_route13_transport', HERE / 'compiler_paths_v2.py')
history_inventory = load('_route13_history_inventory', HERE / 'history_inventory.py')
build = load('_route13_build', HERE / 'build.py')


def row(va, size, unit='GB_OLD'):
    return dict(va=va, size=size, indexed_bytes=size, file_offset=va - 0x400000, baseline_sha256=f'{va:064x}',
                map_symbol=f'{unit}.F{va:X}', name=f'F{va:X}', unit=unit,
                link_proof=dict(native_va=va, size=size, native_sha256=f'{va:064x}', compiled_va=va + 0x10000))


def entry(va, size, labels):
    return dict(va=va, ranges=[[va, va + size]], indexed_ranges=[[va, va + size]], proof_sources=sorted(labels))


class RevisionTransitionTests(unittest.TestCase):
    def setUp(self):
        self.lever, self.keep = row(0x500000, 40), row(0x500100, 20)
        old = dict(origin='recovered_pascal', module='round-1', functions=[self.lever, self.keep])
        self.old = dict(pascal={'functions': []}, pascal_layers=[old], chunks=[])
        revised = dict(self.lever, unit='GB_NEW', map_symbol='GB_NEW.F500000',
                       link_proof=dict(self.lever['link_proof'], compiled_va=0x520000))
        layer = dict(origin='recovered_pascal', module='revision-1', functions=[revised],
                     source_revision=dict(schema=1, retires=[dict(module='round-1', va=0x500000)]))
        self.new = dict(self.old, pascal_layers=[dict(old, functions=[self.keep]), layer])
        set1, set2 = 'recovered/project.json:set1', 'recovered/project.json:set2'
        self.old_ledger = dict(functions=[entry(0x500000, 40, [set1]), entry(0x500100, 20, [set1])],
                               experiments=[], experiment_verifiers={})
        self.ledger = dict(functions=[entry(0x500000, 40, [set2]), entry(0x500100, 20, [set1])],
                           experiments=[], experiment_verifiers={})

    def test_declared_revision_is_compared_as_its_accepted_entry(self):
        old, ledger = route.revise(self.old, self.new, self.old_ledger, self.ledger)
        self.assertEqual(old['pascal_layers'][0], self.new['pascal_layers'][0])
        self.assertEqual(ledger['functions'], self.old_ledger['functions'])

    def test_no_revision_leaves_both_alone(self):
        old, ledger = route.revise(self.old, self.old, self.old_ledger, self.old_ledger)
        self.assertIs(old, self.old)
        self.assertIs(ledger, self.old_ledger)

    def test_changed_ranges_of_a_revised_entry_are_refused(self):
        ledger = deepcopy(self.ledger)
        ledger['functions'][0]['ranges'] = [[0x500000, 0x500020]]
        with self.assertRaises(ValueError):
            route.revise(self.old, self.new, self.old_ledger, ledger)

    def test_foreign_label_on_a_revised_entry_is_refused(self):
        ledger = deepcopy(self.ledger)
        ledger['functions'][0]['proof_sources'] = sorted(['recovered/project.json:set2', 'other/proof.json'])
        with self.assertRaises(ValueError):
            route.revise(self.old, self.new, self.old_ledger, ledger)

    def test_undeclared_retirement_is_refused(self):
        new = deepcopy(self.new)
        new['pascal_layers'][1]['source_revision']['retires'] = [dict(module='round-1', va=0x500100)]
        new['pascal_layers'][1]['functions'].append(dict(self.keep))
        with self.assertRaises(ValueError):
            route.revise(self.old, new, self.old_ledger, self.ledger)


class TransportTests(unittest.TestCase):
    def tree(self, pin_ok=True, same=False):
        root = Path(tempfile.mkdtemp(dir=ROOT / '.local'))
        self.addCleanup(lambda: __import__('shutil').rmtree(root, ignore_errors=True))
        (root / 'decomp/recovered/tools/Delphi71').mkdir(parents=True)
        (root / 'decomp/recovered/project.json').write_text(json.dumps(dict(pascal=dict(compiler_sha256='a' * 64))))
        manifest = json.dumps(dict(files=[dict(path='bin/DCC32.EXE', sha256=('a' if same else 'b') * 64),
                                          dict(path='lib/System.dcu', sha256='c' * 64)])).encode()
        (root / transport.DELPHI71).write_bytes(manifest)
        pins = {transport.DELPHI71: hashlib.sha256(manifest if pin_ok else b'x').hexdigest()}
        return root, pins

    def identities(self, root, pins):
        original = transport.HERE
        with tempfile.TemporaryDirectory(dir=ROOT / '.local') as here:
            (Path(here) / 'inputs-sha256.json').write_text(json.dumps(pins))
            transport.HERE = Path(here)
            try:
                return transport.identities(root)
            finally:
                transport.HERE = original

    def test_two_pinned_identities(self):
        self.assertEqual(self.identities(*self.tree()), {'a' * 64: 'delphi7', 'b' * 64: 'delphi71'})

    def test_unpinned_delphi71_manifest_is_refused(self):
        with self.assertRaises(ValueError):
            self.identities(*self.tree(pin_ok=False))

    def test_coinciding_identities_are_refused(self):
        with self.assertRaises(ValueError):
            self.identities(*self.tree(same=True))

    def test_route_pins_the_real_manifest(self):
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
        data = (ROOT / transport.DELPHI71).read_bytes()
        self.assertEqual(pins[transport.DELPHI71], hashlib.sha256(data).hexdigest())
        admitted = transport.identities(ROOT)
        compilers = ('decomp/recovered/tools/Delphi7/bin/dcc32.exe', 'decomp/recovered/tools/Delphi71/bin/dcc32.exe')
        self.assertEqual(sorted(admitted.values()), ['delphi7', 'delphi71'])
        for path in compilers:
            self.assertIn(hashlib.sha256((ROOT / path).read_bytes()).hexdigest(), admitted)


    def test_cache_context_names_both_transports(self):
        inventory = transport.transport_inventory({'a.py': 'x'}, ROOT)
        names = {'decomp/experiments/validation-catalog-122/compiler_paths.py': transport.V1,
                 (HERE / 'compiler_paths_v2.py').relative_to(ROOT).as_posix(): HERE / 'compiler_paths_v2.py'}
        self.assertEqual(set(inventory), {'a.py', *names})
        for name, path in names.items():
            self.assertEqual(inventory[name], hashlib.sha256(path.read_bytes()).hexdigest())
        with self.assertRaises(ValueError):
            transport.transport_inventory(inventory, ROOT)

    def test_unadmitted_compiler_is_refused(self):
        with tempfile.TemporaryDirectory(dir=ROOT / '.local') as folder:
            fake = Path(folder) / 'dcc32.exe'
            fake.write_bytes(b'not a pinned compiler')
            target = Path(folder) / 'target.py'
            target.write_text(f'import subprocess\nsubprocess.run([{str(fake)!r}, "-h"])\n')
            run = subprocess.run([sys.executable, str(HERE / 'compiler_paths_v2.py'), str(target)], cwd=ROOT,
                                 capture_output=True, text=True)
        self.assertNotEqual(run.returncode, 0)
        self.assertIn('Unauthenticated DCC path transport', run.stderr)


class BuildEntryTests(unittest.TestCase):
    def test_chain_is_pinned(self):
        build.check_pins()
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
        self.assertTrue(all(path.relative_to(ROOT).as_posix() in pins for path in build.CHAIN))

    def test_iteration149_binds_the_v1_transport(self):
        # the one name build.py rebinds; the wrapped module must still name v1 and the manifest-121 baseline
        module = build.load('_route13_iteration149_probe', build.BASELINE)
        self.assertTrue(build.same(module.TRANSPORT, build.V1))
        self.assertTrue(build.same(module.BASELINE, build.TARGET))
        speed = build.load('_route13_speed_probe', build.SPEED)
        self.assertTrue(build.same(speed.PROFILE, build.PROFILE))

    def test_dispatchers_accept_only_the_next_file(self):
        with self.assertRaises(ValueError):
            build.run_profile(str(build.BASELINE), '__main__')
        with self.assertRaises(ValueError):
            build.run_profile(str(build.PROFILE), 'other')
        with self.assertRaises(ValueError):
            build.run_baseline(str(build.PROFILE), '__main__')
        with self.assertRaises(ValueError):
            build.run_baseline(str(build.V1), '__main__')


class HistoryViewTests(unittest.TestCase):
    @staticmethod
    def missing(path):
        raise subprocess.CalledProcessError(128, ['git', 'show', path])

    def test_snapshot_before_revisions_runs_plain(self):
        views = history_inventory.SnapshotViews()
        manifest = dict(pascal_layers=[dict(module='round-1', functions=[])])
        self.assertEqual(views.view('any-adapter', self.missing, manifest), (manifest, self.missing))
        self.assertTrue(views.plain)

    def test_revision_layer_without_record_is_refused(self):
        views = history_inventory.SnapshotViews()
        manifest = dict(pascal_layers=[dict(module='r', source_revision=dict(schema=1, retires=[]), functions=[])])
        with self.assertRaises(ValueError):
            views.view('any-adapter', self.missing, manifest)


class LedgerAtFreezeTests(unittest.TestCase):
    def setUp(self):
        self.check = load('_route13_check_data', HERE / 'check_data.py')

    def test_ledger_of_the_commit_that_froze_the_proof(self):
        def require(condition, message):
            if not condition:
                raise ValueError(message)
        with tempfile.TemporaryDirectory(dir=ROOT / '.local') as work:
            path, commit = self.check.frozen_ledger('initialized-globals-20261130', work, require)
            frozen = json.loads(path.read_bytes())
        self.assertTrue(commit.startswith('0766d2c44'))
        current = json.loads((ROOT / 'recovery/accepted.json').read_bytes())
        self.assertLess(len(frozen['functions']), len(current['functions']))

    def test_ledger_reaches_only_the_named_experiment(self):
        calls = []
        original = subprocess.run
        subprocess.run = lambda args, *a, **k: calls.append((args, k.get('env')))
        try:
            _, run = self.check.scoped_ledgers({'initialized-globals-20261130': 'L.json'})
        finally:
            subprocess.run = original
        experiments = ROOT / 'decomp/experiments'
        run([sys.executable, str(experiments / 'initialized-globals-20261130/verify.py')], cwd=ROOT)
        run([sys.executable, str(experiments / 'initialized-globals-2-20261130/verify.py')], cwd=ROOT)
        self.assertEqual(calls[0][1]['C3_LEDGER'], 'L.json')
        self.assertIsNone(calls[1][1])


class MixedRunnerTests(unittest.TestCase):
    def test_only_mixed_build_is_admitted(self):
        run = subprocess.run([sys.executable, str(HERE / 'mixed_runner.py'), 'setup'], cwd=ROOT, capture_output=True,
                             text=True)
        self.assertNotEqual(run.returncode, 0)
        self.assertIn('mixed build', run.stderr)

    def test_refresh_is_skipped_for_the_shared_checkout_only(self):
        runner = load('_route13_mixed_runner', HERE / 'mixed_runner.py')
        calls = []
        fake = type('Manifest', (), {})()
        fake.ensure = calls.append
        ensure = runner.skip_shared_refresh(fake)
        self.assertIs(fake.ensure, ensure)
        ensure(ROOT / 'decomp/recovered')
        ensure(ROOT / '.local/private-mixed-project')
        self.assertEqual(calls, [ROOT / '.local/private-mixed-project'])
        self.assertEqual(runner.SHARED, (ROOT / 'decomp/recovered').resolve())


if __name__ == '__main__':
    unittest.main()
