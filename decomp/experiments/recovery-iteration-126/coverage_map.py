"""Verify the README snapshot against a fresh build from the checkpoint tree."""
import json
from pathlib import Path
import sys


DIRECTORY = Path('decomp/experiments/semantic-coverage-map')
SNAPSHOT = (DIRECTORY / 'index.html').as_posix()
PREVIEW = (DIRECTORY / 'preview.svg').as_posix()
HISTORY = Path('docs/recovery-progress-history')
DAILY = (HISTORY / 'daily.csv').as_posix()
CHART = (HISTORY / 'progress.svg').as_posix()


def compare_inputs(previous, current, tooling, root, compare):
    # All reports must be reproduced byte for byte before issuing a checkpoint.
    changed = {path for path in (SNAPSHOT, PREVIEW, DAILY, CHART)
               if path in current and previous.get(path) != current[path]
               and (path in previous or path != SNAPSHOT)}
    if changed:
        inventories = {oid for path, oid in previous.items()
                       if path.endswith(('/inputs-sha256.json', '/validation-inputs.json'))}
        pins = tooling.historical_pin_paths(root, tuple(sorted(inventories)))
        tooling.require(not any(changed.intersection(paths) for paths in pins.values()),
                        'Historical proof pins the coverage map')
        previous = {**previous, **{path: current[path] for path in changed}}
    return compare(previous, current)


def verify(root, head, size, output, log, timings, process, *, accepted_base=None):
    output.mkdir(parents=True, exist_ok=True)
    candidate = output / 'index.html'
    history = ['--accepted-base', accepted_base] if accepted_base else []
    process.command([sys.executable, str(root / DIRECTORY / 'build.py'), str(output), *history,
                     '--snapshot', str(candidate)], root, log, timings, 'coverage_map_build')
    with timings.span('coverage_map_check'):
        report = json.loads((output / 'summary.json').read_bytes())
        git = process.p.git
        ledger_hash = process.sha(git('show', head + ':recovery/accepted.json', root=root))
        process.require(report['revision'] == git('rev-parse', '--short=12', head, root=root).decode().strip()
                        and report['file'] == size and report['ledger_sha256'] == ledger_hash,
                        'Coverage map revision, EXE size or ledger differs')
        artifacts = {SNAPSHOT: candidate, PREVIEW: output / 'preview.svg',
                     DAILY: output / 'history/daily.csv', CHART: output / 'history/progress.svg'}
        contents = {path: file.read_bytes() for path, file in artifacts.items()}
        # ls-tree also identifies a missing asset so the first run can provide replacements.
        tracked = set(git('ls-tree', '--name-only', head, '--', *artifacts,
                          root=root).decode().splitlines())
        if any(path not in tracked or content != git('show', head + ':' + path, root=root)
               for path, content in contents.items()):
            replacement = output / 'update'
            for path, artifact in artifacts.items():
                target = replacement / artifact.relative_to(output)
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(contents[path])
            raise ValueError(update_message(replacement))
        return dict(snapshot=SNAPSHOT, candidate=str(candidate), sha256=process.sha(contents[SNAPSHOT]),
                    preview=PREVIEW, preview_sha256=process.sha(contents[PREVIEW]),
                    history=dict(csv=DAILY, csv_sha256=process.sha(contents[DAILY]),
                                 chart=CHART, chart_sha256=process.sha(contents[CHART])),
                    ledger_sha256=ledger_hash, file_bytes=size, source_bytes=report['source'])


def update_message(path):
    return (f'Coverage map differs or daily history is stale. Copy index.html and preview.svg from {path} '
            f'to {DIRECTORY}, and daily.csv and progress.svg from {path / "history"} to {HISTORY}. '
            'Commit and rerun the checkpoint.')
