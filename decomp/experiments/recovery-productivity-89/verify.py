"""Regression tests for operational budgeting; no native source credit."""
import argparse
import contextlib
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
import session as s

T0 = '2026-01-01T00:00:00+00:00'
A, B = '00401000', '00402000'


def stamp(seconds):
    return (s.timestamp(T0)+s.dt.timedelta(seconds=seconds)).isoformat()


def row(event, seconds=0, **fields):
    return dict(event=event, utc=stamp(seconds), **fields)


def rows():
    return [row('start', schema=1, phase_journal='phases.jsonl'),
        row('candidate', vas=[A], abi='one', bytes={A:16}, family='mesh',
            focus=dict(stage='analyze', family='mesh', vas=[A]))]


def write(path, value):
    path.write_bytes((json.dumps(value, sort_keys=True)+'\n').encode())


class Checks(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.folder = Path(self.temp.name)
        self.abi = self.folder/'abi.json'
        self.contract = dict(schema=1, vas=[A, B], basis='caller', references='caller 00405000 + 12',
            parameters='EAX: Self; EDX: borrowed TStream', result='void',
            ownership='stream owned by caller', unknowns=[])
        write(self.abi, self.contract)

    def test_abi_facts_required_before_probe(self):
        original = s.abi_contract(self.abi, [A])
        self.abi.write_text(json.dumps(self.contract, indent=4), encoding='utf8')
        self.assertEqual(original, s.abi_contract(self.abi, [A]))
        for field, value in [('unknowns',['record result?']), ('parameters',''), ('references',''),
                             ('basis','guess'), ('vas',[B]), ('ownership',None), ('result','')]:
            write(self.abi, dict(self.contract, **{field:value}))
            with self.assertRaises(ValueError): s.abi_contract(self.abi, [A])

    def test_index_hash_and_accepted_overlap(self):
        (self.folder/'recovery').mkdir()
        (self.folder/'decomp/reference').mkdir(parents=True)
        index = self.folder/'decomp/reference/native_ranges.json'
        write(index, dict(ranges={str(int(A,16)):dict(chunks=[dict(start=10,end=26)])}))
        ledger = dict(index_sha256=s.digest(index),functions=[])
        path = self.folder/'recovery/accepted.json'; write(path,ledger)
        with patch.object(s,'ROOT',self.folder):
            self.assertEqual(s.check_candidates([A]), {A:16})
            ledger['functions'] = [dict(ranges=[[25,30]])]; write(path,ledger)
            with self.assertRaises(ValueError): s.check_candidates([A])
            ledger['functions'] = [dict(ranges=[[26,30]])]; write(path,ledger)
            self.assertEqual(s.check_candidates([A]), {A:16})
            index.write_bytes(index.read_bytes()+b' ')
            with self.assertRaises(ValueError): s.check_candidates([A])

    def test_attempt_budget_survives_reselection(self):
        data = rows()
        for attempt in range(3):
            data += [row('run-start', targets=[A], id=str(attempt)),
                     row('run-end', id=str(attempt), exit_code=1, timeout=False),
                     row('candidate', vas=[A], abi='one', bytes={A:16}, family='renamed')]
        self.assertEqual(s.state(data)['candidates'][A]['attempts'], 3)
        with self.assertRaises(ValueError): s.ready(data,[A],stamp(5))

    def test_wall_budget_counts_edit_and_analysis_but_not_pause(self):
        data = rows()+[row('focus',600,focus=dict(stage='edit',family='mesh',vas=[A]))]
        s.ready(data,[A],stamp(1199))
        with self.assertRaises(ValueError): s.ready(data,[A],stamp(1200))
        data += [row('focus',1000,focus=dict(stage='pause',family='mesh',vas=[A]))]
        self.assertEqual(s.spent(data,A,stamp(5000)),1000)

    def test_new_abi_starts_new_budget_epoch(self):
        data = rows()+[row('defer',1500,vas=[A],reason='caller unknown'),
            row('candidate',1600,vas=[A],abi='two',bytes={A:16},family='mesh',
                focus=dict(stage='analyze',family='mesh',vas=[A]))]
        self.assertEqual(s.spent(data,A,stamp(1605)),5)
        s.ready(data,[A],stamp(1605))

    def test_pending_interruption_is_not_completed(self):
        data = rows()+[row('run-start',id='owned',targets=[A])]
        self.assertFalse(s.state(data)['pending']['completed'])
        with self.assertRaises(ValueError): s.ready(data,[A],stamp(1))
        data.append(row('run-end',id='owned',exit_code=0,timeout=False))
        self.assertTrue(s.state(data)['pending']['completed'])
        data[-1]['id']='foreign'
        with self.assertRaises(ValueError): s.state(data)

    def test_complete_unique_report_and_explicit_refusal(self):
        path = self.folder/'result.json'
        write(path,dict(results=[dict(va=A,status='MATCH'),dict(va=B,status='REFUSED',reason='CFG differs')]))
        self.assertEqual(s.outcomes(path,[A,B]),{A:'reported-match',B:'mismatch'})
        bad = [[],[dict(va=A,status='MATCH')]*2,[dict(va=A,status='success')],
               [dict(va=A,status='REFUSED')]]
        for items in bad:
            write(path,dict(results=items))
            with self.assertRaises(ValueError): s.outcomes(path,[A])
        write(path,dict(functions=[dict(va=int(A,16),status='full_pascal_exact'),dict(va=B,status='OTHER')]))
        self.assertEqual(s.outcomes(path,[A]),{A:'reported-match'})

    def test_reported_match_closes_candidate_without_credit(self):
        data = rows()+[row('outcome',results={A:'reported-match'})]
        self.assertEqual(s.state(data)['active'],[])
        self.assertEqual(s.summary(data,stamp(2))['accepted_source_credit'],0)
        with self.assertRaises(ValueError): s.ready(data,[A],stamp(2))

    def test_time_partition_unknown_gaps_and_clock_regression(self):
        data = [row('start',schema=1),
            row('focus',10,focus=dict(stage='edit',family='mesh',vas=[])),
            row('focus',20,focus=dict(stage='analyze',family='mesh',vas=[])),
            row('focus',620,focus=dict(stage='command:proof',family='mesh',vas=[])),
            row('finish',2000)]
        result=s.summary(data)
        self.assertEqual(result['unobserved_seconds'],600)
        self.assertEqual(result['stage_seconds'],{'coordination':10,'edit':10,'command:proof':1380})
        self.assertEqual(result['wall_seconds'],sum(result['stage_seconds'].values())+600)
        with self.assertRaises(ValueError): s.intervals(rows(),stamp(-1))

    def test_journal_replay_refuses_foreign_truncated_or_reordered(self):
        path=self.folder/'journal.jsonl'
        good=rows()
        for i,r in enumerate(good):r['seq']=i
        path.write_text('\n'.join(map(json.dumps,good)),encoding='utf8')
        self.assertEqual(s.read_rows(path),good)
        for content in ['{}',json.dumps(good[0])+'\n{',json.dumps(good[0])+'\n'+json.dumps(dict(good[1],seq=4))]:
            path.write_text(content,encoding='utf8')
            with self.assertRaises((ValueError,KeyError)):s.read_rows(path)

    def test_delegates_guard_and_timeout_is_failure(self):
        data=rows(); path=self.folder/'work.jsonl'
        args=argparse.Namespace(phase='recover',hypothesis='typed record return',claim='owned',label='sample',command=['--','python','probe.py'])
        called=[]
        def execute(argv, timeout):called.append((argv,timeout));return 0,True
        with patch.object(s,'utc',return_value=stamp(1)):
            self.assertEqual(s.command(data,path,args,execute),124)
        argv,timeout=called[0]
        self.assertEqual(argv,[sys.executable,str(ROOT/'tools/recovery_task.py'),'--journal','phases.jsonl',
            'run','--claim','owned','--phase','recover','--label','sample','--','python','probe.py'])
        self.assertLessEqual(timeout,1200)
        self.assertIsNone(s.state(data)['pending'])
        self.assertEqual(s.state(data)['candidates'][A]['attempts'],1)

    def test_original_pilot_guard_still_rejects_scaling(self):
        state=dict(kind='recovery',last_progress=s.utc(),pilot=[])
        with self.assertRaises(ValueError):s.legacy.gate(state,'recover')
        state['pilot']=list(s.legacy.PILOT)
        s.legacy.gate(state,'recover')

    def cli(self, path, *args):
        with patch.object(sys,'argv',['recovery_session','--journal',str(path),*args]), \
             patch.object(s.legacy,'local_path',side_effect=lambda p:Path(p)), \
             contextlib.redirect_stdout(io.StringIO()):
            return s.main()

    def test_cli_deferral_requires_new_facts_not_relabeling(self):
        path=self.folder/'work.jsonl'; phase=self.folder/'phase'; phase.touch()
        self.cli(path,'start','--name','test','--phase-journal',str(phase))
        self.cli(path,'focus','--stage','select','--family','mesh')
        with patch.object(s,'check_candidates',return_value={A:16}):
            self.cli(path,'candidate','--va',A,'--abi',str(self.abi))
            with self.assertRaises(ValueError): self.cli(path,'focus','--stage','select','--family','other')
            self.cli(path,'defer','--reason','ABI unresolved')
            with self.assertRaises(ValueError): self.cli(path,'candidate','--va',A,'--abi',str(self.abi),'--new-facts','same')
            write(self.abi,dict(self.contract,result='three-float record via hidden result'))
            with self.assertRaises(ValueError): self.cli(path,'candidate','--va',A,'--abi',str(self.abi))
            self.cli(path,'candidate','--va',A,'--abi',str(self.abi),'--new-facts','caller now shows record result')
        self.cli(path,'defer','--reason','next connected family')
        self.cli(path,'finish')
        self.assertTrue(s.state(s.read_rows(path))['finished'])
        with self.assertRaises(ValueError):self.cli(path,'start','--name','overwrite','--phase-journal',str(phase))

    def test_cli_interrupted_probe_cannot_accept_report_or_finish(self):
        path=self.folder/'work.jsonl';phase=self.folder/'phase';phase.touch()
        self.cli(path,'start','--name','test','--phase-journal',str(phase))
        self.cli(path,'focus','--stage','select','--family','mesh')
        with patch.object(s,'check_candidates',return_value={A:16}):
            self.cli(path,'candidate','--va',A,'--abi',str(self.abi))
        data=s.read_rows(path)
        s.append(path,data,dict(event='run-start',id='interrupted',targets=[A]))
        report=self.folder/'report.json';write(report,dict(results=[dict(va=A,status='MATCH')]))
        with self.assertRaises(ValueError):self.cli(path,'outcome','--report',str(report))
        with self.assertRaises(ValueError):self.cli(path,'finish')
        with self.assertRaises(ValueError):self.cli(path,'focus','--stage','select','--family','mesh')
        s.append(path,data,dict(event='run-end',id='interrupted',exit_code=0,timeout=False))
        self.cli(path,'outcome','--report',str(report))
        self.cli(path,'finish')
        self.assertEqual(s.summary(s.read_rows(path))['accepted_source_credit'],0)

    def test_kernel_lock_refuses_concurrent_writer_and_recovers_after_death(self):
        path=self.folder/'session.jsonl'
        program="import sys,time;from pathlib import Path;sys.path.insert(0,sys.argv[1]);import session as s\nwith s.exclusive(Path(sys.argv[2])):\n print('locked',flush=True);time.sleep(20)"
        process=subprocess.Popen([sys.executable,'-c',program,str(Path(__file__).parent),str(path)],stdout=subprocess.PIPE,text=True)
        try:
            # communicate has a bounded timeout; never block indefinitely on readline.
            import threading
            heard=[]
            thread=threading.Thread(target=lambda:heard.append(process.stdout.readline()),daemon=True)
            thread.start();thread.join(5)
            self.assertEqual(heard,['locked\n'])
            with self.assertRaises(ValueError):
                with s.exclusive(path):pass
        finally:
            process.kill();process.wait(timeout=5);process.stdout.close()
        self.assertTrue(path.with_suffix('.jsonl.lock').exists())
        deadline=time.monotonic()+2
        while True:
            try:
                with s.exclusive(path):pass
                break
            except ValueError:
                if time.monotonic()>=deadline:raise
                time.sleep(0.02)


def run():
    result=unittest.TextTestRunner(verbosity=2).run(unittest.defaultTestLoader.loadTestsFromTestCase(Checks))
    if not result.wasSuccessful():raise ValueError('Productivity89 regressions failed')
    return dict(methods=result.testsRun,passed=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--draft',action='store_true');args=parser.parse_args()
    result=run()
    if not args.draft:
        folder=Path(__file__).parent
        expected=json.loads((folder/'proof.json').read_bytes())
        if result!=expected['regressions']:raise ValueError('Frozen regression result differs')
        for name,expected_hash in json.loads((folder/'inputs-sha256.json').read_bytes()).items():
            if s.digest(ROOT/name)!=expected_hash:raise ValueError('Input changed: '+name)
    print(json.dumps(dict(passed=True,regressions=result,functions=[],coverage_credit=0)))
