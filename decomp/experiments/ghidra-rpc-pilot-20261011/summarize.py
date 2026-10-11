"""Export the auditable pilot evidence and plain Pascal sources, not binaries."""
from collections import Counter
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import shutil

HERE = Path(__file__).parent
PILOT = HERE.parents[1]/'.local/ghidra-rpc-pilot-20261011'


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def export():
    frozen = read(PILOT/'selection.json')
    validated = read(PILOT/'accepted-validation/report.json')
    negative = read(PILOT/'negative-validation/report.json')
    baseline = read(PILOT/'baseline-report.json')
    assert validated['accepted'] == 36 and negative['accepted'] == 0
    assert len(negative['rows']) == 3 and baseline['accepted'] == 0
    accepted = {r['name']: r for r in validated['rows']}
    attempts = {}
    for round_name in ('round1', 'round2', 'round3'):
        report = read(PILOT/round_name/'report.json')
        for row in report['rows']:
            attempts.setdefault(row['name'], []).append({'round': round_name, **row})
    evidence = [read(path) for path in sorted((PILOT/'evidence').glob('*.json'))]
    assert len(evidence) == 40 and all(e['bytes_match_reference'] for e in evidence)
    rows = []
    for row in frozen['functions']:
        name = row['name']
        rows.append({'name': name, 'va': row['va'], 'group': row['group'],
                     'native_size': row['declared_bytes'],
                     'accepted': name in accepted,
                     'first_accepted_round': next((r['round'] for r in attempts[name]
                         if r['status'].endswith('_exact')), None),
                     'final_validation': accepted.get(name),
                     'last_attempt': attempts[name][-1]})
    for path in [PILOT/'selection.json', PILOT/'baseline-report.json',
                 PILOT/'ghidra-metadata.json', PILOT/'missing-function-repair.json',
                 PILOT/'missing-function-repair-loaded.json', PILOT/'supplemental-disassembly.json']:
        shutil.copyfile(path, HERE/path.name)
    for round_name in ('round1','round2','round3','accepted-validation','negative-validation'):
        shutil.copyfile(PILOT/round_name/'report.json', HERE/(round_name+'-report.json'))
    target_evidence = HERE/'evidence'
    target_evidence.mkdir(exist_ok=True)
    for path in (PILOT/'evidence').glob('*.json'):
        shutil.copyfile(path, target_evidence/path.name)
    source_dir = HERE/'pascal'
    source_dir.mkdir(exist_ok=True)
    source_pins = {}
    for path in sorted((PILOT/'accepted-validation').iterdir()):
        if path.suffix.lower() in ('.pas', '.dpr'):
            shutil.copyfile(path, source_dir/path.name)
            source_pins[path.name] = digest(path)
    timings = {round_name: read(PILOT/round_name/'report.json')['compile_verify_seconds']
               for round_name in ('round1','round2','round3','accepted-validation','negative-validation')}
    elapsed = ((PILOT/'round3/report.json').stat().st_mtime -
               (PILOT/'selection.json').stat().st_mtime)
    summary = {
        'schema': 1, 'pins': frozen['pins'], 'sample': 40, 'accepted': len(accepted),
        'native_bytes_selected': sum(r['declared_bytes'] for r in frozen['functions']),
        'native_bytes_accepted': sum(r['native_size'] for r in accepted.values()),
        'accepted_groups': dict(Counter(r['group'] for r in accepted.values())),
        'native_size_range': [min(r['declared_bytes'] for r in frozen['functions']),
                              max(r['declared_bytes'] for r in frozen['functions'])],
        'literal_byte_matches': sum(r['compiled_sha256'] == r['native_sha256'] for r in accepted.values()),
        'matches_with_explicit_call_bindings': sum(bool(r['dependency_bindings']) for r in accepted.values()),
        'first_round_accepted': read(PILOT/'round1/report.json')['accepted'],
        'old_recognizer_accepted': baseline['accepted'], 'negative_controls_rejected': 3,
        'rpc_initial_decompile_success': sum(e['decompile']['response'].get('ok', False) for e in evidence),
        'rpc_initial_bytes_match': 40,
        'seconds': {'rpc_initial_160_calls': sum(e[k]['seconds'] for e in evidence
                   for k in ('bytes','decompile','cfg','xrefs')),
                   'compile_verify_rounds': timings,
                   'old_recognizer_baseline': baseline['seconds'],
                   'selection_to_third_round_approx_from_file_timestamps': elapsed},
        'speedup_factor': None, 'token_usage': None,
        'limitations': [
            'Purposive shortest-function sample, 8..22 bytes; not representative of whole-game recovery.',
            'Agent-authored and agent-refined candidates, not an unattended neural decompiler.',
            'No same-model, equal-budget no-RPC control; coverage gain is not a measured causal speedup.',
            'Exact complete machine bodies after only proven address rebinding; not original source names/types.',
            'Called functions and import targets are preserved dependencies, not recovered stub implementations.',
            'No game runtime test or installation into the baseline project was performed.',
            'Ghidra reported a one-byte body at 007175B8; independent native/MAP boundaries prevented trusting it.',
            'Baseline manifest and independent checker hashes were unchanged.'
        ],
        'source_sha256': source_pins,
        'validation_build_sha256': digest(PILOT/'accepted-validation/build/Pilot.dll'),
        'validation_map_sha256': digest(PILOT/'accepted-validation/build/Pilot.map'),
        'rows': rows,
    }
    (HERE/'summary.json').write_text(json.dumps(summary, indent=2)+'\n', encoding='utf-8')
    print(json.dumps({k: summary[k] for k in ('sample','accepted','native_bytes_accepted',
        'accepted_groups','literal_byte_matches','matches_with_explicit_call_bindings','seconds')}, indent=2))


if __name__ == '__main__':
    export()
