"""One fresh producer invocation, followed by its unchanged complete verifier."""
import argparse
import hashlib
import importlib
import importlib.util
import json
from pathlib import Path
import runpy
import subprocess
import sys
import time


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def snapshot(root, allowed):
    records = subprocess.check_output(['git', 'ls-files', '-z', '--cached', '--others', '--exclude-standard'], cwd=root)
    names = sorted(set(records.decode().split('\0')) - {''})
    result = {name: digest(root / name) for name in names if name not in allowed}
    for name in ['decomp/game/cossacks.exe', 'decomp/recovered/project.json']:
        if name not in allowed and (root / name).is_file():
            result[name] = digest(root / name)
    return result


def summary(report):
    return dict(matched=len(report.get('functions', [])),
                matched_full_bytes=sum(row.get('size', 0) for row in report.get('functions', [])),
                deferred=[{key: row[key] for key in ['symbol', 'va', 'error', 'compiled_size', 'native_size'] if key in row}
                          for row in report.get('deferred', [])], source_credit=0)


def main():
    if sys.flags.optimize:
        raise RuntimeError('Enabled assertions required')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--verify', required=True)
    parser.add_argument('--record', required=True, type=Path)
    parser.add_argument('--detail-profile', action='store_true')
    parser.add_argument('--freeze', action='store_true')
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    root = Path.cwd().resolve()
    verifier = (root / args.verify).resolve()
    verifier.relative_to(root)
    allowed = set()
    if args.freeze:
        if (verifier.parent / 'proof.json').exists():
            raise ValueError('Frozen reports are immutable; use a new experiment')
        allowed.update((verifier.parent / name).relative_to(root).as_posix()
                       for name in ['proof.json', 'inputs-sha256.json'])
    if args.install:
        allowed.add('decomp/recovered/project.json')
    before = snapshot(root, allowed)
    sys.path.insert(0, str(verifier.parent))
    profile_path = Path(__file__).with_name('profile_hooks.py')
    spec = importlib.util.spec_from_file_location('_process123_observer', profile_path)
    observer = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(observer)  # Not injected into a historical verifier's module inventory.
    record = dict(schema=123, source_credit=0, passed=False, producer_calls=0,
                  input_digest=hashlib.sha256(json.dumps(before, sort_keys=True).encode()).hexdigest(), phases={})
    started = time.perf_counter()
    try:
        with observer.observe(args.detail_profile) as observations:
            if (verifier.parent / 'build.py').is_file():
                build = importlib.import_module('build')
                if Path(build.__file__).resolve() != verifier.parent / 'build.py':
                    raise ValueError('Unexpected producer module')
                producer = build.run
                phase = time.perf_counter()
                artifact = producer()
                record['producer_calls'] += 1
                record['phases']['producer_wall_seconds'] = time.perf_counter()-phase
                record['probe'] = summary(artifact[0])
                if record['probe']['deferred']:
                    raise ValueError('Producer deferred candidates: ' + json.dumps(record['probe']['deferred']))
                if snapshot(root, allowed) != before:
                    raise ValueError('Inputs changed after fresh producer')
                consumed = []

                def once():
                    if consumed:
                        raise ValueError('Verifier requested producer more than once')
                    consumed.append(True)
                    return artifact
                build.run = once
            else:
                producer = build = None
                record['direct_legacy_verifier'] = True
            try:
                sys.argv = [str(verifier), *(['--freeze'] if args.freeze else []),
                            *(['--install'] if args.install else [])]
                phase = time.perf_counter()
                runpy.run_path(str(verifier), run_name='__main__')
                record['phases']['verifier_wall_seconds'] = time.perf_counter()-phase
                if build is not None and len(consumed) != 1:
                    raise ValueError('Verifier did not consume the fresh producer result')
            finally:
                if build is not None:
                    build.run = producer
            if snapshot(root, allowed) != before:
                raise ValueError('Verifier changed an input')
            record['passed'] = True
        record['observations'] = observations
    except BaseException as error:
        record['error'] = dict(type=type(error).__name__, message=str(error))
        raise
    finally:
        record['wall_seconds'] = time.perf_counter()-started
        args.record.parent.mkdir(parents=True, exist_ok=True)
        args.record.write_text(json.dumps(record, indent=2)+'\n', encoding='utf-8')
    print(json.dumps(dict(passed=True, producer_calls=record['producer_calls'], source_credit=0,
                          record=str(args.record))))


if __name__ == '__main__':
    main()
