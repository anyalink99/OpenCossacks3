"""Exercise dispatch, failure propagation and exact-once receipt ordering without Delphi."""
from collections import Counter
from contextlib import nullcontext
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import Mock

from proof_queue import plan, run_proofs, SCOPE_FILE
from runner import process
from timing import Timings


class QueueTests(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.scripts = [f'v{i:02}.py' for i in range(12)]
        self.ledger = dict(experiment_verifiers={})
        self.tracked = {'decomp/recovered/shared/Extra.pas'}
        layers = []
        for i, script in enumerate(self.scripts):
            module = 'm' + str(i)
            path = module + '.json'
            report = dict(module=module)
            if i == 10:
                report['abi'] = dict(boundaries=[dict(kind='exact_retained_overload',
                                                     symbol='Unit.Overload', native_va=102)])
            self.write(path, report)
            self.tracked.add(path)
            self.ledger['experiment_verifiers'][path] = script
            layers.append(dict(module=module, functions=[dict(va=100+i)], source_directory=module,
                               entry_point='Build.dpr', sources=[], unit_directories=['shared'] if i in (6, 8) else []))
        self.write('decomp/recovered/project.json', dict(pascal={}, pascal_layers=layers))
        self.pool = process.Workers.__new__(process.Workers)
        self.pool.root, self.pool.ledger, self.pool.tracked = self.root, self.ledger, self.tracked
        self.pool.mode = 'pool'
        self.pool.store = SimpleNamespace(lock=lambda *args: nullcontext())
        self.pool.head = 'head'
        self.pool.before = 'snapshot'
        self.pool.snapshot = Mock(return_value='snapshot')

    def write(self, path, value):
        dest = self.root / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(json.dumps(value))

    def test_real_worker_dispatch_once_for_one_to_four_lanes(self):
        for workers in (1, 2, 3, 4):
            calls = []
            self.pool.one = lambda lane, script, nonce: (
                calls.append((lane, script)) or dict(script=script, checked_by=lane))
            rows = run_proofs(self.pool, self.scripts, workers, 'nonce', self.root, Timings())
            order = json.loads((self.root/'proof-queue.json').read_bytes())['order']
            self.assertIn('v10.py', order[:workers])
            self.assertEqual(Counter(s for _, s in calls), Counter(self.scripts))
            self.assertEqual([r['script'] for r in rows], self.scripts)
            for lane in range(workers):
                self.assertEqual([s for w, s in calls if w == lane], order[lane::workers])
                self.assertCountEqual(order[lane::workers], self.scripts[lane::workers])
        self.assertEqual(order[2::4], ['v10.py', 'v06.py', 'v02.py'])

    def test_refusal_still_fails_and_is_never_retried(self):
        calls = []
        def refuse(lane, script, nonce):
            calls.append(script)
            raise ValueError('strict refusal')
        self.pool.one = refuse
        with self.assertRaisesRegex(ValueError, 'strict refusal'):
            run_proofs(self.pool, self.scripts, 1, 'nonce', self.root, Timings())
        self.assertEqual(calls, ['v10.py'])

    def test_scoped_carrier_exemption_and_old_report_format(self):
        self.write('m10.json', {'abi': None})
        dest = self.root / SCOPE_FILE
        dest.parent.mkdir(parents=True)
        dest.write_text("SCOPED_CARRIERS = {('m6', 'Build.dpr')}")
        self.tracked.add(SCOPE_FILE)
        queue = plan(self.root, self.scripts, 4, self.ledger, self.tracked)
        self.assertEqual(set(queue['reasons']), {'v08.py'})
        self.assertEqual(queue['order'][0], 'v08.py')

    def test_incomplete_or_misordered_receipt_is_rejected(self):
        self.pool.run = Mock(return_value=[dict(script=s) for s in self.scripts])
        with self.assertRaisesRegex(ValueError, 'results differ'):
            run_proofs(self.pool, self.scripts, 4, 'nonce', self.root, Timings())


if __name__ == '__main__':
    unittest.main()
