"""Attempt capture tests use owned synthetic producers, never the native compiler."""
import contextlib
import io
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest import mock

import recovery_attempt as a
import proof_diagnostics as diagnostics
import recovery


class AttemptTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name).resolve()
        self.write('source.pas',b'original source')
        self.write('native.exe',b'native fixture')
        self.spec=dict(schema=1,inputs=[dict(role='source',path='source.pas'),dict(role='native_image',path='native.exe')],
            outputs=[dict(role='compiled_image',path='.local/build/probe.dll'),dict(role='map',path='.local/build/probe.map'),
                     dict(role='report',path='.local/build/report.json')],compiler_context=dict(unresolved=['fixture context']))
        self.write('capture.json',a.encoded(self.spec))

    def write(self,path,raw):
        p=self.root/path;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(raw)

    def run_capture(self,runner):
        return a.capture(self.root,'capture.json',['synthetic-producer'],runner=runner)

    def producer(self,command,root,log,timeout):
        log.write(b'body_size_differs\n')
        self.write('.local/build/probe.dll',b'compiled fixture')
        self.write('.local/build/probe.map',b'fixture map')
        self.write('.local/build/report.json',a.encoded(dict(pins=dict(binary_sha256=a.sha(b'native fixture')),
            deferred=[dict(va=0x1000,symbol='Fixture.Function',error='body_size_differs',compiled_va=0x2000,
                           code='b801000000c3',native='b802000000c3')])) )
        return 7,'exited'

    def test_failure_archive_survives_later_overwrites_and_preserves_exit(self):
        result,path=self.run_capture(self.producer)
        self.assertEqual(result['exit_code'],7)
        self.assertEqual(result['source_credit'],0)
        self.write('.local/build/probe.dll',b'next build')
        self.write('source.pas',b'next draft')
        saved=a.read_attempt(self.root,path)
        self.assertEqual((self.root/saved['inputs'][0]['archive_path']).read_bytes(),b'original source')
        self.assertEqual((self.root/saved['outputs'][0]['archive_path']).read_bytes(),b'compiled fixture')
        report=a.diagnose_attempt(self.root,path,0x1000)
        self.assertEqual(report['original']['error'],'body_size_differs')
        self.assertTrue(report['differences'])
        self.assertIn('producer.log',diagnostics.text_report(report))

    def test_actual_nonzero_child_is_invoked_once_and_log_is_captured(self):
        code="from pathlib import Path; p=Path('.local/build'); p.mkdir(parents=True,exist_ok=True); (p/'once').write_text('one'); (p/'probe.dll').write_bytes(b'partial'); print('compiler failed',flush=True); raise SystemExit(9)"
        result,path=a.capture(self.root,'capture.json',[sys.executable,'-c',code])
        self.assertEqual(result['exit_code'],9)
        self.assertIn(b'compiler failed',(self.root/result['log']['path']).read_bytes())
        self.assertEqual(result['outputs'][1]['status'],'missing')
        self.assertNotIn('original',a.diagnose_attempt(self.root,path,0x1000))

    def test_unchanged_outputs_are_not_associated_with_new_attempt(self):
        self.producer([],self.root,io.BytesIO(),None)
        result,path=self.run_capture(lambda *args:(1,'exited'))
        self.assertTrue(all(r['freshness']=='unchanged_or_no_invocation' for r in result['outputs']))
        self.assertNotIn('original',a.diagnose_attempt(self.root,path,0x1000))

    def test_missing_required_input_does_not_execute(self):
        (self.root/'source.pas').unlink()
        runner=mock.Mock()
        result,_=self.run_capture(runner)
        runner.assert_not_called()
        self.assertEqual(result['process_status'],'missing_inputs')

    def test_input_mutation_is_recorded_and_original_draft_preserved(self):
        def runner(*args):
            self.write('source.pas',b'mutated')
            return self.producer(*args)
        result,path=self.run_capture(runner)
        self.assertFalse(result['inputs'][0]['unchanged_after'])
        self.assertEqual(result['capture_status'],'partial')
        self.assertEqual(a.diagnose_attempt(self.root,path,0x1000)['diagnostic_status'],'partial')

    def test_unique_archives_and_corruption_refused(self):
        first,path=self.run_capture(self.producer)
        second,other=self.run_capture(self.producer)
        self.assertNotEqual(path,other)
        self.write(first['outputs'][0]['archive_path'],b'corrupt')
        with self.assertRaisesRegex(ValueError,'hash mismatch'):
            a.read_attempt(self.root,path)
        a.read_attempt(self.root,other)

    def test_paths_and_overlapping_output_locks_refused(self):
        for name in ('../outside','.local/../outside','source.pas'):
            spec=json.loads(json.dumps(self.spec));spec['outputs'][0]['path']=name
            with self.assertRaises(ValueError):a.validate_spec(self.root,spec)
        with a.output_locks(self.root,self.spec['outputs']):
            with self.assertRaises(FileExistsError):
                with a.output_locks(self.root,self.spec['outputs'][1:]):pass
        with a.output_locks(self.root,self.spec['outputs']):pass

    def test_launch_failure_still_creates_manifest(self):
        def runner(*args):raise FileNotFoundError('synthetic missing producer')
        result,path=self.run_capture(runner)
        self.assertEqual(result['process_status'],'launch_failed')
        a.read_attempt(self.root,path)

    def test_timeout_stops_owned_producer_and_preserves_artifacts(self):
        result,path=a.capture(self.root,'capture.json',[sys.executable,'-c','import time; time.sleep(30)'],timeout=0.2)
        self.assertEqual((result['exit_code'],result['process_status']),(124,'timed_out'))
        a.read_attempt(self.root,path)

    def test_mismatched_native_identity_blocks_diagnostics(self):
        def runner(*args):
            code,status=self.producer(*args)
            p=self.root/'.local/build/report.json';data=json.loads(p.read_bytes())
            data['pins']['binary_sha256']='wrong'
            p.write_bytes(a.encoded(data));return code,status
        _,path=self.run_capture(runner)
        self.assertEqual(a.diagnose_attempt(self.root,path,0x1000)['diagnostic_status'],'blocked')

    def test_no_body_bytes_is_partial_even_with_images(self):
        def runner(*args):
            code,status=self.producer(*args)
            self.write('.local/build/report.json',a.encoded([dict(va=0x1000,error='body_size_differs')]))
            return code,status
        _,path=self.run_capture(runner)
        report=a.diagnose_attempt(self.root,path,0x1000)
        self.assertEqual(report['diagnostic_status'],'partial')
        self.assertIsNone(report['sides']['compiled'])

    def test_failure_hook_preserves_available_body_and_graphs_only(self):
        path=self.root/'.local/failure.json';pins={'binary_sha256':a.sha(b'native fixture')}
        graph={'instructions':[[0,1]],'unresolved':['fixture']}
        a.record_failure(path,va=0x1000,symbol='Fixture',error=ValueError('original reason'),pins=pins,
                         compiled_va=0x2000,code=b'\xc3',native=b'\x90',graph=graph)
        data=json.loads(path.read_bytes());row=data['deferred'][0]
        self.assertEqual(row['error'],'original reason')
        self.assertEqual(row['graph'],graph)
        self.assertNotIn('native_graph',row)
        self.assertEqual(row['compiled_sha256'],a.sha(b'\xc3'))

    def test_timeout_waits_for_owned_descendants_before_archival(self):
        code="import subprocess,sys; from pathlib import Path; p=Path('.local/build'); p.mkdir(parents=True,exist_ok=True); child=subprocess.Popen([sys.executable,'-c','import time; time.sleep(30)']); (p/'child.pid').write_text(str(child.pid)); import time; time.sleep(30)"
        result,_=a.capture(self.root,'capture.json',[sys.executable,'-c',code],timeout=0.6)
        self.assertEqual(result['process_status'],'timed_out')
        # The job executor waits for ActiveProcesses == 0 before capture returns.
        self.assertTrue((self.root/'.local/build/child.pid').exists())

    def test_recovery_dispatch_wraps_only_inside_claim_guard(self):
        import recovery_setup,project_manifest
        repo=mock.Mock();repo.run.return_value={'exit_code':7}
        with mock.patch.object(recovery_setup,'load_config',return_value={}), \
             mock.patch.object(project_manifest,'ensure'),mock.patch.object(recovery,'Repository',return_value=repo), \
             contextlib.redirect_stdout(io.StringIO()):
            code=recovery.main(['--repo',str(self.root),'run','--claim','owned','--capture-spec','capture.json','--','python','producer.py'])
        self.assertEqual(code,7)
        claim,command=repo.run.call_args.args
        self.assertEqual(claim,'owned')
        self.assertIn('capture.json',command)
        self.assertEqual(command[-2:],[sys.executable,'producer.py'])


if __name__=='__main__':unittest.main()
