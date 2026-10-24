"""Independent native-view layout controls using actual recovered Pascal units."""
import copy
import json
from pathlib import Path
import shutil
import tempfile
import unittest

import camera_contract as contract
from fixed_image import ROOT, digest
from address_link import load_pe


class CameraContractTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        (ROOT/'.local').mkdir(exist_ok=True)
        cls.manifest = json.loads((ROOT/'recovered/project.json').read_text(encoding='utf-8'))
        cls.native = load_pe((ROOT/'game/cossacks.exe').read_bytes())

    def test_native_bound_method_alias_resolves_to_accepted_pascal(self):
        frame = contract.boundary_inventory(self.manifest, self.native)[2]
        alias = next(b for b in frame['bindings'] if b['symbol'] == 'CameraFrame.BoundedTarget')
        self.assertEqual(alias['kind'], 'installed_pascal')
        self.assertEqual(alias['installed']['name'], 'TCameraFrameView.ComputeBoundedTarget')
        self.assertEqual(set(alias['accepted_body_callers']), {'UpdateFree', 'UpdateElastic'})
        presets = contract.boundary_inventory(self.manifest, self.native)[0]
        accessor = next(b for b in presets['bindings'] if b['symbol'] == 'CameraPresets.GetCameraInfoManager')
        self.assertEqual(accessor['kind'], 'installed_pascal')
        self.assertEqual(accessor['installed'], {'name': 'sub_00710270', 'unit': 'C3NativePrimitives'})

    def test_class_metadata_in_code_section_is_not_misreported_as_function(self):
        frame = contract.boundary_inventory(self.manifest, self.native)[2]
        vmt = next(b for b in frame['bindings'] if b['symbol'] == 'CameraFrame.UnitClass')
        self.assertEqual(vmt['kind'], 'native_executable_section')
        self.assertIsNone(vmt['installed'])
        self.assertEqual(vmt['accepted_body_callers'], ['UpdateDynModes'])
        root = next(b for b in frame['bindings'] if b['symbol'] == 'CameraFrame.ScriptRootSlot')
        self.assertEqual(root['kind'], 'native_nonexecutable_section')

    def test_binding_outside_image_rejects(self):
        manifest = copy.deepcopy(self.manifest)
        layer = next(s for s in manifest['pascal_layers'] if s.get('module') == 'camera')
        layer['camera_bindings'][0]['native_va'] = 0xDEADBEEF
        with self.assertRaisesRegex(ValueError, 'outside native image'):
            contract.boundary_inventory(manifest, self.native)

    def test_archived_compiler_artifacts_retain_frozen_bytes(self):
        archive = ROOT/'experiments/camera-completion-20261025'
        report = json.loads((archive/'contract-report.json').read_text(encoding='utf-8'))
        for name, expected in report['probe_artifacts'].items():
            with self.subTest(artifact=name):
                self.assertEqual(digest((archive/'contract-report-probe'/name).read_bytes()), expected)

    def test_actual_compiler_detects_shift_even_after_interface_hash_updated(self):
        # Give the mutated interface its own declared hash. A hash-only check
        # would pass; native offsets must still reject the compiler's result.
        with tempfile.TemporaryDirectory(dir=ROOT/'.local') as folder:
            project = Path(folder)/'project'
            shutil.copytree(ROOT/'recovered', project,
                            ignore=shutil.ignore_patterns('build', '__pycache__', 'batch.lock'))
            path = project/'pascal-camera-motion/CameraMotion.pas'
            source = path.read_text(encoding='utf-8')
            self.assertEqual(source.count('SmoothRelative:TVector3;'), 1)
            source = source.replace('SmoothRelative:TVector3;', 'Injected:Byte;SmoothRelative:TVector3;')
            path.write_text(source, encoding='utf-8')
            manifest = copy.deepcopy(self.manifest)
            layer = next(s for s in manifest['pascal_layers'] if s.get('camera_unit') == 'CameraMotion')
            layer['camera_interface_sha256'] = digest(source.split('\nimplementation\n', 1)[0].encode('utf-8'))
            (project/'project.json').write_text(json.dumps(manifest), encoding='utf-8')
            with self.assertRaisesRegex(ValueError, 'camera_native_layout_changed.*SmoothRelative'):
                contract.verify(project, Path(folder)/'report.json')


if __name__ == '__main__':
    unittest.main()
