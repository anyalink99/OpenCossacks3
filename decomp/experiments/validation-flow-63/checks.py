"""Executable regressions for orchestration, never substitutes source proofs."""
import copy,importlib.util,io,json,subprocess,sys,tarfile,tempfile,types,unittest
from pathlib import Path
from unittest.mock import patch
import flow
import epoch62
backend=flow.backend
spec=importlib.util.spec_from_file_location('recovery_task63',flow.ROOT/'tools/recovery_task.py')
task=importlib.util.module_from_spec(spec);spec.loader.exec_module(task)

class Checks(unittest.TestCase):
    def test_scheduler_conflicts(self):
        resource=lambda s:{'a':{'x'},'b':{'x'},'c':{'y'},'u':None}[s]
        self.assertEqual(flow.choose(['b','c'],['a'],2,resource),'c')
        self.assertIsNone(flow.choose(['b'],['a'],2,resource))
        self.assertIsNone(flow.choose(['u'],['a'],2,resource))
        self.assertIsNone(flow.choose(['a'],['u'],2,resource))
        self.assertEqual(flow.choose(['u'],[],2,resource),'u')
        self.assertIsNone(flow.choose(['a'],['b','c'],2,resource))

    def test_inventory_fails_closed(self):
        self.assertIsNone(flow.resources('unknown.py'))
        script=next(iter(json.loads((flow.EXP/'adapters.json').read_bytes())))
        self.assertTrue(flow.resources(script))
        self.assertIsNotNone(flow.audit_adapter(script))

    def test_adapter_pin_and_frozen_corruption(self):
        script=next(iter(json.loads((flow.EXP/'adapters.json').read_bytes())))
        original=(flow.ROOT/script).read_bytes()
        proof=Path(script).parent/'edit-demo.json'
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/script).parent.mkdir(parents=True)
            (root/script).write_bytes(original);(root/proof).write_bytes((flow.ROOT/proof).read_bytes())
            with patch.object(flow,'git',return_value=original):
                self.assertIsNotNone(flow.audit_adapter(script,root))
                (root/script).write_bytes(original+b'\n')
                with self.assertRaises(ValueError):flow.audit_adapter(script,root)
                (root/script).write_bytes(original)
                (root/proof).write_bytes(b'{}')
                with self.assertRaises(ValueError):flow.audit_adapter(script,root)

    def test_scoped_workspaces_shared_authenticated_artifacts(self):
        with tempfile.TemporaryDirectory()as name:
            parent=flow.Store(name);a=flow.WorkspaceStore(parent,'a'*16);b=flow.WorkspaceStore(parent,'b'*16)
            self.assertNotEqual(a.root,b.root)
            with a.lock('workspace','same'),b.lock('workspace','same'):
                self.assertTrue((a.root/'entries/workspace/same.lock').exists())
                self.assertTrue((b.root/'entries/workspace/same.lock').exists())
            calls=[]
            def producer():calls.append(1);return {'passed':True},{'data.bin':b'checked'}
            first=a.get('fixture',{'input':1},producer)
            second=b.get('fixture',{'input':1},producer)
            self.assertEqual(len(calls),1);self.assertFalse(first[2]);self.assertTrue(second[2])
            self.assertEqual(first[:2],second[:2])
            with self.assertRaises(ValueError):flow.WorkspaceStore(parent,'../escape')
            short=flow.WorkspaceStore(parent,'a'*16,base=Path(name)/'short')
            self.assertEqual(short.root.name,'aaaa')
            self.assertFalse(str(short.root).startswith('\\\\?\\'))
            workspace=short.root/'workspaces/environment62-edit';workspace.mkdir(parents=True)
            self.assertFalse(str(flow.legacy.Workspace(workspace).root).startswith('\\\\?\\'))
            with self.assertRaises(ValueError):flow.WorkspaceStore(parent,'a'*15+'b',base=Path(name)/'short')

    def test_cold_or_corrupt_history_never_starts_producer(self):
        with tempfile.TemporaryDirectory()as name:
            store=flow.Store(name);readonly=flow.WarmHistory(store);calls=[]
            def producer():calls.append(1);return {'passed':True},{'receipt.bin':b'original'}
            with self.assertRaises(RuntimeError):readonly.get('history',{'key':1},producer)
            self.assertFalse(calls)
            store.get('history',{'key':1},producer)
            self.assertTrue(readonly.get('history',{'key':1},producer)[2]);self.assertEqual(len(calls),1)
            key=store.key('history',{'key':1});(store.root/'entries/history'/key/'receipt.bin').write_bytes(b'corrupt')
            with self.assertRaises(RuntimeError):readonly.get('history',{'key':1},producer)
            self.assertEqual(len(calls),1)

    def test_disk_refusal_before_work(self):
        with self.assertRaises(OSError):flow.preflight('.',2,free=1,inventory=100)
        with self.assertRaises(ValueError):flow.preflight('.',3,free=100*flow.GIB,inventory=100)
        small=flow.preflight('.',2,free=100*flow.GIB,inventory=100)
        large=flow.preflight('.',2,free=100*flow.GIB,inventory=10*flow.GIB)
        self.assertGreater(large['required_free_bytes'],small['required_free_bytes'])

    def test_cleanup_bounds_and_reparse(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'owner.json').write_bytes(flow.ENC({'purpose':'validation-flow63'}))
            good=root/'s-owned';good.mkdir();(good/'generated').write_bytes(b'x')
            flow.safe_remove(good,root);self.assertFalse(good.exists())
            wrong=root/'unowned';wrong.mkdir()
            with self.assertRaises(ValueError):flow.safe_remove(wrong,root)
            with self.assertRaises(ValueError):flow.safe_remove(root,root)
            good.mkdir();child=good/'junction';child.write_bytes(b'x')
            actual=Path.lstat
            def stat(path):
                value=actual(path)
                if path==child:return types.SimpleNamespace(st_file_attributes=0x400,st_mode=value.st_mode)
                return value
            with patch.object(Path,'lstat',stat):
                with self.assertRaises(ValueError):flow.safe_remove(good,root)

    def test_archive_corruption_and_escape(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'owner.json').write_bytes(flow.ENC({'purpose':'validation-flow63'}))
            archive=flow.Archive.__new__(flow.Archive);archive.root=root;archive.path=root/'current.tar'
            for member_name,kind in [('../escape',tarfile.REGTYPE),('/absolute',tarfile.REGTYPE),('link',tarfile.SYMTYPE),('hard',tarfile.LNKTYPE)]:
                with tarfile.open(archive.path,'w')as out:
                    member=tarfile.TarInfo(member_name);member.type=kind;member.linkname='../outside';out.addfile(member)
                archive.sha256=flow.digest(archive.path);archive.size=archive.path.stat().st_size
                with patch.object(flow.shutil,'disk_usage',return_value=types.SimpleNamespace(free=100*flow.GIB)):
                    with self.assertRaises(ValueError):archive.snapshot()
                self.assertEqual(list(root.glob('s-*')),[])
            archive.sha256='0'*64
            with self.assertRaises(ValueError):archive.snapshot()

    def test_one_archive_independent_snapshots(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);repo=root/'repo';repo.mkdir();(repo/'.local').mkdir();(repo/'.local/recovery-config.json').write_text('{}')
            (repo/'input.txt').write_text('original')
            subprocess.run(['git','init','--quiet',str(repo)],check=True)
            subprocess.run(['git','add','input.txt'],cwd=repo,check=True)
            subprocess.run(['git','-c','user.name=Fixture','-c','user.email=fixture@local.invalid','-c','commit.gpgsign=false','commit','--quiet','-m','fixture'],cwd=repo,check=True)
            head=subprocess.check_output(['git','rev-parse','HEAD'],cwd=repo,text=True).strip()
            with patch.object(flow,'ROOT',repo),patch.object(flow.shutil,'disk_usage',return_value=types.SimpleNamespace(free=100*flow.GIB)):
                archive=flow.Archive(root/'run',head);before=flow.digest(archive.path)
                a=archive.snapshot();b=archive.snapshot()
                (a/'input.txt').write_text('changed');(a/'output.dcu').write_bytes(b'generated')
                self.assertEqual((b/'input.txt').read_text(),'original');self.assertFalse((b/'output.dcu').exists())
                self.assertEqual(before,flow.digest(archive.path))
                flow.safe_remove(a,archive.root);flow.safe_remove(b,archive.root)

    def test_failed_verifier_always_cleans(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'owner.json').write_bytes(flow.ENC({'purpose':'validation-flow63'}));out=root/'s-owned';out.mkdir();logs=root/'logs';logs.mkdir()
            archive=types.SimpleNamespace(root=root,snapshot=lambda:out)
            with patch.object(flow.subprocess,'run',return_value=types.SimpleNamespace(returncode=1)):
                with self.assertRaises(RuntimeError):flow.verifier('unknown.py',archive,root,logs)
            self.assertFalse(out.exists());self.assertEqual(len(list(logs.glob('*.log'))),1)

    def test_complete_obligations_and_failed_results(self):
        plan=dict(required=['old','new'],historical=['old'],additional_fresh=['new'])
        rows=[{'kind':'history'},{'kind':'fresh','script':'new','exit_code':0,'isolated_snapshot':True,'output_sha256':'a'*64}]
        flow.check_results(plan,rows)
        for invalid in [rows[:1],rows+rows[1:],rows+[{'kind':'fresh','script':'invented'}]]:
            with self.assertRaises(ValueError):flow.check_results(plan,invalid)
        for key,value in [('exit_code',1),('isolated_snapshot',False),('output_sha256','')]:
            invalid=copy.deepcopy(rows);invalid[1][key]=value
            with self.assertRaises(ValueError):flow.check_results(plan,invalid)

    def test_discovery_budget_and_pilot_gate(self):
        state=dict(kind='recovery',dead_ends=0,pilot=[])
        with self.assertRaises(ValueError):task.gate(state,'recover')
        runner=lambda args,seconds:(0,False)
        for phase in task.PILOT:task.run_phase(state,phase,['fixture'],'claim',runner=runner)
        task.gate(state,'recover')
        with self.assertRaises(ValueError):task.run_phase(state,'discovery',['fixture'],'claim',seconds=1201,runner=runner)
        failed=lambda args,seconds:(124,True)
        for i in range(2):
            result=task.run_phase(state,'discovery',['fixture'],'claim',runner=failed)
            self.assertEqual(result['exit_code'],124)
        with self.assertRaises(ValueError):task.gate(state,'discovery')
        with self.assertRaises(ValueError):task.local_path(flow.ROOT/'tracked-journal.json')

    def test_timeout_owned_process(self):
        begin=__import__('time').perf_counter()
        code,timeout=task.execute([sys.executable,'-c','import time;time.sleep(30)'],seconds=.2)
        self.assertEqual(code,124);self.assertTrue(timeout)
        self.assertLess(__import__('time').perf_counter()-begin,10)

    def test_hourly_gate_and_exception_journal(self):
        state=dict(kind='recovery',pilot=sorted(task.PILOT),last_progress='2020-01-01T00:00:00+00:00')
        with self.assertRaises(ValueError):task.gate(state,'recover')
        state['last_decision']=task.NOW();task.gate(state,'recover')
        def failed(*args):raise OSError('fixture')
        row=task.run_phase(state,'proof',['fixture'],'claim',runner=failed)
        self.assertEqual(row['exit_code'],130);self.assertEqual(row['error_type'],'OSError')

    def test_private_state_cannot_claim_foreign_journal(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);journal=root/'journal.jsonl';state_path=root/'journal.state.json'
            state=dict(schema=1,name='fixture',kind='maintenance',started=task.NOW())
            journal.write_text('{"environment":"foreign profile"}\n')
            task.save_state(state_path,state)
            with self.assertRaises(ValueError):task.read_state(state_path,journal)
            journal.write_text(json.dumps(dict(event='start',name='fixture',kind='maintenance',utc=state['started']))+'\n')
            self.assertEqual(task.read_state(state_path,journal),state)
            state['name']='different';task.save_state(state_path,state)
            with self.assertRaises(ValueError):task.read_state(state_path,journal)

    def test_start_event_uses_supplied_timestamp(self):
        with tempfile.TemporaryDirectory()as name:
            journal=Path(name)/'journal';stamp=task.NOW()
            task.emit(journal,dict(event='start',utc=stamp))
            self.assertEqual(json.loads(journal.read_bytes())['utc'],stamp)

    def test_phase_report_exposes_unattributed_time(self):
        with tempfile.TemporaryDirectory()as name:
            journal=Path(name)/'journal'
            state=dict(started='2020-01-01T00:00:00+00:00',finished='2020-01-01T00:00:10+00:00')
            task.emit(journal,dict(event='start',utc=state['started']))
            task.emit(journal,dict(event='phase',phase='proof',seconds=3,exit_code=1))
            task.emit(journal,dict(event='phase',phase='validate',seconds=2,exit_code=0))
            result=task.report(state,journal)
            self.assertEqual(result['unattributed_seconds'],5);self.assertEqual(result['failed_commands'],1)
            self.assertEqual(result['phase_seconds'],{'proof':3,'validate':2})

    def test_implementation_audit_before_expensive_work(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);exp=root/'exp';exp.mkdir();source=root/'code.py';source.write_text('safe')
            (exp/'inputs-sha256.json').write_bytes(flow.ENC({'code.py':flow.digest(source)}))
            with patch.object(flow,'ROOT',root),patch.object(flow,'EXP',exp):
                flow.audit_implementation();source.write_text('changed')
                with self.assertRaises(ValueError):flow.audit_implementation()

    def test_adapter_same_run_and_frozen_comparison(self):
        def original(cache=None):
            backend.configure(cache)
            if '/s63/'not in backend.store().root.as_posix():raise AssertionError('Not scoped')
            return {'checked':True}
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);(root/'edit-demo.json').write_text('{"checked":true}')
            module=types.SimpleNamespace(run=original,backend=backend,__file__=str(root/'edit_demo.py'))
            code=original.__code__
            with patch.object(flow,'audit_adapter',return_value={}),patch.object(flow.legacy,'load',return_value=module),patch.object(backend,'audit',return_value={}):
                result=flow.adapter('fixture.py',root/'cache')
                self.assertTrue(result['original_run_code_unchanged']);self.assertIs(original.__code__,code)
                (root/'edit-demo.json').write_text('{"checked":false}')
                with self.assertRaises(ValueError):flow.adapter('fixture.py',root/'cache')

    def test_optimized_execution_refused(self):
        for script in ['tools/recovery_flow.py','tools/recovery_task.py','tools/recovery_epoch.py']:
            result=subprocess.run([sys.executable,'-O',str(flow.ROOT/script)],capture_output=True,text=True)
            self.assertNotEqual(result.returncode,0);self.assertIn('Flow63 requires assertions',result.stderr)

    def test_epoch_metadata_prefix_and_new_obligation_refusals(self):
        project=dict(pascal_layers=[{'module':'old'}],native='fixed')
        ledger=dict(functions=[{'va':1,'ranges':[[1,2]]}],binary_sha256='a',index_sha256='b',denominator=10,experiments=['proof'],experiment_verifiers={'proof':'old.py'})
        current=copy.deepcopy(ledger);current['functions'].append({'va':2,'ranges':[[2,3]]});current['experiments'].append('new');current['experiment_verifiers']['new']='new.py'
        appended=copy.deepcopy(project);appended['pascal_layers'].append({'module':'new'})
        self.assertEqual(epoch62.metadata(project,appended,ledger,current),['old.py'])
        for mutate in [lambda q:q['functions'][0].update(ranges=[[1,3]]),lambda q:q.update(denominator=11),lambda q:q.update(binary_sha256='x'),lambda q:q.update(index_sha256='x'),lambda q:q['experiment_verifiers'].update(proof='changed.py'),lambda q:q['experiment_verifiers'].update(new='old.py'),lambda q:q['experiments'].remove('proof'),lambda q:q['functions'].append(q['functions'][0])]:
            bad=copy.deepcopy(current);mutate(bad)
            with self.assertRaises(ValueError):epoch62.metadata(project,appended,ledger,bad)
        bad=copy.deepcopy(appended);bad['pascal_layers'][0]['module']='changed'
        with self.assertRaises(ValueError):epoch62.metadata(project,bad,ledger,current)

    def test_epoch_old_source_blob_and_shadow_files(self):
        with tempfile.TemporaryDirectory()as name:
            root=Path(name);source=root/'old/unit.pas';source.parent.mkdir();source.write_bytes(b'fixed')
            identity=__import__('hashlib').sha1(b'blob 5\0fixed').hexdigest()
            epoch62.blob(source,identity);source.write_bytes(b'wrong')
            with self.assertRaises(ValueError):epoch62.blob(source,identity)
            source.write_bytes(b'fixed');entries={'old/unit.pas':identity}
            epoch62.additions(root,entries,lambda p:False,{'old'})
            shadow=root/'old/new/helper.pas';shadow.parent.mkdir();shadow.write_bytes(b'shadow')
            with self.assertRaises(ValueError):epoch62.additions(root,entries,lambda p:False,{'old'})
            shadow.unlink();other=root/'new-module';other.mkdir();(other/'source.pas').write_bytes(b'new')
            epoch62.additions(root,entries,lambda p:False,{'old'})
            (root/'old/unit.dcu').write_bytes(b'paired');epoch62.additions(root,entries,lambda p:False,{'old'})
            (root/'old/foreign.dcu').write_bytes(b'unpaired')
            with self.assertRaises(ValueError):epoch62.additions(root,entries,lambda p:False,{'old'})

    def test_epoch_certificate_inventory_and_baseline(self):
        native=json.loads((flow.ROOT/'decomp/recovered/project.json').read_bytes())['original_sha256']
        rows=[dict(kind='fresh',script='new.py',exit_code=0,isolated_snapshot=True,output_sha256='a'*64)]
        row=dict(passed=True,epoch=epoch62.BASE,historical_scripts=['new.py','old.py'],ledger_checked=True,fresh_projection=rows,history53_reused=True,full_EXE_sha256=native)
        with patch.object(flow.legacy,'epoch_ledger',return_value={'experiment_verifiers':{'p':'old.py'}}):
            epoch62.certificate(row,['new.py','old.py'])
            for key,value in [('passed',False),('ledger_checked',False),('epoch','wrong'),('fresh_projection',[]),('fresh_projection',rows+rows),('history53_reused',False),('full_EXE_sha256','0'*64)]:
                bad=copy.deepcopy(row);bad[key]=value
                with self.assertRaises(ValueError):epoch62.certificate(bad,['new.py','old.py'])

def run():
    suite=unittest.defaultTestLoader.loadTestsFromTestCase(Checks)
    stream=io.StringIO();result=unittest.TextTestRunner(stream=stream).run(suite)
    if not result.wasSuccessful():raise AssertionError(stream.getvalue())
    return dict(passed=True,tests=result.testsRun,coverage_credit=0)

if __name__=='__main__':print(json.dumps(run()))
