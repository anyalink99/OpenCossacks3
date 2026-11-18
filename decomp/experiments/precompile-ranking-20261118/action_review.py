"""Route saved Actions work to its original verifiers and retain independently graded outcomes."""
import json
import os
import re
from pathlib import Path
import subprocess
import sys

from lookup_refusal import HERE, ROOT, sha
from refusal_state import store

SHARED = HERE.parent/'shared-batch-proof-20261118'
LOCAL = ROOT/'.local'
FAMILY = HERE.parent/'action-family-20261118'
DISPATCH = HERE.parent/'action-dispatch-20261117'
RECORDS = HERE.parent/'action-dispatch-results-20261118'
RTL = LOCAL/'fast-classes-103/proof-0xg4fi6p'
PATHS = dict(dispatch=LOCAL/'dispatch-layout-replay',family=LOCAL/'binding-reuse-action-audit')


def read(path):
    return json.loads(path.read_bytes())


def index():
    family_records = read(FAMILY/'artifact-inventory.json')
    layout = read(SHARED/'dispatch-layout-inputs.json')
    def entry(root,proof,inventory,journal,probes):
        return dict(symbols=[f['symbol'] for f in read(proof)['functions']],proof=proof.relative_to(ROOT).as_posix(),
                    inventory=inventory.relative_to(ROOT).as_posix(),journal=journal.relative_to(ROOT).as_posix(),
                    root=root.relative_to(ROOT).as_posix(),probes=probes)
    starts = [r for r in (json.loads(line) for line in (FAMILY/'journal.jsonl').read_bytes().splitlines())
              if r['event']=='run-start' and r['kind']=='proof']
    family = entry(PATHS['family'],FAMILY/'proof.json',FAMILY/'artifact-inventory.json',FAMILY/'journal.jsonl',
                   [dict(archive=r['archive'],run_id=e['id'],files=r['files']) for r,e in zip(family_records[:4],starts[:4],strict=True)])
    dispatch = entry(PATHS['dispatch'],DISPATCH/'proof.json',SHARED/'dispatch-layout-inputs.json',
                     RECORDS/'journal.jsonl',layout['probes'])
    family['compiler_context']='journal start environment, verifier input inventory and per-probe compiler logs'
    dispatch['compiler_context']='dispatch-layout-inputs.json and pinned compiler/library settings in dispatch_layout.py'
    return dict(family=family,dispatch=dispatch)


def check_inputs(kind,entry,folder):
    """Bind reuse to the live verifier closure, installed ownership and selected archive histories."""
    d = ROOT/'decomp'
    inventory = (FAMILY/'inputs-sha256.json' if kind=='family' else DISPATCH/'validation-inputs.json')
    base = d if kind=='family' else ROOT
    files = {inventory, ROOT/entry['inventory'],ROOT/entry['journal'],ROOT/entry['proof'],ROOT/'recovery/accepted.json',
             d/'game/cossacks.exe',d/'reference/native_ranges.json',d/'reference/library_matches.json',
             d/'reference/delphi_metadata.json',d/'recovered/project.json',d/'recovered/project-manifest.json',
             Path(__file__),HERE/'refusal_review.py'}
    files.update(base/name for name in read(inventory))
    files.update((d/'recovered/project-manifest').rglob('*.json'))
    files.add(SHARED/'archive_worker.py')
    if kind=='dispatch':
        files.add(SHARED/'dispatch_layout.py')
    else:
        files.update(SHARED/p for p in ('action_archive.py','grade_map_requirements.py','property_series.py','call_bindings.py','run.py'))
        files.update(HERE.parent/'batch-preparation-20261118'/p for p in ('map_requirements.py','map_reachability.py','property_tables.py'))
        files.add(DISPATCH/'verify.py')  # Negative producer control in the property forecast.
    for row in entry['probes']:
        files.update(folder/row['archive']/p for p in row['files'])
    if kind=='family':
        files.update(LOCAL/'action-family-milestone'/p for p in
                     ('claim.json','notification-claim.json','probe-01.log','probe-03.log'))
        files.update(RTL/p for p in ('proof.json','pascal-fast-classes-103/Classes.pas','pascal-fast-classes-103/RTLProbe103.dpr',
                     'pascal-fast-classes-103/build/RTLProbe103.map','pascal-fast-classes-103/build/RTLProbe103.dll'))
        files.update(SHARED/p for p in ('action-call-reuse.json','property-series-results.json','map-requirements-results.json'))
    else:
        files.update((RECORDS/'checkpoint-summary.json',SHARED/'dispatch-layout-results.json'))
        settings = read(d/'recovered/project.json')['pascal']
        files.add(d/'recovered'/settings['compiler'])
        files.update(d/'recovered'/r['path'] for r in settings['libraries']+settings['compiler_support'])
    # Actions workers use this interpreter and its installed analysis libraries.
    import capstone, pefile
    files.update((Path(sys.executable),Path(pefile.__file__)))
    files.update(p for p in Path(capstone.__file__).parent.rglob('*') if p.is_file() and '__pycache__' not in p.parts)
    digest = {str(p):sha(p.read_bytes()) for p in files}
    context = {k:v for k,v in os.environ.items() if k in ('PATH','C3_RECOVERY_CONFIG') or k.startswith(('PYTHON','DCC','BDS'))}
    return sha(json.dumps([digest,sys.version,context],sort_keys=True).encode())


def execute(task,folder):
    proc = subprocess.run([sys.executable,str(SHARED/'archive_worker.py'),task,str(folder),str(RTL)],
                          cwd=ROOT,text=True,capture_output=True)
    if proc.returncode:
        raise ValueError(proc.stderr.strip().splitlines()[-1] if proc.stderr.strip() else 'Archive worker failed')
    return json.loads(proc.stdout)


def forecast_dpr(path):
    command=[sys.executable,str(HERE.parent/'batch-preparation-20261118/map_requirements.py'),'--producer',str(FAMILY/'build.py'),
             '--dpr',str(path.resolve()),'--rtl-archive',str(RTL),'--property-tables']
    proc=subprocess.run(command,cwd=ROOT,capture_output=True,text=True)
    if proc.returncode:
        return dict(status='blocked',reason=proc.stderr.strip().splitlines()[-1],compiler_launches=0)
    return json.loads(proc.stdout)


def checked_result(task,value):
    if task=='dispatch':
        frozen=read(SHARED/'dispatch-layout-results.json')
        if value!=frozen:
            raise ValueError('Dispatch strict proof or history differs')
    elif task=='calls':
        frozen=read(SHARED/'action-call-reuse.json')
        # Working-tree journal hashes can reflect Git text checkout conventions.
        if value!=frozen:
            raise ValueError('ActionFamily call evidence differs')
    else:
        frozen=read(SHARED/'property-series-results.json')
        rows=[r['result'] for r in frozen['checks'] if r['check']=='whole MAP and frozen helper']
        if value!=dict(probes=rows,checks=frozen['checks_run'],compiler_launches=0):
            raise ValueError('ActionFamily MAP forecast differs')


def review(kind,entry,requested,replay,previous,folder):
    tasks = (['dispatch'] if kind=='dispatch' else ['forecast','calls'])
    report = dict(requested=requested,work={},bodies={},historical_runs=[],compiler_launches=0)
    if not replay:
        for s in requested:
            report['bodies'][s]=dict(status='available',action='inspect class layout and replay archived proof' if kind=='dispatch'
                else 'check MAP requirements and reuse call bindings on saved probe 2')
        return report
    if not __debug__:
        raise ValueError('Strict archive checks require Python assertions')
    try:
        signature = check_inputs(kind,entry,folder)
        evidence = {}
        for task in tasks:
            old = previous.get('work',{}).get(task,{})
            value=None
            if previous.get('inputs')==signature and re.fullmatch('[0-9a-f]{64}',old.get('evidence','')):
                try:
                    raw=(LOCAL/'refusal-review/action-evidence'/(old['evidence']+'.json')).read_bytes()
                    if sha(raw)==old['evidence']:
                        value=json.loads(raw)
                        checked_result(task,value)
                except (ValueError,KeyError,OSError):
                    value=None
            if value is None:
                value = execute(task,folder)
                checked_result(task,value)
                via = 'executed'
            else:
                via = 'reused'
            evidence[task]=value
            digest = store(LOCAL/'refusal-review/action-evidence',value)
            report['work'][task]=dict(via=via,evidence=digest)
        if check_inputs(kind,entry,folder)!=signature:
            raise ValueError('Inputs changed during archive review')
        report['inputs']=signature
        if kind=='dispatch':
            for s in requested:
                report['bodies'][s]=dict(status='passed',via=report['work']['dispatch']['via'],
                                         proof_sha256=evidence['dispatch']['full_proof_sha256'])
            report['historical_runs']=evidence['dispatch']['avoidable_compiler_runs']
        else:
            probes=evidence['forecast']['probes']
            report['map_probes']=[dict(probe=p['probe'],missing=p['missing'],required=p['required']) for p in probes]
            r=evidence['calls']['archives'][0]
            for s in requested:
                if s=='Classes.TComponent.FreeNotification':
                    item=dict(status='outside original claim',action='use the expanded fourth-probe workload')
                elif s in r['after']['refused']:
                    item=dict(status='deferred',reason=r['after']['refused'][s],action='establish the unresolved native callee')
                else:
                    item=dict(status='passed',via=report['work']['calls']['via'],archive=r['archive'])
                report['bodies'][s]=item
            report['historical_runs']=[a['run_id'] for a in evidence['calls']['avoidable_compiler_runs']]
            # The earlier forecast grade established the exact DPR repair. Replay
            # confirms its specific missing symbol and removal on probe 2.
            grade=read(SHARED/'map-requirements-results.json')
            if (grade['corrected_dpr_matches_prediction'] and grade['original_error'] in probes[0]['missing']
                    and not probes[1]['missing'] and len(entry['probes'])==4
                    and entry['probes'][0]['run_id'] in grade['avoided_probe_ids']):
                report['historical_runs'].append(entry['probes'][0]['run_id'])
    except (ValueError,KeyError,OSError) as exc:
        report['error']=str(exc)
        report['bodies']={s:dict(status='blocked',reason=str(exc),action='restore or verify the named archive input') for s in requested}
    return report
