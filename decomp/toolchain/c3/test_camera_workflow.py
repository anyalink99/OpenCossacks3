"""Editing workflow regressions: preserve user work and enforce camera scope."""
import contextlib
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import camera_workflow as workflow
from fixed_image import ROOT, pascal_sets


class CameraWorkflowTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.folder = tempfile.TemporaryDirectory()
        cls.project = Path(cls.folder.name) / 'camera'
        workflow.initialize(cls.project, 'cubic')

    @classmethod
    def tearDownClass(cls):
        cls.folder.cleanup()

    def test_cubic_example_changes_only_motion_implementation(self):
        report = workflow.inspect_project(self.project)
        self.assertTrue(report['ready_for_compile'])
        self.assertEqual(report['changed_sources'], [workflow.MOTION_SOURCE])
        original = (ROOT / 'recovered' / workflow.MOTION_SOURCE).read_bytes()
        changed = (self.project / workflow.MOTION_SOURCE).read_bytes()
        self.assertEqual(original.count(workflow.COSINE.encode()), 2)
        self.assertEqual(changed, original.replace(workflow.COSINE.encode(), workflow.CUBIC.encode()))
        self.assertEqual(original.replace(b'\r\n', b'\n').split(b'\nimplementation\n')[0],
                         changed.replace(b'\r\n', b'\n').split(b'\nimplementation\n')[0])
        self.assertFalse((self.project / 'build').exists())
        self.assertEqual(sum(len(layer['accepted_functions']) for layer in report['layers']), 58)

    def test_reinitialization_preserves_edited_work(self):
        source = self.project / workflow.MOTION_SOURCE
        before = source.read_bytes()
        with self.assertRaisesRegex(ValueError, 'existing edits are preserved'):
            workflow.initialize(self.project)
        self.assertEqual(source.read_bytes(), before)

    def test_interface_change_blocks_before_compilation(self):
        source = self.project / workflow.MOTION_SOURCE
        before = source.read_bytes()
        try:
            source.write_bytes(before.replace(b'var DeltaTime:Double', b'var DeltaTime:Single'))
            report = workflow.inspect_project(self.project)
            self.assertFalse(report['ready_for_compile'])
            self.assertIn('camera_public_abi_changed', str(report['layers']))
            with patch.object(workflow, 'build_project') as compiler:
                with self.assertRaisesRegex(ValueError, 'preflight failed'):
                    workflow.build(self.project)
                compiler.assert_not_called()
        finally:
            source.write_bytes(before)

    def test_assembly_or_other_pascal_edit_cannot_escape_camera_scope(self):
        manifest = workflow.read_manifest(self.project)
        ordinary = next(s for s in pascal_sets(manifest) if s.get('module') != 'camera')
        sources = [manifest['chunks'][0]['source'], ordinary['sources'][0]['path']]
        for name in sources:
            with self.subTest(source=name):
                path = self.project / name
                before = path.read_bytes()
                try:
                    path.write_bytes(before + b'\n')
                    report = workflow.inspect_project(self.project)
                    self.assertFalse(report['ready_for_compile'])
                    self.assertIn(name, report['outside_camera_changes'])
                finally:
                    path.write_bytes(before)

    def test_manifest_change_cannot_declare_a_new_accepted_entry(self):
        path = self.project / 'project.json'
        before = path.read_bytes()
        try:
            manifest = json.loads(before)
            manifest['pascal_layers'][-1]['functions'][0]['va'] += 4
            path.write_text(json.dumps(manifest), encoding='utf-8')
            with self.assertRaisesRegex(ValueError, 'manifest changed'):
                workflow.inspect_project(self.project)
        finally:
            path.write_bytes(before)

    def test_imported_camera_type_copies_cannot_bypass_abi_contract(self):
        for unit in ('CameraMotion', 'CameraPresets'):
            with self.subTest(unit=unit):
                path = self.project / 'pascal-camera-frame' / (unit + '.pas')
                before = path.read_bytes()
                try:
                    path.write_bytes(before.replace(b'X,Y,Z:Single', b'X,Y,Z:Double')
                                     .replace(b'X, Y, Z: Single', b'X, Y, Z: Double'))
                    self.assertNotEqual(before, path.read_bytes())
                    report = workflow.inspect_project(self.project)
                    self.assertFalse(report['ready_for_compile'])
                    self.assertIn('camera_dependency_source_changed', str(report['layers']))
                finally:
                    path.write_bytes(before)

    def test_refuses_to_create_project_within_accepted_source(self):
        with self.assertRaisesRegex(ValueError, 'outside recovered'):
            workflow.initialize(ROOT / 'recovered' / 'nested')

    def test_inspect_cli_json_is_usable(self):
        with contextlib.redirect_stdout(io.StringIO()) as stream:
            self.assertEqual(workflow.main(['inspect', '--project', str(self.project)]), 0)
        report = json.loads(stream.getvalue())
        self.assertTrue(report['ready_for_compile'])
        self.assertEqual({r['unit'] for r in report['layers']},
                         {'CameraPresets', 'CameraMotion', 'CameraFrame'})


if __name__ == '__main__':
    unittest.main()
