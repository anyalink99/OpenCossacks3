"""Rebuild the two README figures from the guarded physical inventory and Git history (route 19: run only on request,
`runner.py --with-map`; the checkpoint itself does not run it)."""
import csv
import hashlib
import importlib.util
import io
import json
from collections import defaultdict
from pathlib import Path
import subprocess
import sys
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = 'd69003f0705b5dd3725adcaf8f9b15fc98769d45'
HISTORY = ROOT / 'docs/recovery-progress-history'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


route = load('route16_map', HERE.parent / 'run-20261202-publication-16/map.py')
LEDGER_INVENTORY = route.INVENTORY


def chunk_digest(chunks):
    return hashlib.sha256(json.dumps(chunks, sort_keys=True, separators=(',', ':')).encode()).digest()


def chunks_at(revision):
    return json.loads(route.git('show', revision + ':decomp/recovered/project-manifest/base.json'))['chunks']


def ownership(physical, families, epsilon):
    """Partition data by its installing layer. History.snapshot adds the EPSILON cell itself."""
    owners = json.loads((physical / 'owners.json').read_bytes())
    spans = defaultdict(list)
    start = epsilon['file_offset']
    end = start + epsilon['size']
    with (physical / 'physical-ranges.csv').open() as stream:
        for row in csv.DictReader(stream):
            if row['source_availability'] != 'source_owned_data':
                continue
            lo, hi = (int(row[key], 16) for key in ('file_start', 'file_end'))
            evidence = owners[int(row['owner_id'])].get('evidence', '').split('/')
            family = evidence[2] if len(evidence) > 2 and evidence[2] in families else ''
            for left, right in ((lo, min(hi, start)), (max(lo, end), hi)):
                if left < right:
                    spans[family].append((left, right))
    route.require(set(spans) == families | {''}, 'Incomplete ownership partition')
    return spans


def history(physical, output):
    collect = load('daily_collect', HISTORY / 'collect.py')
    split = load('daily_index', HERE.parent / 'index-split-views-20261201/index_split.py')
    head = route.git('rev-parse', 'HEAD').decode().strip()
    published = route.git('show', BASE + ':docs/recovery-progress-history/daily.csv').decode()
    rows = [r for r in csv.DictReader(io.StringIO(published)) if r['date'] <= '2026-12-02']
    previous = rows[-1]
    def day_commits_py310(rev):
        from datetime import datetime
        out = {}
        log = collect.git('log', '--first-parent', '--reverse', '--format=%H %cI', rev, '--', *collect.COVERAGE_INPUTS)
        for line in log.decode().splitlines():
            commit, ts = line.split()
            if ts.endswith('Z'):
                ts = ts[:-1] + '+00:00'
            out[collect.kyiv_day(datetime.fromisoformat(ts))] = commit
        return out
    days = {str(day): ref for day, ref in day_commits_py310(head).items() if str(day) > previous['date']}
    targets = {ref: chunk_digest(chunks_at(ref)) for ref in [previous['snapshot_commit'], *days.values()]}
    families = []
    for path in [HERE.parent / 'run-20261205-publication-17/batch.json',
                 HERE.parent / 'run-20261206-publication-18/batch.json',
                 HERE.parent / 'run-20261209-publication-19/batch.json', HERE / 'batch.json']:
        families.extend(json.loads(path.read_bytes())['data_overlays'])
    matched = {}
    manifest = {'chunks': chunks_at(head)}
    for count in range(len(families), -1, -1):
        digest = chunk_digest(manifest['chunks'])
        matched.update((ref, families[:count]) for ref, target in targets.items() if digest == target)
        if count:
            adapter = load('daily_layer', HERE.parent / families[count - 1] / 'physical.py')
            manifest = adapter.prior_manifest(lambda path: (ROOT / path).read_bytes(), manifest)
    route.require(matched.keys() == targets.keys(), 'Unmatched historical chunk manifest')
    epsilon = json.loads((ROOT / collect.SOURCE_DATA).read_bytes())
    spans = ownership(physical, set(families), epsilon)
    route.require(sum(b - a for a, b in spans['']) + epsilon['size'] == int(previous['source_data_bytes']),
                  'Historical data base differs')
    original_json = collect.git_json

    def historical_json(ref, path, optional=False):
        if path != collect.LEDGER:
            return original_json(ref, path, optional)
        raw = route.git('show', ref + ':' + path)
        view, facts = split.ledger_view(lambda name: route.git('show', ref + ':' + name), raw)
        return view if facts['rows'] else json.loads(raw)

    class DailyHistory(collect.History):
        def storage_intervals(self, ref, project):
            route.require(chunk_digest(project['chunks']) == targets[ref], 'Wrong snapshot manifest')
            return [span for family in ['', *matched[ref]] for span in spans[family]]

    with patch.object(collect, 'git_json', historical_json):
        snapshots = DailyHistory(head)
        for day, ref in sorted(days.items()):
            snap = snapshots.snapshot(ref)
            delta = snap['source_bytes'] - int(rows[-1]['source_bytes'])
            rows.append(dict(date=day, snapshot_commit=ref, snapshot_on_date=1, **snap,
                             daily_delta_bytes=delta, daily_delta_pp=collect.percent(delta, collect.EXE_BYTES)))
    output.mkdir(parents=True, exist_ok=True)
    with (output / 'daily.csv').open('w', newline='', encoding='utf-8') as stream:
        writer = csv.DictWriter(stream, fieldnames=rows[0], lineterminator='\n')
        writer.writeheader()
        writer.writerows(rows)
    subprocess.run([sys.executable, str(HISTORY / 'plot.py'), '--input', str(output / 'daily.csv'),
                    '--output', str(output / 'progress.svg')], cwd=ROOT, check=True)
    return rows[-1]


def build(physical, output):
    snap = history(physical, output / 'history')
    with patch.object(route, 'INVENTORY', LEDGER_INVENTORY):
        ledger, view, wrapper = route.bound_view(physical)
    stats = json.loads(view)['source']
    sys.path.insert(0, str(HERE.parent / 'semantic-coverage-map'))
    maps = load('coverage_map', HERE.parent / 'semantic-coverage-map/build.py')

    def metrics(source):
        route.require(snap['source_bytes'] == source == snap['code_bytes'] + snap['source_data_bytes'],
                      'Daily history does not match the physical census')
        route.require(snap['ledger_indexed_bytes'] == stats['indexed_bytes'], 'Daily ledger view differs')
        return dict(exe=snap['exe_bytes'], source=source, code=snap['code_bytes'], data=snap['source_data_bytes'],
                    ledger_bodies=stats['unique_bodies'], ledger_bytes=stats['full_proved_bytes'],
                    ledger_indexed=stats['indexed_bytes'], ledger_outside=stats['outside_index_bytes'],
                    template=snap['exe_bytes'] - source, index=snap['historical_index_bytes'],
                    installed_indexed=snap['installed_indexed_bytes'])

    with wrapper.served(route.LEDGER, view), patch.object(maps, 'progress_metrics', metrics):
        maps.produce(physical, output, output / 'index.html')
    return ledger, view


if __name__ == '__main__':
    replacements = dict(HERE=HERE, BASE=BASE, OUTPUT=ROOT / '.local/coverage30p20', build=build,
                        INVENTORY=HERE.parent / 'source-inventory-v10-20261208/inventory.py')
    with patch.multiple(route, **replacements):
        route.main()
