"""Time ordinary guarded runs, including live remote checks and a fresh proof."""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time

from benchmark import BASE, ROOT, VERIFY


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--claim', required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    if args.output.exists():
        parser.error('Choose a new output path')
    trials = []
    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='guard-timing-') as temp:
        old = Path(temp)
        for name in ('project_manifest.py', 'recovery_coordination.py'):
            (old / name).write_bytes(subprocess.check_output(['git', 'show', BASE+':tools/'+name], cwd=ROOT))
        for mode in ('old', 'new', 'new', 'old', 'old', 'new'):
            modules = old if mode == 'old' else ROOT / 'tools'
            driver = ('import sys; sys.path[:0] = sys.argv[1:3]; import recovery; '
                      'raise SystemExit(recovery.main(sys.argv[3:]))')
            command = [sys.executable, '-c', driver, str(modules), str(ROOT / 'tools'),
                       'run', '--claim', args.claim, '--', 'python', str(VERIFY)]
            start = time.perf_counter()
            run = subprocess.run(command, cwd=ROOT, check=True, capture_output=True)
            seconds = time.perf_counter() - start
            decoder = json.JSONDecoder()
            proof, end = decoder.raw_decode(run.stdout.decode().strip())
            guard = json.loads(run.stdout.decode().strip()[end:])
            if (proof.get('passed'), proof.get('bodies'), proof.get('bytes'), guard) != (
                    True, 15, 718, {'claim': args.claim, 'exit_code': 0}):
                raise ValueError('Expected a successful guarded fresh proof')
            result = dict(mode=mode, seconds=seconds, proof=proof)
            trials.append(result)
            print(json.dumps(result), flush=True)
    with args.output.open('x', encoding='utf-8') as stream:
        json.dump(dict(baseline=BASE, trials=trials), stream, indent=2)
        stream.write('\n')


if __name__ == '__main__':
    main()
