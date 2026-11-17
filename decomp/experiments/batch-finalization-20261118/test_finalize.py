import copy
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
import finalize as f

sys.path.insert(0,str(f.ROOT/'tools'))
import recovery_preflight as contracts


class FinalizationTests(unittest.TestCase):
    def fixture(self):
        old_project=dict(pascal=dict(functions=[]),pascal_layers=[])
        old_ledger=dict(binary_sha256='native',index_sha256='index',denominator=100,
            experiments=[],experiment_verifiers={},functions=[])
        baseline_project,baseline_ledger=copy.deepcopy(old_project),copy.deepcopy(old_ledger)
        class Repo:
            def json_at(self,base,path):
                return copy.deepcopy(baseline_project if path.endswith('project.json') else baseline_ledger)
        return Repo(),old_project,old_ledger

    def test_layer_overlap_refused(self):
        repo,project,_=self.fixture()
        body=dict(va=100,size=8,name='A',unit='U',link_proof=dict(compiled_va=1000))
        project['pascal_layers']=[dict(origin='recovered_pascal',module='new',functions=[body,dict(body,va=104)])]
        with self.assertRaisesRegex(contracts.Refusal,'overlaps'):
            contracts.inspect_project(repo,'base',project)

    def test_missing_installed_ledger_interval_refused(self):
        repo,_,ledger=self.fixture()
        with self.assertRaisesRegex(contracts.Refusal,'absent from ledger'):
            contracts.inspect_ledger(repo,'base',ledger,[((100,108),'recovered_pascal','new')])

    def test_overlapping_ledger_ranges_refused(self):
        repo,_,ledger=self.fixture()
        ledger['functions']=[dict(va=100,ranges=[[100,108]]),dict(va=104,ranges=[[104,112]])]
        with self.assertRaisesRegex(contracts.Refusal,'overlapping'):
            contracts.inspect_ledger(repo,'base',ledger,[])

    def test_claim_does_not_make_dirty_inputs_ready(self):
        with patch.object(f,'git',return_value=' M source.pas'):
            with self.assertRaisesRegex(ValueError,'dirty tree'):f.capture(Path('.'),'origin/main')

    def test_changed_head_or_base_invalidates_preflight(self):
        with patch.object(f,'capture',return_value=('other-head','base')):
            with self.assertRaisesRegex(ValueError,'changed'):f.unchanged(Path('.'),'origin/main','head','base')

    def test_failed_metadata_stops_before_snapshot_or_build(self):
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory).resolve()
            with patch.object(f,'capture',return_value=('head','base')), \
                 patch.object(f.subprocess,'run',return_value=subprocess.CompletedProcess([],2)) as run:
                with self.assertRaisesRegex(ValueError,'metadata'):f.check(root,'origin/main','tooling124')
                self.assertEqual(run.call_count,1)
            result=json.loads(next((root/'.local/finalization').glob('*/result.json')).read_bytes())
            self.assertFalse(result['passed']);self.assertFalse(result['publication_receipt'])
            self.assertEqual(result['compiler_invocations'],0)

    def test_failed_checkpoint_audit_does_not_issue_ready_result(self):
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory).resolve()
            results=[subprocess.CompletedProcess([],code) for code in (0,0,0,2)]
            with patch.object(f,'capture',return_value=('head','base')),patch.object(f,'unchanged'), \
                 patch.object(f.subprocess,'run',side_effect=results) as run:
                with self.assertRaisesRegex(ValueError,'checkpoint-audit'):f.check(root,'origin/main','tooling124')
                self.assertEqual(run.call_count,4)
                args=run.call_args.args[0]
                self.assertEqual(Path(args[args.index('--storage')+1]),root/'.local/f124')
            result=json.loads(next((root/'.local/finalization').glob('*/result.json')).read_bytes())
            self.assertFalse(result['passed']);self.assertFalse(result['full_exe_built'])

    def test_foreign_snapshot_never_removed(self):
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory).resolve();archive=root/'.local/finalization/trial';archive.mkdir(parents=True)
            (archive/'owner.json').write_text('{}')
            with patch.object(f,'git') as git:
                with self.assertRaisesRegex(ValueError,'Foreign'):f.remove_owned_snapshot(root,archive,archive/'snapshot','head')
                git.assert_not_called()


if __name__=='__main__':unittest.main()
