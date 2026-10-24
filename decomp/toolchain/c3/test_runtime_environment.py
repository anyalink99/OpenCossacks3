import tempfile,unittest
from pathlib import Path
from unittest.mock import patch
from types import SimpleNamespace
from runtime_environment import copy_tree,configure_owned,active_mods,inventory,snapshot,verify_snapshot,bootstrap_owned_profile

class RuntimeEnvironment(unittest.TestCase):
    def test_hardware_bootstrap_is_owned_minimal_and_source_unchanged(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);documents=root/'documents';documents.mkdir()
            user=documents/'cossacks';user.mkdir();source=user/'hardware.info';source.write_bytes(b'hardware detection')
            (user/'profile.ini').write_bytes(b'personal configuration')
            targets=[]
            for variant in ('baseline','cubic'):
                package=root/'run'/variant;package.mkdir(parents=True)
                (package/'cossacks.ini').write_text('GameSaveDirectoryPath=cossacks\n')
                configure_owned(package,'none')
                evidence=bootstrap_owned_profile(package,source,documents)
                target=Path(evidence['destination']);targets.append(target)
                self.assertEqual(target.read_bytes(),source.read_bytes())
                self.assertEqual([p.name for p in target.parent.iterdir()],['hardware.info'])
                with self.assertRaisesRegex(ValueError,'existing owned profile'):
                    bootstrap_owned_profile(package,source,documents)
            self.assertNotEqual(targets[0].parent,targets[1].parent)
            self.assertEqual(source.read_bytes(),b'hardware detection')
            self.assertEqual((user/'profile.ini').read_bytes(),b'personal configuration')
    def test_hardware_bootstrap_rejects_profile_escape_before_write(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);package=root/'package';package.mkdir();source=root/'hardware.info';source.write_bytes(b'hardware')
            (package/'cossacks.ini').write_text('GameSaveDirectoryPath=../cossacks\n')
            with self.assertRaisesRegex(ValueError,'does not match package'):
                bootstrap_owned_profile(package,source,root)
            self.assertEqual(sorted(p.name for p in root.iterdir()),['hardware.info','package'])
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
    def test_snapshot_rejects_marker_only_and_changed_assets(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);source=root/'installed';source.mkdir()
            for folder in ['data','scripts','mods']:(source/folder).mkdir()
            (source/'data/asset').write_bytes(b'asset')
            (source/'scripts/main').write_bytes(b'script')
            (source/'mods/mods.ini').write_text('dir = workshop\n dis = False\n')
            (source/'steam_api.dll').write_bytes(b'dll')
            owned=root/'owned';snapshot(source,owned)
            self.assertEqual(verify_snapshot(owned)['files'],3)
            self.assertEqual(active_mods(owned/'mods/mods.ini'),[])
            (owned/'data/asset').write_bytes(b'other')
            with self.assertRaisesRegex(ValueError,'content changed'):verify_snapshot(owned)
            (owned/'data/asset').write_bytes(b'asset');(owned/'data/extra').touch()
            with self.assertRaisesRegex(ValueError,'inventory changed'):verify_snapshot(owned)
    def test_snapshot_manifest_path_must_identify_copy(self):
        import json
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'owned-assets.json').write_text(json.dumps({'source':str(root),'owned_snapshot':str(root)}))
            with self.assertRaisesRegex(ValueError,'separate'):verify_snapshot(root)
    def test_launch_provenance_cannot_be_replaced_by_marker_boolean(self):
        import json
        from runtime_verify import deployment_image
        from fixed_image import TARGET
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'cossacks.exe').write_bytes(b'fixture')
            (root/'deployment.json').write_text(json.dumps({'exe_sha256':TARGET,'runtime_environment':{'bulk_assets_owned':True}}))
            with patch('runtime_verify.digest',return_value=TARGET),self.assertRaisesRegex(ValueError,'owned asset provenance'):
                deployment_image(root,require_owned_assets=True)

if __name__=='__main__':unittest.main()
