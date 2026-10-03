"""Durable step retries and immutable successful cache regressions."""
import contextlib
import io
import json
from pathlib import Path
import tempfile
import unittest

from pipeline import execute_step


class PipelineStepTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.project=Path(self.temp.name)
        (self.project/'build').mkdir()
        (self.project/'project.json').write_text('{}',encoding='utf-8')
        self.path=self.project/'build/pipeline-state.json'
        self.journal=self.project/'build/pipeline-events.jsonl'
        self.state={'schema':1,'job':'fixture','steps':{}}

    def step(self,operation):
        with contextlib.redirect_stdout(io.StringIO()):
            return execute_step(self.state,'compile',operation,self.path,self.journal)

    def test_successful_step_reuses_without_invoking_operation(self):
        result=self.step(lambda:{'accepted':5})
        self.assertEqual(result['status'],'complete')
        def must_not_run():
            raise AssertionError('Repeated successful work')
        self.assertEqual(self.step(must_not_run)['result']['accepted'],5)
        self.assertEqual(len(self.journal.read_text().splitlines()),1)

    def test_failure_is_persisted_then_retried_once_next_run(self):
        calls=[]
        def failure():
            calls.append(1)
            raise ValueError('fixture compiler failure')
        with self.assertRaisesRegex(RuntimeError,'fixture compiler failure'):
            self.step(failure)
        self.assertEqual(calls,[1])
        persisted=json.loads(self.path.read_text())
        self.assertEqual(persisted['steps']['compile']['status'],'failed')
        self.assertEqual(persisted['steps']['compile']['attempts'],1)
        row=self.step(lambda:{'accepted':7})
        self.assertEqual(row['status'],'complete')
        self.assertEqual(row['attempts'],2)
        self.assertEqual(len(self.journal.read_text().splitlines()),2)


if __name__=='__main__':
    unittest.main()
