"""Read-only replay of the 711-body publication decisions against pinned Git inputs."""
from collections import Counter, defaultdict
from functools import lru_cache
import argparse
import ast
from tempfile import TemporaryDirectory
import json
from pathlib import Path, PurePosixPath
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / 'tools'), str(HERE.parent / 'precompile-ranking-20261118'),
                str(HERE.parent / 'batch-preparation-20261118')]
from lookup_refusal import read_blobs
from map_reachability import applies
from project_manifest import INDEX, load_git
from recovery_preflight import inspect_ledger, inspect_project

BASE = '79ada40c'
FIRST, SECOND, THIRD, FIFTH, FINAL = 'cdc77a46', 'baa47732', '1ed5f3b9', '677e9c9b', '2ad31382'
ARCHIVE = '758b2605fbcfbc3e8de6403cba4adf4a2d20bb7e'
ARCHIVE_ROOT = 'docs/recovery-postmortem-711/evidence/p127/'
RUNS = ['6c085da48b4945579e4be979bdc1bfa8', '32d0834123984fe6ac6b3b7ef7a81479']
LEDGER = 'recovery/accepted.json'
PROJECT = 'decomp/recovered/'
SCOPES = 'decomp/experiments/fixed-map-bindings-127/carrier_sources.py'


def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)


def paths(head, directory):
    return git('ls-tree', '-r', '--name-only', head, '--', directory).decode().splitlines()


def record(head, path):
    return json.loads(git('show', head + ':' + path))


class BaseInputs:
    @lru_cache(maxsize=2)
    def json_at(self, head, path):
        if path == PROJECT + 'project.json':
            return load_git(ROOT, head)
        return record(head, path)


def scope_rules(head):
    # Read only the literal allowlist of the actual historical canonical installer.
    if not paths(head, SCOPES):
        return set()
    tree = ast.parse(git('show', head + ':' + SCOPES))
    values = {node.targets[0].id: ast.literal_eval(node.value)
              for node in tree.body if isinstance(node, ast.Assign)}
    if 'SCOPED_CARRIERS' in values:
        return values['SCOPED_CARRIERS']
    return {(values['SOURCE_DIRECTORY'], values['ENTRY'])}


def early_review():
    # The downstream outcome archive is intentionally unavailable to the predictor.
    inputs = BaseInputs()
    heads = [FIRST, SECOND, THIRD, FIFTH]
    # These commits changed installer/verifier orchestration, not the 711 input rows.
    # The index authenticates every manifest part during load_git.
    for path in [LEDGER, PROJECT + INDEX, PROJECT + 'project-manifest']:
        if len({git('rev-parse', h + ':' + path) for h in heads}) != 1:
            raise ValueError('Expected identical historical data: ' + path)
    project = load_git(ROOT, FIRST)
    ledger = record(FIRST, LEDGER)
    layers, fresh = inspect_project(inputs, BASE, project)
    prior_count = inspect_ledger(inputs, BASE, ledger, fresh)
    assignments = ledger['experiment_verifiers']
    new_reports = sorted(set(assignments) - set(inputs.json_at(BASE, LEDGER)['experiment_verifiers']))
    reports = read_blobs(FIRST, new_reports, False)
    scripts = {p: assignments[p] for p in new_reports}
    available = set(paths(FIRST, 'decomp/experiments'))
    # Check the actual producer contract, including direct legacy verifiers.
    producers = {}
    for report, verifier in scripts.items():
        build = verifier.rsplit('/', 1)[0] + '/build.py'
        producers[report] = build if build in available else verifier
    source = read_blobs(FIRST, sorted(set(producers.values())), False)
    map_support = Counter()
    owners = {f['va']: layer.get('module') for layer in [project['pascal'], *project['pascal_layers']]
              for f in layer['functions']}
    overloads = []
    with TemporaryDirectory() as directory:
        selected = Path(directory) / 'producer.py'
        for path in reports:
            selected.write_bytes(source[producers[path]])
            try:
                enabled = applies(selected)
            except ValueError as exc:
                map_support[str(exc)] += 1
            else:
                map_support['applicable' if enabled else 'inapplicable'] += 1
    for path, raw in reports.items():
        report = json.loads(raw)
        for edge in report.get('abi', {}).get('boundaries', []):
            if edge.get('kind') != 'exact_retained_overload':
                continue
            owner = owners.get(edge['native_va'])
            if owner and owner != report['module']:
                overloads.append(dict(report=path, verifier=scripts[path], native_va=hex(edge['native_va']),
                                      symbol=edge['symbol'], current_owner=owner))
    carriers = defaultdict(list)
    for layer in layers:
        carriers[layer['source_directory'], layer['entry_point']].append(layer)
    scope_by_head = {}
    for head in heads:
        siblings = defaultdict(set)
        for file in paths(head, PROJECT):
            rel = PurePosixPath(file).relative_to(PROJECT)
            if rel.suffix.lower() in {'.pas', '.dcu'}:
                siblings[str(rel.parent)].add(str(rel))
        scoped = scope_rules(head)
        warnings = {}
        for key, members in carriers.items():
            if key in scoped:
                continue
            for layer in members:
                directories = {key[0], *layer.get('unit_directories', [])}
                visible = set().union(*(siblings[d] for d in directories))
                declared = {row['path'].casefold() for row in layer['sources']}
                extra = sorted(p for p in visible if p.casefold() not in declared)
                if extra:
                    warnings[layer['module']] = dict(carrier='/'.join(key), extra_units=extra)
        scope_by_head[head] = warnings
    return dict(current_preflight=dict(passed=True, layers=len(layers), bodies=len(fresh),
                                       preserved_bodies=prior_count, map_forecast=dict(map_support)),
                distinct_carriers=len(carriers), scope_by_head=scope_by_head,
                overload_warnings=overloads, report_count=len(reports))


def fingerprints(mapping, suffixes):
    # Remove just the per-run archive directory, retain carrier-relative filenames.
    values = []
    for name, digest in mapping.items():
        if not name.lower().endswith(suffixes):
            continue
        parts = name.split('/')
        if parts[0] == '.local':
            parts = parts[3:]  # .local/<group>/<temporary invocation>/
        values.append(('/'.join(parts), digest))
    return sorted(values)


def reuse_review():
    names = paths(ARCHIVE, ARCHIVE_ROOT)
    execution, = [p for p in names if '/execution-' + RUNS[1] + '.json' in p]
    final = record(ARCHIVE, execution)
    receipts = {PurePosixPath(r['script']).parent.name: r for r in final['new_executions']}
    archives = []
    for run in RUNS:
        prefix = ARCHIVE_ROOT + 'process-state/logs-' + run + '/'
        selection = [p for p in names if p.startswith(prefix) and
                     p.endswith(('/pipeline.json', '/certificate-artifacts.json'))]
        parsed = defaultdict(dict)
        for p, raw in read_blobs(ARCHIVE, selection, False).items():
            group, file = p[len(prefix):].split('/')
            parsed[group][file] = json.loads(raw)
        archives.append(parsed)
    old, new = archives
    cohort = sorted(k for k, v in old.items() if v.get('pipeline.json', {}).get('passed')
                    and 'certificate-artifacts.json' in v)
    paired_scripts = {receipts[k]['script'] for k in cohort}
    for run, expected in zip(RUNS, (paired_scripts, {r['script'] for r in receipts.values()})):
        timing = record(ARCHIVE, ARCHIVE_ROOT + 'process-state/logs-' + run + '/timings.json')
        completed = [s['command'][s['command'].index('--verify') + 1] for s in timing['spans']
                     if s['phase'] == 'proof_process' and s['passed']]
        if sorted(completed) != sorted(expected):
            raise ValueError('Verifier process outcomes differ from the receipt inventory')
    changed = set(git('diff', '--name-only', FIFTH, FINAL).decode().splitlines())
    ledgers = [record(ref, LEDGER) for ref in (FIFTH, FINAL)]
    assignments = [d['experiment_verifiers'] for d in ledgers]
    reassigned = {p: [script, assignments[1].get(p)] for p, script in assignments[0].items()
                  if assignments[1].get(p) != script}
    pin_paths = sorted({receipts[k]['proof_inputs']['manifest'] for k in cohort})
    pins = read_blobs(FINAL, pin_paths, False)
    index_path = 'decomp/reference/native_index_v2.json'
    indexes = [record(ref, index_path) for ref in (FIFTH, FINAL)]
    def differences(pair):
        a, b = pair
        return sorted(k for k in a.keys() | b.keys() if a.get(k) != b.get(k))
    semantic_changes = dict(ledger=differences(ledgers), index=differences(indexes),
                            index_input_hashes=differences([idx['input_sha256'] for idx in indexes]))
    rows = []
    for group in cohort:
        r = receipts[group]
        script = r['script']
        pin = r['proof_inputs']['manifest']
        entries = set(json.loads(pins[pin]))
        touched = sorted(changed & ({script, pin} | entries | {'decomp/' + p for p in entries}))
        a, b = old[group], new[group]
        if not b['pipeline.json']['passed'] or not r['freshly_executed']:
            raise ValueError('Missing fresh outcome: ' + group)
        invs = [v['certificate-artifacts.json'] for v in (a, b)]
        comparisons = {}
        assigned_before = sorted(p for p, s in assignments[0].items() if s == script)
        assigned_after = sorted(p for p, s in assignments[1].items() if s == script)
        if not assigned_before or assigned_after != assigned_before:
            raise ValueError('Unpaired verifier assignment: ' + script)
        for label, suffixes in dict(dll='.dll', map='.map', pascal=('.pas', '.dpr')).items():
            x, y = (fingerprints(inv, suffixes) for inv in invs)
            if not x or not y:
                comparisons[label] = 'missing'
            elif [p for p, _ in x] != [p for p, _ in y]:
                comparisons[label] = 'different file sets'
            else:
                comparisons[label] = 'same' if x == y else 'different'
        report_hashes = [[inv.get(p) for p in assigned_after] for inv in invs]
        if any(None in values for values in report_hashes):
            raise ValueError('Missing assigned proof artifact: ' + script)
        comparisons['assigned_reports'] = 'same' if report_hashes[0] == report_hashes[1] else 'different'
        rows.append(dict(group=group, verifier=script, manifest=pin, touched=touched,
                         artifacts=comparisons, snapshot_equal=a['pipeline.json']['input_digest'] ==
                         b['pipeline.json']['input_digest'], reuse='blocked: exact snapshot and HEAD changed'))
    totals = {k: dict(Counter(r['artifacts'][k] for r in rows)) for k in rows[0]['artifacts']}
    return dict(compared=len(rows), files_changed=sorted(changed), semantic_changes=semantic_changes,
                reassigned=reassigned,
                current_certificates_reused=final['reused_proof_certificates'], compared_artifacts=totals,
                groups=rows)


def grade(early, reuse):
    # Labels are consulted only after all predictions are fixed.
    folder = 'docs/recovery-postmortem-711/evidence/p123/process-state/logs-'
    logs = [folder + run + '/baseline.log' for run in
            ('b6daa76fdf81402a9088164843aa3640', '41a1905f37f444988e823d113e6272ba',
             '37ce419e1c144dbbb4d4e611e8f5c40d')]
    baselines = read_blobs(ARCHIVE, logs, False)
    if b'compiled_body_changed' not in baselines[logs[0]] or b'ImgList.TCustomImageList.Initialize' not in baselines[logs[1]]:
        raise ValueError('Historical build failure labels missing')
    if not json.loads(baselines[logs[2]].splitlines()[-1])['whole_file_byte_exact']:
        raise ValueError('Missing exact whole-image control')
    targets = {'vcl-listview-query-and-images', 'imagelist-construction'}
    first = early['scope_by_head'][FIRST]
    if not targets <= set(first):
        raise ValueError('Missing historical source-scope warning')
    wanted = {first[module]['carrier'] for module in targets}
    flagged = {row['carrier'] for row in first.values()}
    # In attempt 3 both case-specific scope fixes were active; remaining warnings
    # can be graded against a completed canonical EXE.
    control = early['scope_by_head'][THIRD]
    controls = {row['carrier'] for row in control.values()}
    if flagged - wanted != controls:
        raise ValueError('Unclassified carrier')
    failed_verifier, = [v[0] for v in reuse['reassigned'].values()]
    trace = ARCHIVE_ROOT + 'process-state/logs-' + RUNS[0] + '/listview-origin-checkpoint/verifier.log'
    body = git('show', ARCHIVE + ':' + trace)
    if b'at, = entries[symbol]' not in body or b'too many values to unpack' not in body:
        raise ValueError('Missing overload failure control')
    passed = {row['verifier'] for row in reuse['groups']}
    flagged_verifiers = {r['verifier'] for r in early['overload_warnings']}
    return dict(scope_failures_flagged=sorted(wanted), other_flagged_with_exact_build=sorted(controls),
                overload_failure_flagged=failed_verifier in flagged_verifiers,
                passing_group_alerts=sorted(flagged_verifiers & passed),
                fifth_attempt_ungraded=early['report_count']-len(passed)-1,
                grade_inputs=[*logs, trace])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='Compare replay with the saved result')
    args = parser.parse_args()
    early = early_review()
    reuse = reuse_review()
    report = dict(early=early, reuse=reuse, grade=grade(early, reuse), archive_commit=ARCHIVE)
    if args.check:
        if report != json.loads((HERE/'results.json').read_bytes()):
            raise ValueError('Archive replay differs from results.json')
        print('Matched saved predictions, archive grades and per-group comparisons.')
    else:
        print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
