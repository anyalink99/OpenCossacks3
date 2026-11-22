"""Real Git races against a local bare remote; never touches live origin/main."""
import hashlib,json,shutil,subprocess,sys,tempfile,unittest
from pathlib import Path
from recovery_coordination import Repository,Refusal,encoded

CLI=Path(__file__).with_name('recovery.py')
def git(root,*args):
    result=subprocess.run(['git',*args],cwd=root,capture_output=True,text=True)
    if result.returncode:raise AssertionError(result.stderr)
    return result.stdout.strip()

class TwoCloneFixture(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        template = tempfile.TemporaryDirectory()
        cls.addClassCleanup(template.cleanup)
        cls.template = root = Path(template.name)
        remote, seed = root/'remote.git', root/'seed'
        git(root, 'init', '--bare', str(remote))
        git(remote, 'config', 'receive.denyNonFastForwards', 'true')
        git(root, 'clone', str(remote), str(seed))
        git(seed, 'config', 'user.name', 'Fixture')
        git(seed, 'config', 'user.email', 'fixture@example.invalid')
        git(seed, 'checkout', '-b', 'main')
        (seed/'.gitignore').write_text('.local/\n')
        (seed/'.gitattributes').write_bytes(b'* text eol=lf\n')
        index={'ranges':{str(va):{'chunks':[{'start':va,'end':va+32}]}for va in [0x401000,0x401010,0x402000,0x403000]}}
        path=seed/'decomp/reference/native_ranges.json';path.parent.mkdir(parents=True);path.write_bytes(encoded(index))
        ledger={'schema':1,'binary_sha256':'1'*64,'index_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'functions':[]}
        (seed/'recovery').mkdir();(seed/'recovery/accepted.json').write_bytes(encoded(ledger))
        git(seed,'add','.');git(seed,'commit','-m','fixture baseline');git(seed,'push','origin','main')
        git(remote,'symbolic-ref','HEAD','refs/heads/main')
        for name in ('a','b'):
            directory = root/name
            git(root,'clone',str(remote),str(directory))
            git(directory,'config','user.name',name)
            git(directory,'config','user.email',name+'@example.invalid')
        # All subsequently copied clones must fetch/push in their own fixture.
        for name in ('seed','a','b'):
            git(root/name,'remote','set-url','origin','../remote.git')

    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)/'fixture'
        shutil.copytree(self.template, self.root)
        self.remote, self.seed = self.root/'remote.git', self.root/'seed'
        self.ledger = json.loads((self.seed/'recovery/accepted.json').read_bytes())
        self.a,self.b=[self.root/name for name in ['a','b']]
        self.ra,self.rb=Repository(self.a),Repository(self.b)
    def tearDown(self):
        # Validation worktrees reside inside their clone; remove registration first.
        for repo in [self.ra,self.rb]:
            for row in repo.git('worktree','list','--porcelain').stdout.splitlines():
                if row.startswith('worktree ')and Path(row[9:]).resolve()!=repo.root:
                    Path(row[9:]).resolve().relative_to(self.root.resolve())
                    repo.git('worktree','remove','--force',row[9:])


class Coordination(TwoCloneFixture):
    def claim(self,repo,va='00401000',resource=None):
        return repo.claim(repo.root.name,'fixture task',[]if resource else repo.targets([va]),[resource]if resource else[])
    def processes(self,arguments):
        processes=[subprocess.Popen([sys.executable,str(CLI),'--repo',str(repo),*args],stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)for repo,args in arguments]
        return [(p.returncode,*outputs)for p in processes for outputs in [p.communicate(timeout=30)]]
    def test_two_processes_exactly_one_competing_claim_wins(self):
        results=self.processes([(self.a,['claim','--actor','a','--task','same-a','--va','00401000']),(self.b,['claim','--actor','b','--task','same-b','--va','00401000'])])
        self.assertEqual(sorted(r[0]for r in results),[0,2],results)
        self.assertIn('claim_conflict',''.join(r[2]for r in results))
        claims=self.ra.sync()['claims'];self.assertEqual(len(claims),1);self.assertEqual(claims[0]['status'],'active')
    def test_two_processes_disjoint_claims_both_survive_retry(self):
        results=self.processes([(self.a,['claim','--actor','a','--task','different-a','--va','00401000']),(self.b,['claim','--actor','b','--task','different-b','--va','00402000'])])
        self.assertEqual([r[0]for r in results],[0,0],results)
        self.assertEqual(len(self.ra.sync()['claims']),2)

    def test_two_clones_race_to_start_actual_batch_and_keep_winner_until_main(self):
        function = dict(va=0x410F60,size=70)
        claims = [self.claim(repo,resource='worker-'+repo.root.name) for repo in (self.ra,self.rb)]
        commands = []
        for repo, claim in zip((self.ra,self.rb),claims):
            folder=repo.root/'producer'
            folder.mkdir()
            (folder/'cases.json').write_bytes(encoded({'carriers':{'rtl':{'candidates':[function]}}}))
            (folder/'verify.py').write_text("from pathlib import Path\nPath('producer-started').touch()\n")
            commands.append((repo.root,['run','--claim',claim['id'],'--',sys.executable,'producer/verify.py']))
        results=self.processes(commands)
        self.assertEqual(sorted(r[0] for r in results),[0,2],results)
        self.assertIn('claim_conflict',''.join(r[2] for r in results))
        winner,loser=(self.ra,self.rb) if results[0][0]==0 else (self.rb,self.ra)
        owner,other=claims if winner==self.ra else claims[::-1]
        self.assertTrue((winner.root/'producer-started').exists())
        self.assertFalse((loser.root/'producer-started').exists())
        self.assertEqual(loser.current(other['id'])[0]['targets'],[])
        with self.assertRaises(Refusal) as early:
            winner.change(owner['id'],'released','local result ready')
        self.assertEqual(early.exception.code,'awaiting_publication')
        with self.assertRaises(Refusal) as early:
            winner.change(owner['id'],'completed','only saved locally')
        self.assertEqual(early.exception.code,'proof_missing')
        target=dict(va=0x410F60,ranges=[[0x410F60,0x410FA6]])
        self.ledger['functions']=[target]
        (self.seed/'recovery/accepted.json').write_bytes(encoded(self.ledger))
        git(self.seed,'add','.');git(self.seed,'commit','-m','publish recovered body');git(self.seed,'push','origin','main')
        self.assertEqual(winner.change(owner['id'],'completed','in main')['status'],'completed')
        with self.assertRaises(Refusal) as after:
            loser.claim('b','again',[target])
        self.assertEqual(after.exception.code,'accepted_skip')

    def test_partial_overlap_in_second_chunk_refuses_entire_batch(self):
        owner=self.claim(self.ra,resource='first')
        other=self.claim(self.rb,'00402000')
        manifest=self.a/'batch.json'
        manifest.write_bytes(encoded({'targets':[dict(va=0x401000,ranges=[[0x401000,0x401004],[0x40201f,0x402040]])]}))
        with self.assertRaises(Refusal) as failure:
            self.ra.run(owner['id'],[sys.executable,'-c',"open('started','w')"],manifest=manifest)
        self.assertEqual(failure.exception.code,'claim_conflict')
        self.assertFalse((self.a/'started').exists())
        self.assertEqual(self.ra.current(owner['id'])[0]['targets'],[])
        with self.assertRaises(Refusal) as failure:
            self.rb.run(other['id'],[sys.executable,'-c',"open('started','w')"])
        self.assertEqual(failure.exception.code,'batch_required')
        self.assertFalse((self.b/'started').exists())

    def test_scanner_reserves_before_dispatch_and_retains_only_ready_bytes(self):
        from recovery_scan import reserve_candidates
        a=self.claim(self.ra,resource='discovery-a')['id']
        b=self.claim(self.rb,resource='discovery-b')['id']
        candidates=self.ra.targets(['00401000','00402000'])
        jobs=[('Unit.fn',0x1000,0x1020,t['va'],True) for t in candidates]
        dispatch,run=reserve_candidates(self.ra,a,jobs,{})
        self.assertEqual(dispatch,jobs)
        dispatch,lost=reserve_candidates(self.rb,b,jobs,{})
        self.assertEqual(dispatch,[])
        self.assertEqual(lost['allowed'],[])
        self.assertEqual([r['reason'] for r in lost['skipped']],['claim_conflict']*2)
        with self.assertRaises(Refusal) as busy:
            self.ra.change(a,'released','worker still running')
        self.assertEqual(busy.exception.code,'batch_running')
        with self.assertRaises(Refusal):
            self.ra.finish_scan(a,run['ticket'],[dict(va=0x402000,ranges=[[0x402000,0x402021]])])
        self.ra.finish_scan(a,run['ticket'],[dict(va=0x402000,ranges=[[0x402000,0x402004]])])
        second=self.rb.admit([b],candidates,scan=True)
        self.assertEqual(second['allowed'],[0x401000])
        self.assertEqual(second['skipped'],[dict(va=0x402000,reason='claim_conflict')])
        self.assertEqual(self.ra.current(a)[0]['targets'],[dict(va=0x402000,ranges=[[0x402000,0x402004]])])

    def test_accept_batches_checks_real_cases_before_staging_and_run_cannot_narrow_them(self):
        from types import SimpleNamespace
        from unittest.mock import patch
        import recovery_accept_batches as batches
        self.claim(self.ra,'00401000')
        other=self.claim(self.rb,resource='staging')
        batch=Path('decomp/experiments/fixture')
        folder=self.b/batch
        folder.mkdir(parents=True)
        (folder/'verify.py').write_text("raise RuntimeError('should not execute')")
        (folder/'cases.json').write_bytes(encoded([dict(va=0x401010,size=8)]))
        narrow=self.b/'narrow.json'
        narrow.write_bytes(encoded([dict(va=0x402000,size=1)]))
        with self.assertRaises(Refusal) as mismatch:
            self.rb.run(other['id'],[sys.executable,str(batch/'verify.py')],manifest=narrow)
        self.assertEqual(mismatch.exception.code,'claim_conflict')
        workspace=self.root/'stage'
        args=SimpleNamespace(batch=[batch],base='HEAD',workspace=workspace,input=[],claim=[other['id']],queue=None)
        with patch.object(batches,'ROOT',self.b),self.assertRaises(Refusal) as failure:
            batches.run(args,self.rb)
        self.assertEqual(failure.exception.code,'claim_conflict')
        self.assertFalse(workspace.exists())

    def test_prebinding_reserves_fresh_trials_and_permits_exact_published_replays(self):
        from recovery_batch_targets import admit_unpublished
        self.ledger['functions']=[dict(va=0x401000,ranges=[[0x401000,0x401020]])]
        (self.seed/'recovery/accepted.json').write_bytes(encoded(self.ledger))
        git(self.seed,'add','.');git(self.seed,'commit','-m','published trial');git(self.seed,'push','origin','main')
        replay=dict(va=0x401000,size=32)
        fresh=dict(va=0x402000,size=32)
        admit_unpublished(self.ra,None,[replay])
        with self.assertRaises(Refusal) as missing:
            admit_unpublished(self.ra,None,[replay,fresh])
        self.assertEqual(missing.exception.code,'claim_required')
        self.ra.sync();git(self.a,'merge','--ff-only','origin/main')
        owner=self.claim(self.ra,resource='prebind')
        admit_unpublished(self.ra,owner['id'],[replay,fresh])
        self.assertEqual(self.ra.current(owner['id'])[0]['targets'],self.ra.targets(['00402000']))
    def test_alias_interval_conflicts_and_release_allows_new_owner(self):
        row=self.claim(self.ra)
        with self.assertRaisesRegex(Refusal,'owned by'):self.claim(self.rb,'00401010')
        with self.assertRaisesRegex(Refusal,'capability'):self.rb.change(row['id'],'released','not owner')
        self.ra.change(row['id'],'released','done with investigation')
        self.assertEqual(self.claim(self.rb,'00401010')['status'],'active')
    def test_new_upstream_proof_skips_claim_and_existing_work(self):
        row=self.claim(self.ra);self.ledger['functions']=[{'va':0x401000,'ranges':[[0x401000,0x401020]]}]
        (self.seed/'recovery/accepted.json').write_bytes(encoded(self.ledger));git(self.seed,'add','.');git(self.seed,'commit','-m','another contributor proved it');git(self.seed,'push','origin','main')
        with self.assertRaises(Refusal)as failure:self.claim(self.rb)
        self.assertEqual(failure.exception.code,'accepted_skip')
        with self.assertRaises(Refusal)as failure:self.ra.run(row['id'],[sys.executable,'-c',"open('should-not-run','w').write('bad')"])
        self.assertEqual(failure.exception.code,'accepted_skip');self.assertFalse((self.a/'should-not-run').exists())
    def test_sync_preserves_dirty_tree(self):
        (self.a/'user-work.txt').write_text('uncommitted user data');head=self.ra.rev()
        self.assertTrue(self.ra.sync()['dirty_worktree_preserved']);self.assertEqual(self.ra.rev(),head)
        self.assertEqual((self.a/'user-work.txt').read_text(),'uncommitted user data')
    def test_stale_run_refuses_unrelated_upstream_change_preserves_dirty_work(self):
        row=self.claim(self.ra,resource='maintenance-a')
        (self.seed/'checker.txt').write_text('new checker');git(self.seed,'add','.');git(self.seed,'commit','-m','update checker');git(self.seed,'push','origin','main')
        (self.a/'user-work.txt').write_text('keep me');head=self.ra.rev()
        with self.assertRaises(Refusal)as failure:self.ra.run(row['id'],[sys.executable,'-c',"open('should-not-run','w').write('bad')"])
        self.assertEqual(failure.exception.code,'stale_base');self.assertEqual(self.ra.rev(),head)
        self.assertFalse((self.a/'should-not-run').exists());self.assertEqual((self.a/'user-work.txt').read_text(),'keep me')
    def test_declared_dependencies_allow_unrelated_main_but_block_changed_input(self):
        (self.seed/'source.pas').write_text('original source');git(self.seed,'add','.');git(self.seed,'commit','-m','add dependency');git(self.seed,'push','origin','main')
        self.ra.sync();git(self.a,'merge','--ff-only','origin/main')
        row=self.ra.claim('a','dependency task',[],['maintenance-a'],upstream_inputs=['source.pas'])
        (self.seed/'README.md').write_text('unrelated documentation');git(self.seed,'add','.');git(self.seed,'commit','-m','docs');git(self.seed,'push','origin','main')
        self.assertEqual(self.ra.run(row['id'],[sys.executable,'-c','print("allowed")'],maintenance=True)['exit_code'],0)
        (self.seed/'source.pas').write_text('changed source');git(self.seed,'add','.');git(self.seed,'commit','-m','change dependency');git(self.seed,'push','origin','main')
        with self.assertRaises(Refusal)as failure:self.ra.run(row['id'],[sys.executable,'-c','print("blocked")'])
        self.assertEqual(failure.exception.code,'stale_base');self.assertIn('source.pas',str(failure.exception))
    def test_old_claim_does_not_expire_and_pushes_never_force(self):
        pushes=[];original=self.ra.git
        def record(*args,**kwargs):
            if args and args[0]=='push':pushes.append(args)
            return original(*args,**kwargs)
        from unittest.mock import patch
        with patch.object(self.ra,'git',side_effect=record):
            row=self.claim(self.ra)
            def age(state,base,accepted):
                state['claims'][0]['renewed_at']='2000-01-01T00:00:00+00:00';return state['claims'][0]
            self.ra.mutate(age,'fixture old claim')
            with self.assertRaises(Refusal)as failure:self.claim(self.rb)
            self.assertEqual(failure.exception.code,'claim_conflict')
            self.ra.change(row['id'])
        self.assertTrue(pushes)
        self.assertFalse(any('--force'in arg or arg.startswith('+')for args in pushes for arg in args))
    def proposal(self,repo,name):
        git(repo.root,'checkout','-b','work-'+name);(repo.root/(name+'.txt')).write_text(name)
        git(repo.root,'add','.');git(repo.root,'commit','-m','proposal '+name)
    def test_stale_publish_preserves_work_then_rebase_validation_succeeds(self):
        row=self.claim(self.ra,resource='main-publication-window');self.proposal(self.ra,'a')
        self.ra.validate(row['id'],[[sys.executable,'-c','print("fixture validation")']]);head=self.ra.rev()
        self.proposal(self.rb,'b');git(self.b,'push','origin','HEAD:main');remote=self.rb.rev()
        with self.assertRaises(Refusal)as failure:self.ra.publish(row['id'])
        self.assertEqual(failure.exception.code,'stale_validation');self.assertEqual(self.ra.rev(),head)
        self.assertEqual(git(self.remote,'rev-parse','main'),remote)
        git(self.a,'rebase','origin/main');self.ra.validate(row['id'],[[sys.executable,'-c','print("fixture validation")']])
        self.assertEqual(self.ra.publish(row['id'])['status'],'completed')
        self.assertEqual(git(self.remote,'rev-parse','main'),self.ra.rev());self.assertTrue((self.a/'a.txt').exists());self.assertTrue((self.a/'b.txt').exists())
    def test_failed_validation_and_released_claim_never_execute(self):
        row=self.claim(self.ra,resource='main-publication-window');self.proposal(self.ra,'a')
        with self.assertRaises(Refusal)as failure:self.ra.validate(row['id'],[[sys.executable,'-c','raise SystemExit(7)']])
        self.assertEqual(failure.exception.code,'validation_failed')
        with self.assertRaises(Refusal)as failure:self.ra.publish(row['id'])
        self.assertEqual(failure.exception.code,'validation_missing')
        self.ra.change(row['id'],'released','abandoned')
        with self.assertRaises(Refusal):self.ra.run(row['id'],[sys.executable,'-c','raise SystemExit(99)'])
    def test_only_one_integrator_can_validate_or_publish(self):
        a=self.claim(self.ra,'00401000');b=self.claim(self.rb,'00402000')
        with self.assertRaises(Refusal)as failure:
            self.ra.claim('a','invalid combined owner',self.ra.targets(['00403000']),['main-publication-window'])
        self.assertEqual(failure.exception.code,'invalid_publication_window')
        with self.assertRaises(Refusal)as failure:self.ra.validate(a['id'],[[sys.executable,'-c','print("must not run")']])
        self.assertEqual(failure.exception.code,'publication_window_required')
        integrator=self.claim(self.ra,resource='main-publication-window')
        with self.assertRaises(Refusal)as failure:self.claim(self.rb,resource='main-publication-window')
        self.assertEqual(failure.exception.code,'claim_conflict')
        self.proposal(self.ra,'a')
        self.ra.validate(integrator['id'],[[sys.executable,'-c','print("one checkpoint")']])
        self.assertEqual(self.ra.publish(integrator['id'])['status'],'completed')
        with self.assertRaises(Refusal)as failure:self.rb.publish(b['id'])
        self.assertEqual(failure.exception.code,'publication_window_required')
    def test_fast119_receipt_rebind_only_for_documentation(self):
        row=self.claim(self.ra,resource='main-publication-window');self.proposal(self.ra,'a')
        receipt=self.ra.validate(row['id'],[[sys.executable,'-c','print("fixture")']])
        receipt['commands'].append({'command':[sys.executable,'decomp/experiments/validation-fast-119/runner.py','execute'],
                                    'exit_code':0})
        (self.ra.local/(row['id']+'.validation.json')).write_bytes(encoded(receipt))
        evidence=Path(receipt['worktree'])/'.local/fast119/execution-fixture.json'
        evidence.parent.mkdir(parents=True)
        evidence.write_bytes(encoded({'route':'fast119','passed':True,'complete':True,
                                      'head':receipt['head'],'remote_base':receipt['remote_base'],
                                      'full_EXE_sha256':self.ledger['binary_sha256'],
                                      'audit':{'protected_digest':'fixture','new':[]},'new_executions':[],
                                      'current_baseline':{'route':'canonical-cache95','whole_file_byte_exact':True,
                                                          'sha256':self.ledger['binary_sha256']}}))
        (self.seed/'README.md').write_text('docs only');git(self.seed,'add','.');git(self.seed,'commit','-m','docs');git(self.seed,'push','origin','main')
        self.ra.sync();git(self.a,'merge','--no-edit','origin/main')
        rebound=self.ra.rebind(row['id'])
        self.assertEqual(rebound['head'],self.ra.rev());self.assertEqual(rebound['remote_base'],self.ra.rev('origin/main'))
        self.assertIn('rebound_from',rebound)
        (self.seed/'CONTRIBUTING.md').write_text('second docs update');git(self.seed,'add','.');git(self.seed,'commit','-m','more docs');git(self.seed,'push','origin','main')
        self.ra.sync();git(self.a,'merge','--no-edit','origin/main')
        self.assertEqual(len(self.ra.rebind(row['id'])['rebinds']),2)
        (self.seed/'source.pas').write_text('code');git(self.seed,'add','.');git(self.seed,'commit','-m','code');git(self.seed,'push','origin','main')
        self.ra.sync();git(self.a,'merge','--no-edit','origin/main')
        with self.assertRaises(Refusal)as failure:self.ra.rebind(row['id'])
        self.assertEqual(failure.exception.code,'executable_inputs_changed')

if __name__=='__main__':unittest.main()
