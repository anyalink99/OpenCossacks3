"""Investigation observations tested on synthetic case plans, not productivity claims."""
import contextlib
import copy
import io
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest import mock

import recovery_investigation as m
import recovery


class InvestigationTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory();self.addCleanup(self.temp.cleanup)
        self.root=Path(self.temp.name).resolve()
        self.write('evidence.json',{'fact':'synthetic'})
        self.write('plan.json',dict(schema=1,workload='fixture',cases=[dict(id='one',inputs=['evidence.json'],
            questions=[dict(id='action',prompt='What next?'),dict(id='missing',prompt='What is unknown?')])]))
        self.write('decision.json',dict(answers={'action':'defer','missing':'compiler context'},evidence=['evidence.json']))
        self.write('assessment.json',dict(ratings={'action':'correct','missing':'unresolved'},evidence=['evidence.json']))

    def write(self,path,value):
        p=self.root/path;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(m.encoded(value))

    def call(self,name,*args):
        with contextlib.redirect_stdout(io.StringIO()) as out:
            code=m.main(['--journal','.local/'+name+'.jsonl',*args],root=self.root)
        return code,out.getvalue()

    def start(self,name,variant='old',position='1'):
        return self.call(name,'start','--plan','plan.json','--case','one','--reviewer','reviewer-A',
            '--variant',variant,'--sequence','old-new','--position',position,'--familiarity','unseen' if position=='1' else 'seen')

    def finish(self,name):
        self.call(name,'finish','--decision','decision.json')
        self.call(name,'review','--assessment','assessment.json')
        return json.loads(self.call(name,'report')[1])

    def test_lifecycle_records_real_command_failure_bytes_and_review(self):
        self.start('a')
        code,out=self.call('a','tool','--','python','-c',"print('evidence');raise SystemExit(3)")
        self.assertEqual(code,3);self.assertIn('evidence',out)
        report=self.finish('a')
        self.assertEqual(report['observed_commands'],1)
        self.assertEqual(report['failed_commands'],1)
        self.assertGreater(report['output_bytes'],0)
        self.assertEqual(report['assessment_counts'],dict(correct=1,unresolved=1))
        self.assertGreaterEqual(report['wall_seconds'],report['command_seconds'])

    def test_finished_report_is_stable_and_snapshots_detect_tampering(self):
        self.start('a');report=self.finish('a')
        self.write('decision.json',{'changed':True});self.write('evidence.json',{'later':True})
        self.assertEqual(json.loads(self.call('a','report')[1]),report)
        self.write('.local/a.decision.json',{'changed':True})
        with self.assertRaisesRegex(ValueError,'snapshot changed'):self.call('a','report')

    def test_changed_case_inputs_refuse_finish(self):
        self.start('a');self.write('evidence.json',{'different':True})
        with self.assertRaisesRegex(ValueError,'inputs changed'):self.finish('a')

    def test_pair_requires_review_same_inputs_and_no_duplicates(self):
        self.start('a');old=self.finish('a')
        self.start('b','new','2');new=self.finish('b')
        result=m.compare([old,new])
        self.assertFalse(result['counterbalanced_orders_present'])
        self.assertEqual(len(result['pairs']),1)
        for items in ([old], [old,new,old], [old,dict(new,assessment=None)],
                      [old,dict(new,inputs={'evidence.json':'different'})],
                      [old,dict(new,clock_consistent=False)],
                      [old,dict(new,position=1)], [old,dict(new,started=old['started'])]):
            with self.assertRaises(ValueError):m.compare(items)

    def test_missing_answers_and_incomplete_ratings_refused(self):
        self.start('a');self.write('decision.json',dict(answers={'action':'defer'},evidence=['evidence.json']))
        with self.assertRaisesRegex(ValueError,'every planned question'):self.finish('a')

    def test_pending_command_cannot_disappear_at_finish(self):
        self.start('a');p=self.root/'.local/a.jsonl';rows=m.read(p)
        m.append(p,rows,dict(event='tool-start',id='interrupted',command_sha256='hash'))
        with self.assertRaisesRegex(ValueError,'Unfinished'):self.finish('a')

    def test_order_and_journal_escape_rejected(self):
        with self.assertRaisesRegex(ValueError,'planned order'):self.start('a','new','1')
        with self.assertRaises(ValueError):m.main(['--journal','outside.jsonl','report'],root=self.root)

    def test_cli_measure_and_investigate_dispatch_without_coordination(self):
        import recovery_setup
        with mock.patch.object(recovery_setup,'load_config',return_value={}),mock.patch.object(recovery,'Repository',side_effect=AssertionError('unexpected coordination')),contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(recovery.main(['--repo',str(self.root),'investigate','--journal','.local/a.jsonl','start',
                '--plan','plan.json','--case','one','--reviewer','reviewer-A','--variant','old','--sequence','old-new',
                '--position','1','--familiarity','unseen']),0)
            with self.assertRaises(SystemExit) as exited:recovery.main(['measure','--help'])
            self.assertEqual(exited.exception.code,0)


if __name__=='__main__':unittest.main()
