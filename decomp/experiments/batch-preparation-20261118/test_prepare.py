"""Preparation refusal cases; no compiler, proof producer or accepted source edits."""
import copy
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import types
import unittest
from unittest.mock import patch

import prepare as p


class PreparationTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name).resolve()
        self.entry = 'decomp/recovered/carrier/Probe.dpr'
        self.unit = 'decomp/recovered/units/Example.pas'
        self.write(self.unit, 'unit Example; interface implementation end.')
        self.write(self.entry, "library Probe; uses Example in '..\\units\\Example.pas'; begin end.")
        self.recipe = dict(carrier=dict(profile=p.PROFILE, entry=self.entry,
                                      sources=[self.entry, self.unit]))

    def write(self, name, value):
        path = self.root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(value, encoding='utf-8')
        return path

    def pins(self):
        return {name:p.sha(self.root/name) for name in (self.entry, self.unit)}

    def refused(self, code, callback):
        with self.assertRaises(p.Refusal) as context:
            callback()
        self.assertEqual(context.exception.code, code)

    def test_tested_relative_layout_and_comments(self):
        self.write(self.entry, "library Probe; {uses Fake in 'bad';} // uses Wrong;\n"
                   "uses Example in '..\\units\\Example.pas'; begin end.")
        self.assertEqual(p.source_paths(self.root, self.recipe, self.pins()),
                         sorted([self.entry, self.unit]))

    def test_historical_forward_slash_failure_before_compile(self):
        self.write(self.entry, "library Probe; uses Example in '../units/Example.pas'; begin end.")
        with patch.object(subprocess, 'Popen', side_effect=AssertionError('Compiler started')):
            self.refused('dcc_path_separator', lambda:p.source_paths(self.root,self.recipe,self.pins()))

    def test_missing_relative_source(self):
        pins = self.pins()
        (self.root/self.unit).unlink()
        self.refused('missing_or_linked_unit', lambda:p.source_paths(self.root,self.recipe,pins))

    def test_unpinned_or_changed_source(self):
        pins = self.pins()
        del pins[self.unit]
        self.refused('source_pin', lambda:p.source_paths(self.root,self.recipe,pins))
        pins = self.pins()
        self.write(self.unit, 'changed')
        self.refused('source_pin', lambda:p.source_paths(self.root,self.recipe,pins))

    def test_ambiguous_dcu_search_and_conditional_dpr_refused(self):
        for source, code in [("library P; uses Example; begin end.", 'unsupported_uses'),
                             ("library P; {$IFDEF X} uses Example; {$ENDIF} begin end.", 'unsupported_directive')]:
            self.write(self.entry, source)
            self.refused(code, lambda:p.source_paths(self.root,self.recipe,self.pins()))

    def test_escape_and_extra_source_refused(self):
        self.write(self.entry, "library P; uses Example in 'C:\\outside.pas'; begin end.")
        self.refused('unsafe_unit_path', lambda:p.source_paths(self.root,self.recipe,self.pins()))
        self.write(self.entry, "library P; uses Example in '..\\units\\Example.pas'; begin end.")
        self.recipe['carrier']['sources'].append('decomp/recovered/other.pas')
        self.refused('source_inventory', lambda:p.source_paths(self.root,self.recipe,self.pins()))

    def test_pins_cannot_traverse_or_alias_a_drive(self):
        for name in ('../secret', 'C:/secret', 'C:secret', '/secret', 'decomp\\secret', 'decomp/file:stream'):
            self.refused('unsafe_path', lambda:p.safe(self.root,name))

    def test_duplicate_pin_key_refused(self):
        path = self.write('pins.json', '{"one":"a","one":"b"}')
        self.refused('duplicate_key', lambda:p.read(path))

    def test_unregistered_from_import_function_and_its_globals(self):
        self.write('decomp/fixture/leaf.py', 'def value(): return 1\n')
        self.write('decomp/fixture/helper.py',
            "import importlib.util\nfrom pathlib import Path\n"
            "s=importlib.util.spec_from_file_location('absent_leaf',Path(__file__).with_name('leaf.py'))\n"
            "m=importlib.util.module_from_spec(s);s.loader.exec_module(m)\n"
            "def value(): return m.value()\n")
        entry = self.write('decomp/fixture/entry.py',
            "import importlib.util\nfrom pathlib import Path\n"
            "s=importlib.util.spec_from_file_location('absent_helper',Path(__file__).with_name('helper.py'))\n"
            "m=importlib.util.module_from_spec(s);s.loader.exec_module(m)\n"
            "value=m.value\ndel m\n")
        module = p.load(entry, '_fixture_entry')
        self.assertNotIn('absent_helper', sys.modules)
        self.assertEqual(set(p.helper_inventory(self.root,module)),
                         {'decomp/fixture/entry.py','decomp/fixture/helper.py','decomp/fixture/leaf.py'})

    def test_property_getter_globals_are_inventoried(self):
        helper = self.write('decomp/fixture/property.py', 'class View:\n @property\n def size(self): return 4\n')
        loaded = p.load(helper, '_absent_property')
        entry = self.write('decomp/fixture/entry.py', '# entry')
        module = types.ModuleType('entry');module.__file__=str(entry);module.View=loaded.View
        self.assertIn('decomp/fixture/property.py',p.helper_inventory(self.root,module))

    def test_inventory_does_not_execute_main(self):
        self.write('decomp/fixture/entry.py',
                   "if __name__=='__main__': raise RuntimeError('producer ran')\n")
        report = p.isolated(self.root, 'inventory', 'decomp/fixture/entry.py')
        self.assertEqual(report['compiler_invocations'],0)

    def test_import_cannot_launch_a_compiler_or_other_child(self):
        self.write('decomp/fixture/entry.py',
                   "import subprocess,sys\nsubprocess.run([sys.executable,'-c','raise RuntimeError()'])\n")
        self.refused('import_process_launch',lambda:p.isolated(self.root,'inventory','decomp/fixture/entry.py'))

    def test_missing_loaded_helper_is_detected_before_checkpoint(self):
        recipe=p.read(p.HERE/'action-dispatch.json')
        self.refused('missing_helper_pins',lambda:p.check(p.ROOT,recipe,
                      {'decomp/unpinned-helper.py':'0'*64}))

    def test_original_action_inventory_missing_dynamic_helpers(self):
        recipe=p.read(p.HERE/'action-dispatch.json')
        recipe['verifier']=recipe['verifier'].replace('validate.py','verify.py')
        recipe['pins']['path']=recipe['pins']['path'].replace('validation-inputs.json','inputs-sha256.json')
        self.refused('missing_helper_pins',lambda:p.check(p.ROOT,recipe))

    def test_actual_checkpoint_routes_remain_isolated(self):
        recipe=p.read(p.HERE/'action-dispatch.json')
        good=p.isolated(p.ROOT,'pin-contract',recipe['verifier'],'tooling124')
        self.assertEqual(good['pin_manifest']['count'],57)
        self.refused('checkpoint_pin_contract',lambda:p.isolated(p.ROOT,'pin-contract',recipe['verifier'],'process123'))
        self.assertEqual(p.isolated(p.ROOT,'pin-contract',recipe['verifier'],'tooling124')['pin_manifest'],
                         good['pin_manifest'])

    def test_checkpoint_membership_excludes_staged_new_files(self):
        # Minimal contract records the membership supplied to a route; the real
        # pin checker is exercised separately against the production batch.
        self.write(p.ROUTES['tooling124'],
            "def root_pins(root,script,tracked,checked):\n"
            " if script not in tracked: raise ValueError('uncommitted verifier')\n"
            " return {'manifest':script}\n")
        self.write('decomp/existing.py','# existing')
        git=lambda *args:subprocess.run(['git',*args],cwd=self.root,check=True,capture_output=True)
        git('init','-q');git('add','decomp')
        git('-c','user.name=Fixture','-c','user.email=fixture@example.invalid',
            '-c','commit.gpgSign=false','commit','-qm','Fixture')
        self.write('decomp/staged.py','# staged');git('add','decomp/staged.py')
        self.refused('checkpoint_pin_contract',lambda:p.isolated(self.root,'pin-contract','decomp/staged.py','tooling124'))
        self.assertEqual(p.isolated(self.root,'pin-contract','decomp/existing.py','tooling124')['pin_manifest'],
                         {'manifest':'decomp/existing.py'})

    def test_real_preparation_does_not_change_frozen_pins(self):
        recipe=p.read(p.HERE/'action-dispatch.json')
        before=p.sha(p.ROOT/recipe['pins']['path'])
        result=p.check(p.ROOT,recipe)
        self.assertTrue(result['passed'])
        self.assertEqual(result['compiler_invocations'],0)
        self.assertEqual(p.sha(p.ROOT/recipe['pins']['path']),before)


if __name__=='__main__':
    unittest.main()
