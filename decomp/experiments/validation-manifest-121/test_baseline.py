import hashlib
from pathlib import Path
import tempfile
import unittest

import baseline


class SideOutputs(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        self.directory = self.root / baseline.DIRECTORY
        self.directory.mkdir()
        self.settings = {'source_directory': baseline.DIRECTORY,
                         'entry_point': 'ScriptProbe98aa.dpr', 'sources': []}
        for name in baseline.PAIRS.values():
            data = ('source ' + name).encode()
            (self.directory / name).write_bytes(data)
            self.settings['sources'].append({'path': baseline.DIRECTORY + '/' + name,
                                            'sha256': hashlib.sha256(data).hexdigest()})

    def tearDown(self):
        self.temp.cleanup()

    def compile(self, project, settings):
        for name in baseline.PAIRS:
            (self.directory / name).write_bytes(b'generated')
        return 'compiled PE'

    def test_owned_side_outputs_removed_inputs_preserved(self):
        before = baseline.services.inputs.files(self.directory)
        self.assertEqual(baseline.owned_compile(self.root, self.settings, self.compile), 'compiled PE')
        self.assertEqual(baseline.services.inputs.files(self.directory), before)

    def test_existing_output_not_deleted(self):
        target = self.directory / 'jpeg.dcu'
        target.write_bytes(b'preexisting')
        with self.assertRaisesRegex(ValueError, 'absent before'):
            baseline.owned_compile(self.root, self.settings, self.compile)
        self.assertEqual(target.read_bytes(), b'preexisting')

    def test_source_change_during_compile_is_rejected(self):
        def mutate(project, settings):
            self.compile(project, settings)
            (self.directory / 'jpeg.pas').write_bytes(b'changed')
        with self.assertRaisesRegex(ValueError, 'changed an input'):
            baseline.owned_compile(self.root, self.settings, mutate)

    def test_unexpected_output_is_rejected_and_preserved(self):
        def mutate(project, settings):
            self.compile(project, settings)
            (self.directory / 'unexpected.bin').write_bytes(b'new')
        with self.assertRaisesRegex(ValueError, 'Unexpected'):
            baseline.owned_compile(self.root, self.settings, mutate)
        self.assertTrue((self.directory / 'unexpected.bin').exists())

    def test_pin_change_is_rejected(self):
        self.settings['sources'][0]['sha256'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'pin mismatch'):
            baseline.owned_compile(self.root, self.settings, self.compile)

    def test_other_layers_are_untouched(self):
        self.assertEqual(baseline.owned_compile(self.root, {'source_directory': 'other'},
                                               lambda project, settings: 'other PE'), 'other PE')


if __name__ == '__main__':
    unittest.main()
