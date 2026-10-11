"""Export all outcomes, compiler failures, raw RPC evidence and accepted Pascal."""
from collections import Counter
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import shutil
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
LOCAL=ROOT/'.local/ghidra-rpc-medium-20261011'
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_medium as medium
from graph_link import INTEGER_OPS

def read(path):return json.loads(path.read_text(encoding='utf-8'))
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def write(path,value):path.write_text(json.dumps(value,indent=2)+'\n',encoding='utf-8')

def export():
    frozen,_,_=medium.pilot.selection()  # Recheck original inputs and both checkers.
    assert digest(ROOT/'experiments/mass-census/report.jsonl')==frozen['census_sha256']
    validated=read(LOCAL/'accepted-validation/report.json')
    negative=read(LOCAL/'negative-validation/report.json')
    baseline=read(LOCAL/'baseline-report.json')
    assert validated['accepted']==13 and negative['accepted']==0
    assert len(validated['rows'])==13 and len(negative['rows'])==3
    accepted={r['name']:r for r in validated['rows']}
    assert all(r['status'].endswith('_exact') for r in accepted.values())
    attempts={}
    rounds=['round1','round2-fixed','round3']
    for name in rounds:
        report=read(LOCAL/name/'report.json')
        for row in report['rows']:
            attempts.setdefault(row['name'],[]).append({'round':name,**row})
    evidence=[read(p) for p in sorted((LOCAL/'evidence').glob('*.json'))]
    assert len(evidence)==40 and all(e['bytes_match_reference'] for e in evidence)
    assert all(e['decompile']['response'].get('ok') for e in evidence)
    assert all(e[k]['response'].get('ok') for e in evidence for k in ['bytes','cfg','xrefs'])
    rows=[]
    for row in frozen['functions']:
        name=row['name']
        native_gaps=sorted({i['text'].split()[0] for i in row['asm']}-INTEGER_OPS)
        rows.append({'name':name,'va':row['va'],'group':row['group'],'band':row['band'],
            'native_size':row['declared_bytes'],'accepted':name in accepted,
            'native_ops_outside_checker':native_gaps,
            'first_accepted_round':next((a['round'] for a in attempts[name]
                                        if a['status'].endswith('_exact')),None),
            'final_validation':accepted.get(name),'attempts':attempts[name]})
    for filename in ['selection.json','baseline-report.json','ghidra-metadata.json']:
        shutil.copyfile(LOCAL/filename,HERE/filename)
    for name in rounds+['accepted-validation','negative-validation']:
        shutil.copyfile(LOCAL/name/'report.json',HERE/(name+'-report.json'))
        shutil.copyfile(LOCAL/name/'build/compiler.log',HERE/(name+'-compiler.log'))
    failed_log=LOCAL/'round2/build/compiler.log'
    assert 'Incompatible types' in failed_log.read_text(errors='replace')
    shutil.copyfile(failed_log,HERE/'round2-failed-compiler.log')
    write(HERE/'round2-failed-build.json',{'round':'round2','status':'compile_failed',
        'accepted':None,'candidates':34,'submissions_sha256':digest(LOCAL/'round2/submissions.json'),
        'reason':'Accidental pointer-step edit applied to integer Row in sub_004DAB28.',
        'repair':'round2-fixed changes only that edit back to Inc(Row).',
        'compile_verify_seconds':None})
    for dirname in ['evidence','pascal']:(HERE/dirname).mkdir(exist_ok=True)
    for path in (LOCAL/'evidence').glob('*.json'):
        shutil.copyfile(path,HERE/'evidence'/path.name)
    source_pins={}
    for path in sorted((LOCAL/'accepted-validation').iterdir()):
        if path.suffix.lower() in ['.pas','.dpr']:
            shutil.copyfile(path,HERE/'pascal'/path.name)
            source_pins[path.name]=digest(path)
    compiler=read(ROOT/'recovered/project.json')['pascal']['compiler']
    compiler_path=Path(compiler)
    if not compiler_path.is_absolute():compiler_path=ROOT/'recovered'/compiler_path
    timings={name:read(LOCAL/name/'report.json')['compile_verify_seconds']
             for name in rounds+['accepted-validation','negative-validation']}
    elapsed=(LOCAL/'round3/report.json').stat().st_mtime-(LOCAL/'selection.json').stat().st_mtime
    summary={
        'schema':1,'pins':frozen['pins'],'compiler_sha256':digest(compiler_path),
        'sample':40,'accepted':len(accepted),'rejected':40-len(accepted),
        'native_bytes_selected':sum(r['declared_bytes'] for r in frozen['functions']),
        'native_bytes_accepted':sum(r['native_size'] for r in accepted.values()),
        'selected_groups':dict(Counter(r['group'] for r in rows)),
        'accepted_groups':dict(Counter(r['group'] for r in accepted.values())),
        'accepted_bands':dict(Counter(r['band'] for r in rows if r['accepted'])),
        'native_size_range':[min(r['native_size'] for r in rows),max(r['native_size'] for r in rows)],
        'accepted_size_range':[min(r['native_size'] for r in accepted.values()),max(r['native_size'] for r in accepted.values())],
        'literal_byte_matches':sum(r['compiled_sha256']==r['native_sha256'] for r in accepted.values()),
        'matches_with_explicit_call_bindings':sum(bool(r['dependency_bindings']) for r in accepted.values()),
        'first_round_accepted':read(LOCAL/'round1/report.json')['accepted'],
        'new_acceptances_by_pass':dict(Counter(r['first_accepted_round'] for r in rows if r['accepted'])),
        'failed_builds':1,'old_recognizer_accepted':baseline['accepted'],
        'negative_controls_rejected':3,'rpc_decompile_success':40,'rpc_bytes_match':40,
        'native_checker_gap_functions':sum(bool(r['native_ops_outside_checker']) for r in rows),
        'native_checker_gap_ops':dict(Counter(op for r in rows for op in r['native_ops_outside_checker'])),
        'last_rejection_reasons':dict(Counter(r['attempts'][-1]['reason'] for r in rows if not r['accepted'])),
        'seconds':{'rpc_160_calls':sum(e[k]['seconds'] for e in evidence for k in ['bytes','decompile','cfg','xrefs']),
            'compile_verify_rounds':timings,'failed_round2_build':None,
            'old_recognizer':baseline['seconds'],
            'selection_to_third_round_approx_from_file_timestamps':elapsed},
        'observed_timestamps_utc':{k:datetime.fromtimestamp(p.stat().st_mtime,timezone.utc).isoformat()
            for k,p in [('selection',LOCAL/'selection.json'),('third_round',LOCAL/'round3/report.json')]},
        'speedup_factor':None,'token_usage':None,
        'limitations':[
            'Fixed stratified integer sample from a Delphi executable, not representative of all game code.',
            'Compiler/language provenance of every selected function was not established; native libraries may be present.',
            'Agent-authored/refined candidates; not unattended neural decompilation.',
            'No same-model equal-budget control without RPC; no causal speedup factor was measured.',
            'Nine native functions already contain operations outside the unchanged checker whitelist.',
            'Rejected sources are unverified hypotheses, including incorrect provisional types and parent-frame approximations.',
            'Accepted full bodies match after proven address bindings; names, classes and original API declarations are not recovered.',
            'Dependency stubs only permit compilation; dependencies themselves are not recovered.',
            'No game runtime test, final executable integration or baseline manifest change.',
            'Timing excludes initial installation, previous pilot, final revalidation and report writing; failed build timing unavailable.',
        ],
        'source_sha256':source_pins,
        'validation_build_sha256':digest(LOCAL/'accepted-validation/build/Pilot.dll'),
        'validation_map_sha256':digest(LOCAL/'accepted-validation/build/Pilot.map'),
        'rows':rows,
    }
    assert summary['native_checker_gap_functions']==9
    write(HERE/'summary.json',summary)
    print(json.dumps({k:summary[k] for k in ['accepted','native_bytes_accepted','accepted_groups',
        'accepted_bands','literal_byte_matches','matches_with_explicit_call_bindings',
        'native_checker_gap_functions','native_checker_gap_ops','last_rejection_reasons','seconds']},indent=2))

if __name__=='__main__':export()
