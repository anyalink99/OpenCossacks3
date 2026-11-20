import hashlib
import importlib.util
from datetime import date
import os
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

from audit import committed_inputs, unique_role_inputs
from native_inputs import AssemblyReads


ROOT = Path(__file__).resolve().parents[3]


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, ROOT / path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


inputs = load('cache_inputs_fixture', 'decomp/experiments/validation-cache-54/inputs.py')
collect = load('coverage_fixture', 'docs/recovery-progress-history/collect.py')
roles = load('roles_fixture', 'decomp/experiments/save-replay-38/archival_verify.py')


class PerformanceTests(unittest.TestCase):
    def test_assembly_keeps_exact_inputs_and_detects_changed_directives(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            source, executable = root / 'body.asm', root / 'nasm.exe'
            left, right = root / 'left.inc', root / 'copy.inc'
            executable.write_bytes(b'tool')
            left.write_text("incbin 'data.bin'\n")
            right.write_text("incbin 'data.bin'\n")
            (root / 'data.bin').write_bytes(b'native data')
            source.write_text("%include 'left.inc'\n")
            optimized = AssemblyReads(inputs)
            with patch.dict(os.environ, NASMENV=''):
                baseline = inputs.assembly(executable, source)
                self.assertEqual(optimized(executable, source), baseline)
                self.assertEqual(optimized(executable, source), baseline)
                source.write_text("%include 'copy.inc'\n")
                after = optimized(executable, source)
                self.assertNotEqual(after, baseline)
                self.assertEqual(after, inputs.assembly(executable, source))
                source.write_text('%include VAR\n')
                with self.assertRaisesRegex(inputs.Unsupported, 'Dynamic assembler include'):
                    optimized(executable, source)
            with patch.dict(os.environ, NASMENV='-fbin'):
                with self.assertRaisesRegex(inputs.Unsupported, 'Unmodelled NASM environment'):
                    optimized(executable, source)

    def test_changed_snapshot_for_same_day_recomputes_and_carries_forward(self):
        first, second, third = (date(2026, 11, day) for day in (18, 19, 20))
        snapshots = {'prior': {'source_bytes': 10}, 'old-tip': {'source_bytes': 20}}
        compute = Mock()
        compute.snapshot.return_value = {'source_bytes': 25}
        with (patch.object(collect, 'git', return_value=b'root\n'),
              patch.object(collect, 'History', return_value=compute)):
            rows = list(collect.daily_rows('revision', {first: 'prior', second: 'new-tip'},
                                           second, third, snapshots))
        compute.snapshot.assert_called_once_with('new-tip')
        self.assertEqual([row['snapshot_commit'] for row in rows], ['new-tip', 'new-tip'])
        self.assertEqual([row['daily_delta_bytes'] for row in rows], [15, 0])
        self.assertEqual([row['snapshot_on_date'] for row in rows], [1, 0])

    def test_audit_reuses_committed_bundle_and_rechecks_working_manifest(self):
        root = ROOT
        expanded_digest = hashlib.sha256(b'canonical').hexdigest()
        manifest = SimpleNamespace(check=Mock(return_value={'expanded_sha256': expanded_digest}),
                                   sha=lambda data: hashlib.sha256(data).hexdigest(),
                                   canonical=Mock(return_value=b'canonical'))
        policy = SimpleNamespace(tree=Mock(return_value={'bundle': 'blob'}),
                                 load_json=Mock(return_value={'decoded': True}))
        original_tree, original_load = policy.tree, policy.load_json
        def require(condition, error):
            if not condition:
                raise ValueError(error)
        catalog = SimpleNamespace(p=policy, manifest=manifest, LEGACY='project',
                                  storage_path=lambda name: name == 'bundle', require=require,
                                  verify_catalog=Mock(return_value={}),
                                  old=SimpleNamespace(roles=roles),
                                  original_audit=Mock(return_value={'result': True}))
        tooling = SimpleNamespace(legacy=catalog, original_audit=Mock())
        original_audit = tooling.original_audit
        with committed_inputs(tooling, root, 'old', 'current'):
            tooling.original_audit(root, 'old', 'current')
            policy.load_json('old', 'project', root)
            tooling.original_audit(root, 'old', 'current')
            manifest.check.return_value = {'expanded_sha256': 'changed working bundle'}
            with self.assertRaisesRegex(ValueError, 'Working bundle differs'):
                tooling.original_audit(root, 'old', 'current')
        self.assertEqual(original_load.call_count, 1)
        self.assertEqual(original_tree.call_count, 2)
        self.assertEqual(manifest.check.call_count, 3)
        self.assertEqual(catalog.original_audit.call_count, 2)
        self.assertIs(policy.tree, original_tree)
        self.assertIs(tooling.original_audit, original_audit)

    def test_unique_role_inputs_preserve_old_classifier_and_rejections(self):
        base = {'compiler': 'tools/DCC32.EXE', 'library_directory': 'tools/lib',
                'sources': [{'path': 'pascal/base.dpr'}], 'libraries': [{'path': 'tools/lib/a.dcu'}]}
        layer = dict(base, source_directory='other', compiler_support=[{'path': 'tools\\lib\\a.dcu'}])
        project = {'pascal': base, 'pascal_layers': [layer], 'chunks': [{'source': 'asm/a.asm'}]}
        original, expected = roles.generated_roles(ROOT, project)
        optimized, actual = roles.generated_roles(ROOT, unique_role_inputs(project))
        self.assertEqual(expected, actual)
        paths = ['decomp/recovered/build/a.bin', 'decomp/recovered/other/build/probe.dll',
                 'decomp/recovered/other/build/probe.pas', 'decomp/recovered/tools/lib/a.dcu']
        self.assertEqual([original(path) for path in paths], [optimized(path) for path in paths])
        layer['compiler_support'].append({'path': 'other/build/unsafe.dcu'})
        for version in (project, unique_role_inputs(project)):
            with self.assertRaisesRegex(AssertionError, 'misclassified'):
                roles.generated_roles(ROOT, version)


if __name__ == '__main__':
    unittest.main()
