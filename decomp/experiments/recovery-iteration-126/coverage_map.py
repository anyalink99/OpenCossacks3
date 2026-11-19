"""Verify the README snapshot against a fresh build from the checkpoint tree."""
import json
from pathlib import Path
import sys


DIRECTORY = Path('decomp/experiments/semantic-coverage-map')
SNAPSHOT = (DIRECTORY / 'index.html').as_posix()


def compare_inputs(previous, current, tooling, root, compare):
    # Only the generated HTML may be replaced. Its exact bytes must be
    # reproduced before execute() can issue a successful checkpoint.
    if SNAPSHOT in previous and SNAPSHOT in current and previous[SNAPSHOT] != current[SNAPSHOT]:
        inventories = {oid for path, oid in previous.items()
                       if path.endswith(('/inputs-sha256.json', '/validation-inputs.json'))}
        pins = tooling.historical_pin_paths(root, tuple(sorted(inventories)))
        tooling.require(not any(SNAPSHOT in paths for paths in pins.values()),
                        'Historical proof pins the coverage map')
        previous = {**previous, SNAPSHOT: current[SNAPSHOT]}
    return compare(previous, current)


def verify(root, head, size, output, log, timings, process):
    output.mkdir(parents=True, exist_ok=True)
    candidate = output / 'index.html'
    process.command([sys.executable, str(root / DIRECTORY / 'build.py'), str(output),
                     '--snapshot', str(candidate)], root, log, timings, 'coverage_map_build')
    with timings.span('coverage_map_check'):
        report = json.loads((output / 'summary.json').read_bytes())
        git = process.p.git
        ledger_hash = process.sha(git('show', head + ':recovery/accepted.json', root=root))
        process.require(report['revision'] == git('rev-parse', '--short=12', head, root=root).decode().strip()
                        and report['file'] == size and report['ledger_sha256'] == ledger_hash,
                        'Coverage map revision, EXE size or ledger differs')
        raw = candidate.read_bytes()
        if raw != git('show', head + ':' + SNAPSHOT, root=root):
            replacement = output / 'update' / 'index.html'
            replacement.parent.mkdir(exist_ok=True)
            candidate.replace(replacement)
            raise ValueError(update_message(replacement))
        return dict(snapshot=SNAPSHOT, candidate=str(candidate), sha256=process.sha(raw),
                    ledger_sha256=ledger_hash, file_bytes=size, source_bytes=report['source'])


def update_message(path):
    return f'Coverage map differs. Copy {path} to {SNAPSHOT}, commit and rerun the checkpoint.'
