"""Offline evidence integrity check. Does not claim a fresh full-history rescan or recompile."""
import json
from pathlib import Path
import subprocess
from survey import ROOT, OUT, LOCAL, sha


def main():
    summary = json.loads((OUT / 'summary.json').read_bytes())
    for row in summary['inputs']:
        assert sha((ROOT / row['path']).read_bytes()) == row['sha256'], row['path']
    count = 0
    for name in ('sourceforge.json', 'github-snapshots.json'):
        report = json.loads((OUT / name).read_bytes())
        for row in report['candidates']:
            archive = Path(row['path']).name if name == 'sourceforge.json' else 'github-' + row['commit'] + '.zip'
            assert sha((LOCAL / 'archives' / archive).read_bytes()) == row['archive_sha256'], archive
            assert not row['class_matches'] and not row['unit_matches'] and not row['rare_markers']
            assert not row['exact_literals_15plus']
            count += 1
    git = ['git', '--git-dir', str(LOCAL / 'dwscript')]
    history = json.loads((OUT / 'all-history.json').read_bytes())
    objects = subprocess.check_output(git + ['rev-list', '--objects', '--all']).decode('utf-8', errors='replace')
    assert sha(objects.encode()) == history['object_listing_sha256']
    assert int(subprocess.check_output(git + ['rev-list', '--all', '--count'])) == history['commits']
    assert not history['matches']
    successful = 0
    for path in OUT.glob('compiled-*.json'):
        for row in json.loads(path.read_bytes())['candidates']:
            assert sha((LOCAL / 'archives' / row['archive']).read_bytes()) == row['archive_sha256']
            if row['compiler_exit_code']:
                continue
            successful += 1
            dpr = Path(row['command'][-1])
            assert dpr.read_text() == row['dpr']
            assert sha(dpr.with_suffix('.dll').read_bytes()) == row['probe_sha256']
            assert sha(dpr.with_suffix('.map').read_bytes()) == row['map_sha256']
            for hit in row['literal']:
                assert all(match['size'] <= 10 for match in hit['matches'])
    assert summary['new_accepted_bytes'] == 0
    print(f'PASS: {count} archive hashes; {history["commits"]} commits; {successful} fresh-built probes preserved; native/checker/report inputs unchanged.')
    print('Reuses recorded lexical scans and compile findings; no new compilation, full-history scan, runtime or source identity proof is asserted.')


if __name__ == '__main__':
    main()
