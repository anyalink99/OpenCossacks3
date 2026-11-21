"""Refusal, invalidation, single-producer and instrumentation contracts."""
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

from common import ROOT, HERE, Timings, cache_module, legacy, owned_state, p, working_snapshot
import preflight
import profile_hooks
import triage


def git(root, *args):
    return subprocess.check_output(['git', '-c', 'core.autocrlf=false', *args], cwd=root,
                                   stderr=subprocess.DEVNULL)


class Contracts(unittest.TestCase):
    def test_published_inherited_inputs_have_no_exemption(self):
        files = json.loads(legacy.INHERITED.read_bytes())['files']
        self.assertEqual(preflight.inherited(files, files), {})
        before = {**{name: 'fixed' for name in legacy.MIGRATION}, **files,
                  legacy.INDEX: 'index'}
        after = dict(before)
        name = next(name for name in files if name.endswith('.py'))
        after[name] = 'changed'
        with self.assertRaisesRegex(ValueError, 'Historical input changed'):
            legacy.compare(before, after)

    def test_unpublished_inventory_is_still_exact(self):
        files = json.loads(legacy.INHERITED.read_bytes())['files']
        self.assertEqual(preflight.inherited({}, files), files)
        bad = dict(files)
        bad[next(iter(bad))] = 'changed'
        with self.assertRaisesRegex(ValueError, 'auxiliary input changed'):
            preflight.inherited({}, bad)

    def test_accepted_base_identity_is_ordinary_history(self):
        files = json.loads(legacy.INHERITED.read_bytes())['files']
        changed = dict(files)
        changed[next(iter(changed))] = 'accepted-by-later-base'
        self.assertEqual(preflight.inherited(changed, changed), {})

    def test_jpeg_stale_output_fails_without_deletion(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            path = root / 'decomp/recovered/pascal-fast-script-98aa/JConsts.dcu'
            path.parent.mkdir(parents=True)
            path.write_bytes(b'user-generated-output')
            with self.assertRaisesRegex(ValueError, 'clean owned snapshot'):
                preflight.jpeg_outputs(root)
            self.assertEqual(path.read_bytes(), b'user-generated-output')

    def test_owned_state_refuses_foreign_nonempty_directory(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            state = root / '.local/state'
            state.mkdir(parents=True)
            (state / 'user-file').write_bytes(b'keep')
            with self.assertRaisesRegex(ValueError, 'Foreign process state'):
                owned_state(state, root)
            self.assertEqual((state / 'user-file').read_bytes(), b'keep')

    def test_owned_state_refuses_outside_workspace(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            with self.assertRaisesRegex(ValueError, 'owned workspace'):
                owned_state(root / 'outside', root)

    def test_mtime_preserving_input_change_is_refused(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            git(root, 'init')
            source = root / 'source.pas'
            source.write_bytes(b'original')
            git(root, 'add', '.')
            git(root, '-c', 'user.name=Fixture', '-c', 'user.email=fixture@example.invalid', 'commit', '-m', 'fixture')
            head = git(root, 'rev-parse', 'HEAD').decode().strip()
            tracked = p.tree(head, root)
            working_snapshot(root, head, tracked, Timings(), 'before')
            stat = source.stat()
            source.write_bytes(b'changed!')
            os.utime(source, ns=(stat.st_atime_ns, stat.st_mtime_ns))
            with self.assertRaisesRegex(ValueError, 'differs from committed snapshot'):
                working_snapshot(root, head, tracked, Timings(), 'after')

    def test_authenticated_cache_rejects_corruption_and_changed_inputs(self):
        with tempfile.TemporaryDirectory() as temp:
            store = cache_module.Store(Path(temp) / 'cache')
            calls = []
            def produce():
                calls.append(True)
                # Storage fixture only, never admitted as a native source proof.
                return dict(exit_code=0, source_credit=0), {'fixture.bin': b'checked'}
            key = {'source': 'one', 'checker': 'strict'}
            self.assertFalse(store.get('fixture123', key, produce)[2])
            self.assertTrue(store.get('fixture123', key, produce)[2])
            folder = store.root / 'entries/fixture123' / store.key('fixture123', key)
            (folder / 'fixture.bin').write_bytes(b'corrupt')
            self.assertFalse(store.get('fixture123', key, produce)[2])
            self.assertFalse(store.get('fixture123', {**key, 'checker': 'changed'}, produce)[2])
            self.assertEqual(len(calls), 3)

    def test_empty_artifact_archive_cannot_be_a_proof(self):
        from workers import artifacts
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / '.local').mkdir()
            with self.assertRaisesRegex(ValueError, 'No fresh Pascal'):
                artifacts(root, [])

    def test_artifact_archive_searches_past_unmapped_witness(self):
        import pefile
        from workers import artifacts

        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            local = root / '.local'
            local.mkdir()
            expected = b'body'
            for filename in ('Carrier.pas', 'Witness.dll', 'Witness.map', 'Carrier.dll', 'Carrier.map'):
                (local / filename).write_bytes(filename.encode())
            proof = root / 'proof.json'
            proof.write_text(json.dumps({'functions': [dict(
                compiled_va=0x404000, size=len(expected),
                compiled_sha256=hashlib.sha256(expected).hexdigest())]}), encoding='utf-8')
            header = SimpleNamespace(Machine=0x14c)
            optional = SimpleNamespace(ImageBase=0x400000)
            unmapped = SimpleNamespace(FILE_HEADER=header, OPTIONAL_HEADER=optional,
                get_data=Mock(side_effect=pefile.PEFormatError('Witness cannot map carrier RVA')))
            matched = SimpleNamespace(FILE_HEADER=header, OPTIONAL_HEADER=optional,
                                      get_data=Mock(return_value=expected))
            paths = [local / name for name in ('Carrier.pas', 'Witness.dll', 'Witness.map',
                                               'Carrier.dll', 'Carrier.map')]

            with patch.object(Path, 'rglob', return_value=iter(paths)), \
                 patch.object(pefile, 'PE', side_effect=(unmapped, matched)):
                archive = json.loads(artifacts(root, ['proof.json'])['artifacts.json'])
            unmapped.get_data.assert_called_once_with(0x4000, len(expected))
            matched.get_data.assert_called_once_with(0x4000, len(expected))
            self.assertIn('.local/Carrier.dll', archive)

            matched.get_data.return_value = b'wrong'
            with patch.object(Path, 'rglob', return_value=iter(paths)), \
                 patch.object(pefile, 'PE', side_effect=(unmapped, matched)):
                with self.assertRaisesRegex(ValueError, 'does not reproduce'):
                    artifacts(root, ['proof.json'])

    def test_toolchain_cache_requires_tracked_owned_inputs(self):
        from workers import tracked_toolchain
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            project = root / 'decomp/recovered'
            compiler = project / 'bin/DCC32.EXE'
            library = project / 'lib/System.dcu'
            compiler.parent.mkdir(parents=True)
            library.parent.mkdir()
            compiler.write_bytes(b'compiler-fixture')
            library.write_bytes(b'library-fixture')
            config = dict(compiler='bin/DCC32.EXE', library_directory='lib',
                          compiler_sha256=hashlib.sha256(compiler.read_bytes()).hexdigest(),
                          libraries=[dict(path='lib/System.dcu', sha256=hashlib.sha256(library.read_bytes()).hexdigest())])
            tracked = {path.relative_to(root).as_posix(): 'fixture' for path in (compiler, library)}
            self.assertEqual(len(tracked_toolchain(root, tracked, config)['files']), 2)
            (library.parent / 'unknown.cfg').write_bytes(b'extra')
            with self.assertRaisesRegex(ValueError, 'Untracked compiler-directory'):
                tracked_toolchain(root, tracked, config)

    def test_setup_executes_audited_parent_before_worker_hash(self):
        from workers import setup_arguments
        parent, work = Path('C:/owned/parent'), Path('C:/owned/worker')
        args = setup_arguments(parent, work)
        self.assertIn(str(parent / 'tools/recovery.py'), args)
        self.assertNotIn(str(work / 'tools/recovery.py'), args)
        self.assertEqual(args[args.index('--repo')+1], str(work))

    def test_structured_result_is_independent_of_console_progress(self):
        import runner
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / 'console.log').write_text('Updating files: 100%\nnot-json\n')
            path = root / 'result.json'
            path.write_text(json.dumps(dict(passed=True, head='captured')))
            self.assertEqual(runner.read_result(path, 'captured')['head'], 'captured')
            with self.assertRaisesRegex(ValueError, 'Wrong structured'):
                runner.read_result(path, 'other')

    def test_failure_summary_omits_large_code_dumps(self):
        result = triage.compact(dict(functions=[{'size': 12}], deferred=[
            dict(va=123, error='ABI refused', code='huge', native='huge')]))
        self.assertEqual(result['source_credit'], 0)
        self.assertEqual(result['failures'], [dict(va=123, error='ABI refused')])

    def test_identical_evidence_does_not_reopen_candidate(self):
        rows = [dict(va='00520000', evidence={'abi.json': 'fixed'})]
        self.assertFalse(triage.gate(rows, '00520000', {'abi.json': 'fixed'}))
        self.assertTrue(triage.gate(rows, '00520000', {'abi.json': 'new-fact'}))

    def test_observation_preserves_results_and_restores_functions(self):
        old_json, old_sha = json.loads, hashlib.sha256
        with profile_hooks.observe() as observed:
            self.assertEqual(json.loads('{"ok":true}'), {'ok': True})
            self.assertEqual(hashlib.sha256(b'a').hexdigest(), old_sha(b'a').hexdigest())
        self.assertIs(json.loads, old_json)
        self.assertIs(hashlib.sha256, old_sha)
        self.assertGreaterEqual(observed['json_parse']['calls'], 1)
        self.assertTrue(all(row['seconds'] >= 0 for row in observed.values()))


class Pipeline(unittest.TestCase):
    def run_fixture(self, mutate=False, twice=False):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp).resolve()
            git(root, 'init')
            (root / '.gitignore').write_text('.local/\n__pycache__/\n')
            (root / 'source.pas').write_bytes(b'original')
            unit = root / 'batch'
            unit.mkdir()
            (unit / 'build.py').write_text(
                "from pathlib import Path\n"
                "def run():\n"
                " p=Path('.local/count');p.parent.mkdir(exist_ok=True)\n"
                " p.write_text(str(int(p.read_text())+1)if p.exists()else'1')\n" +
                (" Path('source.pas').write_bytes(b'changed!')\n" if mutate else '') +
                " return ({'functions':[{'size':4}],'deferred':[]},'fresh-fixture')\n")
            (unit / 'verify.py').write_text("import build\na=build.run()\nassert a[1]=='fresh-fixture'\n" +
                                           ('build.run()\n' if twice else ''))
            result = subprocess.run([sys.executable, str(HERE / 'pipeline.py'), '--verify', 'batch/verify.py',
                                     '--record', '.local/result.json'], cwd=root, capture_output=True)
            record = json.loads((root / '.local/result.json').read_bytes())
            count = int((root / '.local/count').read_text())
            return result.returncode, record, count

    def test_one_fresh_producer_then_complete_consumer(self):
        code, record, count = self.run_fixture()
        self.assertEqual(code, 0)
        self.assertTrue(record['passed'])
        self.assertEqual(count, 1)
        self.assertEqual(record['producer_calls'], 1)
        self.assertEqual(record['source_credit'], 0)

    def test_changed_inputs_are_refused_before_consumer(self):
        code, record, count = self.run_fixture(mutate=True)
        self.assertNotEqual(code, 0)
        self.assertFalse(record['passed'])
        self.assertIn('Inputs changed', record['error']['message'])
        self.assertEqual(count, 1)

    def test_repeated_producer_request_is_refused(self):
        code, record, count = self.run_fixture(twice=True)
        self.assertNotEqual(code, 0)
        self.assertIn('more than once', record['error']['message'])
        self.assertEqual(count, 1)


if __name__ == '__main__':
    unittest.main()
