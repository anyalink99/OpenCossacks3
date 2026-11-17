"""Bounded old/current reporting comparison; no compiler, proof producer or native execution."""
import argparse
import contextlib
import copy
import hashlib
import io
import json
from pathlib import Path
import platform
import statistics
import subprocess
import sys
import tempfile
import time
import types
import unittest
from unittest import mock

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
BASE = '0156ba19f8e55f2a05dbb1aed288a2df50e561fb'
CANDIDATE = '2a2678ed0da91742ccf68ec38b81b5a3e6fd206c'
MEASURE = 'decomp/experiments/recovery-measurement-20261117/recovery_measure.py'
TRIAGE = 'decomp/experiments/validation-process-123/triage.py'
ATTEMPT = 'decomp/experiments/3ds-import-49/proof.json'
CASES = [('accepted-related', 0x54EFD8), ('archived-deferral', 0x54EFE4),
         ('accepted-uninstalled', 0x41848C), ('candidate-outside-old-index', 0x401229),
         ('shared-metadata', 0x403490), ('form-handler', 0x8C11E4)]
DIAG = [('debug-point', 'deferred.json', 0x51D010),
        ('debug-enter', 'deferred.json', 0x51D0C4),
        ('accepted-relocation-control', 'proof.json', 0x52E3E4)]
DIAG_DIR = 'decomp/experiments/script-diagnostics-20261116/'


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)


def module(name, path, revision=None):
    raw = git('show', f'{revision}:{path}') if revision else (ROOT/path).read_bytes()
    result = types.ModuleType(name)
    result.__file__ = str(ROOT/path)
    sys.modules[name] = result
    exec(compile(raw.decode('utf-8'), result.__file__, 'exec'), result.__dict__)
    return result, sha(raw)


def capture(fn, *args, **kwargs):
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        code = fn(*args, **kwargs)
    assert code in (0, None), code
    return out.getvalue()


def encoded(value):
    return json.dumps(value, ensure_ascii=False, indent=2) + '\n'


def ledger(rows):
    return dict(binary_sha256='synthetic-binary', index_sha256='synthetic-index', functions=rows)


def body(va, start, end, installed=True):
    return dict(va=va, ranges=[[start, end]], indexed_ranges=[[start, end-2]],
                proof_sources=['recovered/project.json:synthetic'] if installed else ['experiment/proof.json'])


def measurement_checks(old, new, scratch):
    results = {}
    for label, tool in [('old', old), ('new', new)]:
        folder = scratch/label
        folder.mkdir()
        journal, current, checkpoint = [folder/n for n in ('events.jsonl', 'ledger.json', 'checkpoint.json')]
        current.write_text(encoded(ledger([])), encoding='utf-8')
        checkpoint.write_text('{}', encoding='utf-8')
        with mock.patch.object(tool, 'local_path', side_effect=lambda p: Path(p)), \
             mock.patch.object(tool, 'now', return_value='2026-11-17T00:00:00+00:00') as clock:
            prefix = ['--journal', str(journal)]
            start = ['start', '--name', 'synthetic', '--variant', 'test', '--family', 'synthetic',
                     '--machine', 'same-host', '--compiler-profile', 'synthetic', '--ledger', str(current)]
            if label == 'new':
                start += ['--workload', 'synthetic', '--execution-mode', 'fresh', '--observation', 'basic']
            capture(tool.main, prefix + start)
            for target in ('2000', '3000'):
                capture(tool.main, prefix + ['candidate', '--va', target, '--family', 'synthetic',
                        '--source', 'synthetic', '--boundary', 'synthetic', '--abi', 'synthetic'])
            current.write_text(encoded(ledger([body(0x2000, 20, 30), body(0x3000, 40, 45, False),
                                               body(0x4000, 50, 150)])), encoding='utf-8')
            clock.return_value = '2026-11-17T00:01:00+00:00'
            capture(tool.main, prefix + ['finish', '--ledger', str(current), '--checkpoint', str(checkpoint)])
            before = json.loads(capture(tool.main, prefix + ['report', '--ledger', str(current)]))
            current.write_text(encoded(ledger([body(0x2000, 20, 30), body(0x3000, 40, 45, False),
                                               body(0x4000, 50, 150), body(0x5000, 200, 250)])), encoding='utf-8')
            after = json.loads(capture(tool.main, prefix + ['report', '--ledger', str(current)]))
            a, b = folder/'a.json', folder/'b.json'
            a.write_text(encoded(before), encoding='utf-8')
            changed = copy.deepcopy(before)
            changed['name'] = 'second-run'
            changed['environment']['compiler_profile'] = 'other-profile'
            b.write_text(encoded(changed), encoding='utf-8')
            checks = {}
            for kind, paths in [('duplicate', (a, a)), ('incompatible_context', (a, b))]:
                try:
                    output = json.loads(capture(tool.main, ['compare', '--report', str(paths[0]), '--report', str(paths[1])]))
                    checks[kind] = dict(rejected=False, batches=output['variants']['test']['batches'])
                except ValueError as exc:
                    checks[kind] = dict(rejected=True, reason=str(exc))
            results[label] = dict(finished_report_stable=before == after,
                accepted_bytes_before=before['ledger']['accepted_full_bytes'],
                accepted_bytes_after_later_growth=after['ledger']['accepted_full_bytes'],
                global_bytes_per_hour=before['accepted_full_bytes_per_hour'],
                selected_installed_bytes_per_hour=before.get('selected_installed_full_bytes_per_hour'),
                compare=checks)
    assert results['old']['accepted_bytes_before'] == results['new']['accepted_bytes_before'] == 115
    assert results['old']['accepted_bytes_after_later_growth'] == 165
    assert results['new']['finished_report_stable']
    assert results['new']['selected_installed_bytes_per_hour'] == 600
    assert all(not v['rejected'] for v in results['old']['compare'].values())
    assert all(v['rejected'] for v in results['new']['compare'].values())
    return results


def paired(old_fn, new_fn, pairs, repeat=1):
    # One untimed warm-up each. No process startup, cold-cache or human-time claim.
    old_fn(); new_fn()
    rows, outputs = [], {}
    for pair in range(pairs):
        order = ['old', 'new'] if pair % 2 == 0 else ['new', 'old']
        times = {}
        for label in order:
            fn = old_fn if label == 'old' else new_fn
            begin = time.perf_counter()
            for _ in range(repeat):
                output = fn()
            times[label] = (time.perf_counter()-begin)/repeat
            outputs[label] = output
        rows.append(dict(pair=pair+1, order=order, seconds=times))
    summary = {}
    for label in ('old', 'new'):
        values = [r['seconds'][label] for r in rows]
        summary[label] = dict(median_seconds=statistics.median(values), min_seconds=min(values),
            max_seconds=max(values), output_utf8_bytes=sum(len(s.encode('utf-8')) for s in outputs[label]))
    return dict(trials=rows, summary=summary, repeat_per_trial=repeat,
                median_paired_new_over_old=statistics.median(r['seconds']['new']/r['seconds']['old'] for r in rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--pairs', type=int, default=8)
    args = parser.parse_args()
    if args.pairs < 2 or args.pairs % 2:
        parser.error('--pairs must be positive, even, and at least two')
    output = args.output.resolve()
    output.relative_to((ROOT/'.local').resolve())
    output.mkdir(parents=True, exist_ok=True)
    tool_hashes = {}
    old_catalog, tool_hashes['old_catalog'] = module('baseline_catalog', 'tools/native_index.py', BASE)
    new_catalog, tool_hashes['new_catalog'] = module('current_catalog', 'tools/native_index.py')
    old_measure, tool_hashes['old_measure'] = module('baseline_measure', MEASURE, BASE)
    new_measure, tool_hashes['new_measure'] = module('current_measure', MEASURE)
    old_triage, tool_hashes['old_triage'] = module('baseline_triage', TRIAGE, BASE)
    from candidate_evidence import Packet
    from proof_diagnostics import explain, text_report

    source_files = ['tools/native_index.py', MEASURE, TRIAGE, 'tools/recovery.py',
                    'tools/candidate_evidence.py', 'tools/proof_diagnostics.py']
    for path in source_files:
        assert (ROOT/path).read_bytes() == git('show', f'{CANDIDATE}:{path}'), 'Candidate source drift: '+path
    protected = ['decomp/toolchain', 'decomp/recovered', 'decomp/reference', 'decomp/game', 'recovery/accepted.json']
    assert not git('diff', '--name-only', BASE, '--', *protected).strip(), 'Recovery inputs changed since baseline'
    files = set(source_files + [ATTEMPT] + [DIAG_DIR+p for _,p,_ in DIAG])
    index = json.loads((ROOT/'decomp/reference/native_index_v2.json').read_bytes())
    files.update(index['input_sha256'])
    files.add('decomp/reference/native_index_v2.json')
    files.update(['recovery/accepted.json', 'decomp/reference/delphi_metadata.json',
                  'decomp/reference/compiler_fingerprints.json', 'decomp/reference/library_matches.json'])
    initial = {p:sha((ROOT/p).read_bytes()) for p in sorted(files)}
    refs = {r:git('rev-parse', r).decode().strip() for r in ['origin/main', 'origin/recovery-coordination']}
    correctness = {}
    with tempfile.TemporaryDirectory(dir=output) as temp:
        correctness['measurement'] = measurement_checks(old_measure, new_measure, Path(temp))

    def catalogs(tool):
        return [capture(tool.main, ['--va', hex(va)], root=ROOT) for _,va in CASES]

    ordinary_old, ordinary_new = catalogs(old_catalog), catalogs(new_catalog)
    assert ordinary_old == ordinary_new, 'Ordinary catalog output regression'
    correctness['ordinary_catalog_identical_cases'] = len(CASES)
    packet = Packet(ROOT)
    packet.add_attempts([ATTEMPT])
    candidate_reports = [(name, packet.query(va=va)) for name,va in CASES]
    for i, (name, report) in enumerate(candidate_reports):
        row = report['records'][0]
        catalog_rows = json.loads(ordinary_old[i])['rows']
        assert row['native'] == (catalog_rows[0] if catalog_rows else None)
        assert report['source_credit'] == 0
        (output/(name+'.json')).write_text(encoded(report), encoding='utf-8')
    c = {name:r['records'][0] for name,r in candidate_reports}
    assert [e['installed'] for e in c['archived-deferral']['local_acceptance']['entries']] == [True]
    assert len(c['archived-deferral']['previous_attempts']) == 1
    assert [e['installed'] for e in c['accepted-uninstalled']['local_acceptance']['entries']] == [False]
    assert not c['candidate-outside-old-index']['native']['ranges']
    assert not c['candidate-outside-old-index']['local_acceptance']['entries']
    assert len(c['shared-metadata']['metadata']['candidate_units']) > 1
    assert len(c['form-handler']['forms']) == 1
    correctness['candidate_cases'] = [dict(case=name, local_accepted=len(row['local_acceptance']['entries']),
        installed=[e['installed'] for e in row['local_acceptance']['entries']],
        attempts=len(row['previous_attempts']), candidate_units=len(row['metadata']['candidate_units']),
        forms=len(row['forms']), output_utf8_bytes=len(encoded(report).encode('utf-8')))
        for name,report in candidate_reports for row in [report['records'][0]]]

    def rich_catalogs():
        return [capture(new_catalog.main, ['--evidence', '--va', hex(va), '--attempt-report', ATTEMPT], root=ROOT)
                for _,va in CASES]

    def old_diagnostics():
        output = []
        for _,path,va in DIAG:
            raw = json.loads((ROOT/(DIAG_DIR+path)).read_bytes())
            # Explicit harness adapter: select the target and wrap bare arrays for old compact().
            key, rows = ('deferred', raw) if isinstance(raw, list) else ('functions', raw['functions'])
            chosen = [r for r in rows if (r['va'] if isinstance(r['va'], int) else int(r['va'],16)) == va]
            assert len(chosen) == 1
            output.append(encoded(old_triage.compact({key:chosen})))
        return output

    def new_diagnostics():
        return [text_report(explain(ROOT, DIAG_DIR+path, va))+'\n' for _,path,va in DIAG]

    old_diag = [json.loads(s) for s in old_diagnostics()]
    diag_reports = [explain(ROOT, DIAG_DIR+path, va) for _,path,va in DIAG]
    for i, report in enumerate(diag_reports):
        assert report['source_credit'] == 0 and report['diagnostic_status'] == 'partial'
        if i < 2:
            assert old_diag[i]['failures'][0]['error'] == report['original']['error'] == 'body_size_differs'
            assert report['sides']['compiled'] is None and not report['differences']
        else:
            assert old_diag[i]['matches'] == 1 and report['original']['status'] == 'full_pascal_exact'
            assert len(report['differences']) == 8
        (output/(DIAG[i][0]+'.json')).write_text(encoded(report), encoding='utf-8')
    correctness['diagnostic_cases'] = [dict(case=DIAG[i][0], original=r['original'], status=r['diagnostic_status'],
        differences=len(r['differences']), gaps=r['gaps'], full_json_utf8_bytes=len(encoded(r).encode('utf-8')))
        for i,r in enumerate(diag_reports)]

    rows = [dict(event='start', utc='2026-11-17T00:00:00+00:00', name='synthetic', variant='test', stage='select'),
            dict(event='candidate', va='00002000', family='synthetic', source='synthetic', boundary='synthetic', abi='synthetic'),
            dict(event='finish', utc='2026-11-17T00:01:00+00:00')]
    before, after = ledger([]), ledger([body(0x2000,20,30), body(0x4000,50,150)])
    benchmarks = {}
    tasks = [('ordinary_catalog_six', lambda:catalogs(old_catalog), lambda:catalogs(new_catalog), 1),
             ('expanded_candidate_six', lambda:catalogs(old_catalog), rich_catalogs, 1),
             ('diagnostics_three', old_diagnostics, new_diagnostics, 10),
             ('measurement_report_synthetic', lambda:[encoded(old_measure.report(rows,before,after))],
              lambda:[encoded(new_measure.report(rows,before,after))], 100)]
    for name, old_fn, new_fn, repeat in tasks:
        print('Measuring '+name, flush=True)
        benchmarks[name] = paired(old_fn, new_fn, args.pairs, repeat)
        print(json.dumps({name:benchmarks[name]['summary']}), flush=True)

    test_files = [MEASURE.replace('recovery_measure.py', 'test_recovery_measure.py'),
                  'tools/test_candidate_evidence.py', 'tools/test_proof_diagnostics.py', 'tools/test_native_catalog_cli.py']
    tests = {}
    for i,path in enumerate(test_files):
        test_module, digest = module('comparison_test_'+str(i), path)
        suite = unittest.defaultTestLoader.loadTestsFromModule(test_module)
        stream = io.StringIO()
        with contextlib.redirect_stdout(io.StringIO()):
            result = unittest.TextTestRunner(stream=stream).run(suite)
        tests[path] = dict(tests=result.testsRun, failures=len(result.failures), errors=len(result.errors),
                           skipped=len(result.skipped), sha256=digest)
        if not result.wasSuccessful():
            (output/'test-failure.txt').write_text(stream.getvalue(), encoding='utf-8')
            raise AssertionError('Focused tests failed; inspect local test-failure.txt')
    assert initial == {p:sha((ROOT/p).read_bytes()) for p in initial}, 'Inputs changed during comparison'
    assert refs == {r:git('rev-parse', r).decode().strip() for r in refs}, 'Remote snapshot changed during comparison'
    assert not git('diff', '--name-only', BASE, '--', *protected).strip()
    result = dict(schema=1, source_credit=0, baseline=BASE, candidate=CANDIDATE,
        environment=dict(host='same-host', os=platform.system(), architecture=platform.machine(),
                         python=platform.python_version()),
        scope='In-process warm-cache reporting, including formatting into memory; excludes imports, interpreter startup, console/disk writes, compilation, strict proof execution, analyst and recovery time.',
        pair_count=args.pairs, order='Alternating AB/BA after one warm-up each; fixed family order.',
        limitations=['Expanded candidate and diagnostics comparisons perform different amounts of work.',
                     'Old diagnostics use an explicit target-selection/bare-array adapter.',
                     'No cold-cache, memory-peak, model-token or end-to-end productivity measurement.',
                     'Synthetic measurement fixtures establish reporting behavior, not real source throughput.',
                     'Small selected saved-case set; no population-wide accuracy claim.'],
        input_sha256=initial, loaded_code_sha256=tool_hashes, remote_snapshots=refs,
        harness_sha256=sha(Path(__file__).read_bytes()), packet_inputs=packet.inputs,
        protected_recovery_paths_unchanged=True, inputs_unchanged_during_run=True,
        correctness=correctness, benchmarks=benchmarks, tests=tests)
    (output/'results.json').write_text(encoded(result), encoding='utf-8')
    print(json.dumps(dict(result='results.json', tests=sum(t['tests'] for t in tests.values()),
                         correctness='passed', protected_inputs='unchanged')), flush=True)


if __name__ == '__main__':
    main()
