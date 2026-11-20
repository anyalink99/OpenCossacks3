import hashlib
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'recovery-iteration-126'))
import runner
from runner import coverage_map as coverage, process
from timing import Timings


class CoverageMapTests(unittest.TestCase):
    def test_snapshot_replacement_retains_historical_checks(self):
        old = {coverage.SNAPSHOT: 'old', 'historic.py': 'pinned'}
        new = {**old, coverage.SNAPSHOT: 'new'}
        tooling = runner.growth.tooling
        compare = tooling.original_compare
        def check(current):
            coverage.compare_inputs(old, current, tooling, HERE, compare)
        check(new)
        check({**new, coverage.PREVIEW: 'picture'})
        check({**new, coverage.DAILY: 'data', coverage.CHART: 'chart'})
        with self.assertRaisesRegex(ValueError, 'Historical input changed'):
            check({**new, 'historic.py': 'other'})
        with self.assertRaisesRegex(ValueError, 'Historical input removed'):
            check({'historic.py': 'pinned'})
        with patch.object(tooling, 'historical_pin_paths', return_value={'oid': {coverage.SNAPSHOT}}):
            with self.assertRaisesRegex(ValueError, 'Historical proof pins'):
                check(new)
        with patch.object(tooling, 'historical_pin_paths', return_value={'oid': {coverage.PREVIEW}}):
            with self.assertRaisesRegex(ValueError, 'Historical proof pins'):
                check({**new, coverage.PREVIEW: 'picture'})

    def test_checkpoint_rejects_stale_snapshot_and_accepts_committed_replacement(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve()
            git = lambda *args: process.p.git(*args, root=root)
            git('init')
            git('config', 'user.name', 'fixture')
            git('config', 'user.email', 'fixture@example.invalid')
            tracked = root / coverage.SNAPSHOT
            tracked.parent.mkdir(parents=True)
            tracked.write_bytes(b'stale')
            ledger = root / 'recovery/accepted.json'
            ledger.parent.mkdir()
            ledger.write_bytes(b'{}')
            git('add', '.')
            git('commit', '-m', 'initial')
            out = root / '.local/coverage-map'
            def command(args, cwd, log, timings, phase):
                import json
                (out/'summary.json').write_text(json.dumps(dict(revision=git('rev-parse', '--short=12', 'HEAD').decode().strip(),
                    ledger_sha256=hashlib.sha256(ledger.read_bytes()).hexdigest(), file=10, source=2)))
                Path(args[-1]).write_bytes(b'fresh')
                (out/'preview.svg').write_bytes(b'fresh svg')
                (out/'history').mkdir(exist_ok=True)
                (out/'history/daily.csv').write_bytes(b'fresh csv')
                (out/'history/progress.svg').write_bytes(b'fresh chart')
            def run():
                return coverage.verify(root, git('rev-parse', 'HEAD').decode().strip(), 10, out,
                                       root/'.local/map.log', Timings(), process)
            with patch.object(process, 'command', side_effect=command):
                with self.assertRaisesRegex(ValueError, 'Coverage map differs'):
                    run()
                self.assertEqual(tracked.read_bytes(), b'stale')
                tracked.write_bytes((out/'update/index.html').read_bytes())
                picture = root / coverage.PREVIEW
                picture.write_bytes(b'outdated svg')
                git('add', coverage.PREVIEW)
                git('add', coverage.SNAPSHOT)
                git('commit', '-m', 'refresh snapshot')
                with self.assertRaisesRegex(ValueError, 'Coverage map differs'):
                    run()
                picture.write_bytes((out/'update/preview.svg').read_bytes())
                git('add', coverage.PREVIEW)
                git('commit', '-m', 'refresh preview')
                with self.assertRaisesRegex(ValueError, 'daily history is stale'):
                    run()
                for path in (coverage.DAILY, coverage.CHART):
                    target = root / path
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes((out/'update/history'/target.name).read_bytes())
                    git('add', path)
                git('commit', '-m', 'refresh daily history')
                receipt = run()
                self.assertEqual(receipt['sha256'], hashlib.sha256(b'fresh').hexdigest())
                self.assertEqual(receipt['preview_sha256'], hashlib.sha256(b'fresh svg').hexdigest())
                self.assertEqual(receipt['history']['csv_sha256'], hashlib.sha256(b'fresh csv').hexdigest())
                self.assertEqual(receipt['history']['chart_sha256'], hashlib.sha256(b'fresh chart').hexdigest())
                tracked.write_bytes(b'outdated html')
                git('add', coverage.SNAPSHOT)
                git('commit', '-m', 'change HTML only')
                with self.assertRaisesRegex(ValueError, 'Coverage map differs'):
                    run()
            with patch.object(process, 'command', side_effect=ValueError('generator failed')):
                with self.assertRaisesRegex(ValueError, 'generator failed'):
                    run()


if __name__ == '__main__':
    unittest.main()
