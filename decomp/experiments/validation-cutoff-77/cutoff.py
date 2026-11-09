"""Append-only checkpoint76 certificate; old verifiers remain byte-for-byte intact."""
import copy,json,sys,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];EXP=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'decomp/experiments/validation-flow-63-v2'))
import common
flow=common.flow;epoch=common.epoch62
BASE='0e6933da100fef3d6893170033f53860571ba2dd'
REPORT='decomp/experiments/validation-cutoff-77/proof.json'
VERIFY='decomp/experiments/validation-cutoff-77/verify.py'

def inputs():
    return {p.relative_to(ROOT).as_posix():flow.digest(p)for p in sorted([*EXP.glob('*.py'),EXP/'README.md'])}

def audit():
    common.audit()
    if json.loads((EXP/'inputs-sha256.json').read_bytes())!=inputs():raise ValueError('Cutoff77 implementation changed')

def historical():
    return {p:json.loads(flow.git('show',BASE+':'+p))for p in ['decomp/recovered/project.json','recovery/accepted.json']}

def assignments(ledger):
    common.assignments(ledger)
    if ledger['experiment_verifiers'].get(REPORT)!=VERIFY:raise ValueError('Missing cutoff77 assignment')
    if {k for k,v in ledger['experiment_verifiers'].items()if v==VERIFY}!={REPORT}:raise ValueError('New proof hidden behind cutoff77 audit')

def preservation():
    # The original epoch62/53 protection, role checks and implementation audit
    # remain fresh. This layer adds all inputs shipped through checkpoint76.
    prior=epoch.preservation();old=historical()
    project=json.loads((ROOT/'decomp/recovered/project.json').read_bytes())
    ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())
    scripts=epoch.metadata(old['decomp/recovered/project.json'],project,old['recovery/accepted.json'],ledger)
    role=flow.legacy.load(ROOT/'decomp/experiments/save-replay-38/archival_verify.py','_cutoff77_roles')
    old_output,_=role.generated_roles(ROOT,old['decomp/recovered/project.json'])
    new_output,_=role.generated_roles(ROOT,project)
    entries={}
    for row in flow.git('ls-tree','-rz',BASE).split(b'\0'):
        if not row:continue
        meta,name=row.split(b'\t',1);mode,kind,identity=meta.split()
        if mode not in (b'100644',b'100755')or kind!=b'blob':raise ValueError('Unsupported checkpoint Git entry')
        entries[name.decode()]=identity.decode()
    protected={}
    for name,identity in entries.items():
        if name in epoch.EXCEPTIONS:continue
        if old_output(name)!=new_output(name):raise ValueError('Checkpoint input/output role changed')
        if name==role.GENERATED_REPORT:
            if (ROOT/name).read_bytes()!=flow.git('show',BASE+':'+name):role.generated_output(ROOT)
        elif not old_output(name):protected[name]=epoch.blob(ROOT/name,identity)
    frozen={'tools'}
    for name in entries:
        parts=Path(name).parts
        if parts[:2]==('decomp','experiments')and len(parts)>3:frozen.add('/'.join(parts[:3]))
    old_project=old['decomp/recovered/project.json']
    for cfg in [old_project.get('pascal',{})]+old_project['pascal_layers']:
        if not cfg:continue
        for name in [cfg.get('source_directory','pascal'),*cfg.get('unit_directories',[])]:
            if Path(name).is_absolute()or '..'in Path(name).parts:raise ValueError('External checkpoint source')
            frozen.add('decomp/recovered/'+name.replace('\\','/'))
    epoch.additions(ROOT,entries,old_output,frozen)
    return dict(epoch=BASE,tree=flow.git('rev-parse',BASE+'^{tree}').decode().strip(),prior=prior,
                protected_digest=flow.SHA(flow.ENC(protected)),protected_files=len(protected),historical_scripts=scripts)

def context():
    audit()
    return dict(prior=common.context(),cutoff_inputs=flow.digest(EXP/'inputs-sha256.json'),proof=flow.digest(EXP/'proof.json'))

def certificate(value,preserved,runtime):
    scripts=preserved['historical_scripts'];previous=set(preserved['prior']['historical_scripts'])
    if value.get('schema')!=1 or value.get('epoch')!=BASE or value.get('passed')is not True or value.get('complete')is not True:raise ValueError('Partial checkpoint certificate')
    if value.get('preservation')!=preserved or value.get('context')!=runtime:raise ValueError('Certificate context mismatch')
    if value.get('historical_scripts')!=scripts or value.get('historical62')!=sorted(previous):raise ValueError('Historical set mismatch')
    if not value.get('authenticated62_reused')or value.get('ledger_checked')is not True:raise ValueError('Unauthenticated checkpoint parent')
    if value.get('full_EXE_sha256')!=json.loads((ROOT/'decomp/recovered/project.json').read_bytes())['original_sha256']:raise ValueError('Baseline mismatch')
    rows=value.get('fresh_projection',[]);expected=set(scripts)-previous
    if len(rows)!=len(expected)or{q.get('script')for q in rows}!=expected:raise ValueError('Missing/duplicate checkpoint obligation')
    if any(q.get('kind')!='fresh'or q.get('exit_code')!=0 or not q.get('isolated_snapshot')or len(q.get('output_sha256',''))!=64 for q in rows):raise ValueError('Failed/unisolated checkpoint obligation')

def execute(cache,storage,workers=2,certify=False):
    start=time.perf_counter();flow.fixed_image_cached.configure(cache);flow.preflight(storage,workers)
    before=preservation();runtime=context();store=flow.backend.store()
    key=dict(schema=1,preservation=before,context=runtime)
    identity=store.key('history76',key)
    hit=store.read(store.root/'entries/history76'/identity,'history76',identity,key)
    current=flow.legacy.plan();old=set(before['historical_scripts'])
    if not old<=set(current['required']):raise ValueError('Historical obligation removed')
    assignments(json.loads((ROOT/'recovery/accepted.json').read_bytes()))
    source=None;created=False
    if hit is None:
        if not certify:raise RuntimeError('No authenticated checkpoint76; explicit certification required')
        def produce():
            nonlocal source
            source=common.execute(cache,storage,workers,False)
            if not source['passed']or not source['complete']or not source['epoch62_reused']:raise ValueError('Incomplete original execution')
            flow.subprocess.run([sys.executable,'tools/recovery.py','ledger','--check'],cwd=ROOT,check=True,stdout=flow.subprocess.DEVNULL)
            rows=[q for q in source['source_execution']['results']if q['kind']=='fresh'and q['script']in old]
            value=dict(schema=1,epoch=BASE,passed=True,complete=True,preservation=before,context=runtime,
                       historical_scripts=before['historical_scripts'],historical62=before['prior']['historical_scripts'],
                       authenticated62_reused=True,fresh_projection=rows,full_EXE_sha256=source['full_EXE_sha256'],ledger_checked=True)
            certificate(value,before,runtime)
            if preservation()!=before or context()!=runtime:raise ValueError('Checkpoint inputs changed during certification')
            return value,{'certificate.json.bin':flow.ENC(value)}
        value,files,reused=store.get('history76',key,produce);hit=(value,files);created=not reused
    value,files=hit;certificate(value,before,runtime)
    if json.loads(files['certificate.json.bin'])!=value:raise ValueError('Certificate payload mismatch')
    if not created:
        remaining=sorted(set(current['required'])-old)
        if VERIFY not in remaining:raise ValueError('Checkpoint maintenance audit must remain fresh')
        source=flow.run(cache,storage,workers,include=remaining)
        flow.check_results(dict(required=current['required'],historical=before['historical_scripts'],additional_fresh=remaining),
                           [dict(kind='history',epoch=BASE,reused=True)]+[q for q in source['results']if q['kind']=='fresh'])
    if preservation()!=before or context()!=runtime:raise ValueError('Checkpoint source/runtime changed')
    raw=source.get('source_execution',source)
    if not source['passed']or source['head']!=flow.git('rev-parse','HEAD').decode().strip():raise ValueError('HEAD changed/failed')
    return dict(schema=1,passed=True,complete=True,head=source['head'],epoch=BASE,checkpoint_reused=not created,
                checkpoint_certified=created,historical_verifiers=len(old),fresh_obligations=[q['script']for q in raw['results']if q['kind']=='fresh'],
                full_EXE_sha256=source['full_EXE_sha256'],seconds=time.perf_counter()-start,source_execution=source)
