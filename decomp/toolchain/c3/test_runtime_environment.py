import tempfile,unittest
from pathlib import Path
from unittest.mock import patch
from types import SimpleNamespace
from runtime_environment import copy_tree,configure_owned,active_mods,inventory

class RuntimeEnvironment(unittest.TestCase):
    def test_owned_config_does_not_change_source(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);source=root/'installed';source.mkdir();(source/'mods.ini').write_text('dir = external\\mod\n dis = False\n')
            original=(source/'mods.ini').read_bytes();package=root/'package';package.mkdir()
            copy_tree(source,package/'mods');(package/'cossacks.ini').write_text('LogFileEnabled = false\nLogFileRoot = false\nGameSaveDirectoryPath=cossacks\n')
            result=configure_owned(package,'none')
            self.assertEqual((source/'mods.ini').read_bytes(),original)
            self.assertEqual(result['active_mods_after'],[]);self.assertEqual(len(result['active_mods_before']),1)
            self.assertIn('LogFileEnabled = true',(package/'cossacks.ini').read_text())
    def test_copy_keeps_explicit_mod_state(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'mods').mkdir();(root/'mods/mods.ini').write_text('dir = workshop\n dis = False\n')
            self.assertEqual(configure_owned(root,'copy')['active_mods_after'],['workshop'])
    def test_existing_destination_is_preserved(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'old').mkdir();(root/'new').mkdir();(root/'new/sentinel').write_text('keep')
            with self.assertRaises(ValueError):copy_tree(root/'old',root/'new')
            self.assertEqual((root/'new/sentinel').read_text(),'keep')
    def test_reparse_entry_rejects_before_traversal(self):
        entry=SimpleNamespace(path='untrusted-junction',stat=lambda **k:SimpleNamespace(st_file_attributes=0x400),is_symlink=lambda:False)
        with tempfile.TemporaryDirectory()as name:
            with patch('runtime_environment.os.scandir',return_value=[entry]),self.assertRaisesRegex(ValueError,'reparse'):
                inventory(Path(name))

if __name__=='__main__':unittest.main()
