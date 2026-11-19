"""Verify the README snapshot against a fresh build from the checkpoint tree."""
import json
from pathlib import Path
import sys


DIRECTORY = Path('decomp/experiments/semantic-coverage-map')
SNAPSHOT = (DIRECTORY / 'index.html').as_posix()
PREVIEW = (DIRECTORY / 'preview.svg').as_posix()


def compare_inputs(previous, current, tooling, root, compare):
    # Both products must be reproduced byte for byte before issuing a checkpoint.
    changed = {path for path in (SNAPSHOT, PREVIEW)
               if path in current and previous.get(path) != current[path]
               and (path in previous or path == PREVIEW)}
    if changed:
        inventories = {oid for path, oid in previous.items()
                       if path.endswith(('/inputs-sha256.json', '/validation-inputs.json'))}
        pins = tooling.historical_pin_paths(root, tuple(sorted(inventories)))
        tooling.require(not any(changed.intersection(paths) for paths in pins.values()),
                        'Historical proof pins the coverage map')
        previous = {**previous, **{path: current[path] for path in changed}}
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
        picture = (output / 'preview.svg').read_bytes()
        # ls-tree also identifies a missing asset so the first run can provide replacements.
        tracked = set(git('ls-tree', '--name-only', head, '--', SNAPSHOT, PREVIEW,
                          root=root).decode().splitlines())
        if any(path not in tracked or content != git('show', head + ':' + path, root=root)
               for path, content in ((SNAPSHOT, raw), (PREVIEW, picture))):
            replacement = output / 'update' / 'index.html'
            replacement.parent.mkdir(exist_ok=True)
            candidate.replace(replacement)
            (output / 'preview.svg').replace(replacement.with_name('preview.svg'))
            raise ValueError(update_message(replacement))
        return dict(snapshot=SNAPSHOT, candidate=str(candidate), sha256=process.sha(raw),
                    preview=PREVIEW, preview_sha256=process.sha(picture),
                    ledger_sha256=ledger_hash, file_bytes=size, source_bytes=report['source'])


def update_message(path):
    return f'Coverage map differs. Copy index.html and preview.svg from {path.parent} to {DIRECTORY}, commit and rerun the checkpoint.'
