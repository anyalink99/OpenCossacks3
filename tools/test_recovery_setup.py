import hashlib,io,json,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
import recovery_setup as setup

class SetupControls(unittest.TestCase):
    def fixture(self,name):
        root=Path(name);(root/'decomp/recovered/build').mkdir(parents=True)
        reference=root/'decomp/recovered/build/cossacks.exe';reference.write_bytes(b'fixture binary')
        return root,reference,hashlib.sha256(reference.read_bytes()).hexdigest()
    def test_missing_reference_is_materialized_from_pinned_included_image(self):
        with tempfile.TemporaryDirectory()as name:
            root,reference,value=self.fixture(name)
            with patch.object(setup,'BINARY_SHA',value):setup.setup(root,skip_venv=True)
            self.assertEqual((root/'decomp/game/cossacks.exe').read_bytes(),reference.read_bytes())
            self.assertTrue((root/'.local/recovery-config.json').exists())
    def test_existing_changed_reference_is_not_overwritten(self):
        with tempfile.TemporaryDirectory()as name:
            root,reference,value=self.fixture(name);binary=root/'decomp/game/cossacks.exe';binary.parent.mkdir();binary.write_bytes(b'user changed binary')
            with patch.object(setup,'BINARY_SHA',value),self.assertRaisesRegex(ValueError,'not overwritten'):setup.setup(root,skip_venv=True)
            self.assertEqual(binary.read_bytes(),b'user changed binary')
    def test_unpinned_archive_never_extracts(self):
        with tempfile.TemporaryDirectory()as name:
            root,reference,value=self.fixture(name);(root/'recovery').mkdir();(root/'recovery/toolchain-lock.json').write_text('{"rpc_files":{}}')
            with patch.object(setup,'BINARY_SHA',value),patch('recovery_setup.urllib.request.urlopen',return_value=io.BytesIO(b'untrusted download')),self.assertRaisesRegex(ValueError,'archive hash'):
                setup.setup(root,uv=str(root/'uv.exe'),install_rpc=True,skip_venv=True)
            self.assertFalse((root/'.local/tools/ghidra-rpc').exists())
    def test_existing_modified_rpc_source_is_preserved(self):
        with tempfile.TemporaryDirectory()as name:
            root,reference,value=self.fixture(name);rpc=root/'.local/tools/ghidra-rpc';rpc.mkdir(parents=True);(rpc/'tool.py').write_bytes(b'user edits')
            (root/'recovery').mkdir();(root/'recovery/toolchain-lock.json').write_text(json.dumps({'rpc_files':{'tool.py':hashlib.sha256(b'original').hexdigest()}}))
            with patch.object(setup,'BINARY_SHA',value),self.assertRaisesRegex(ValueError,'preserved'):
                setup.setup(root,uv=str(root/'uv.exe'),install_rpc=True,skip_venv=True)
            self.assertEqual((rpc/'tool.py').read_bytes(),b'user edits')
    def test_repo_dependency_freeze_is_content_pinned(self):
        root=Path(__file__).resolve().parents[1];lock=json.loads((root/'recovery/toolchain-lock.json').read_bytes())
        self.assertEqual(setup.sha(root/'tools/ghidra-rpc.uv.lock'),lock['rpc_files']['uv.lock'])
    def test_separate_experiment_requires_its_declared_in_repo_verifier(self):
        from recovery import experiment_scripts
        from recovery_coordination import Refusal
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);ledger={'experiments':['proof.json']};(root/'proof.json').write_text('{}')
            with self.assertRaises(Refusal)as failure:experiment_scripts(root,ledger)
            self.assertEqual(failure.exception.code,'experiment_verifier_missing')
            ledger['experiment_verifiers']={'proof.json':'../outside.py'}
            with self.assertRaises(Refusal)as failure:experiment_scripts(root,ledger)
            self.assertEqual(failure.exception.code,'experiment_verifier_outside')
            (root/'verify.py').write_text('print("fresh proof")')
            ledger['experiment_verifiers']['proof.json']='verify.py'
            self.assertEqual(experiment_scripts(root,ledger),['verify.py'])

if __name__=='__main__':unittest.main()
