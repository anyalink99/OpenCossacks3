"""Append-compatible v2. The committed v1 checker and evidence are immutable."""
import json,sys,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];EXP=Path(__file__).resolve().parent
V1=ROOT/'decomp/experiments/validation-flow-63'
HEAD='ed76ef672659c43739d638967ce9bf43daf117ca'
sys.path.append(str(V1))
import flow,epoch62

def audit_v1():
    flow.audit_implementation()
    for name in ['proof.json','inputs-sha256.json']:
        rel=(V1/name).relative_to(ROOT).as_posix()
        if (V1/name).read_bytes()!=flow.git('show',HEAD+':'+rel):raise ValueError('Committed v1 evidence changed')

def inputs():
    paths=list(EXP.glob('*.py'))+[EXP/'README.md',V1/'proof.json',V1/'inputs-sha256.json']
    return {p.relative_to(ROOT).as_posix():flow.digest(p)for p in sorted(paths)}

def audit():
    audit_v1()
    if json.loads((EXP/'inputs-sha256.json').read_bytes())!=inputs():raise ValueError('V2 audit inputs changed')

def context():
    original=epoch62.context();audit()
    return dict(original=original,v2_inputs_sha256=flow.digest(EXP/'inputs-sha256.json'),archival_checkpoint=HEAD)

# Preserve the original execute code and globals. The sole replacement extends
# the context with additional immutable v2 audit inputs; it cannot remove v1 pins.
execute=flow.backend.clone(epoch62.execute,dict(epoch62.execute.__globals__,context=context))
assert execute.__code__ is epoch62.execute.__code__
assert epoch62.execute.__globals__['context']is epoch62.context

def pilot_project(pilot,current,original):
    before=json.loads(original);after=json.loads(json.dumps(current))
    a=before.pop('pascal_layers');b=after.pop('pascal_layers')
    if before!=after or b[:len(a)]!=a:raise ValueError('Pilot project prefix changed')
    if pilot['source_project_sha256']!=flow.SHA(original)or pilot['full_EXE_sha256']!=before['original_sha256']:
        raise ValueError('Pilot immutable project identity changed')

def assignments(ledger):
    expected={
        'decomp/experiments/validation-flow-63/proof.json':'decomp/experiments/validation-flow-63-v2/archive_v1.py',
        'decomp/experiments/validation-flow-63-v2/proof.json':'decomp/experiments/validation-flow-63-v2/verify.py'}
    mapping=ledger['experiment_verifiers']
    if any(mapping.get(k)!=v for k,v in expected.items()):raise ValueError('Maintenance verifier assignment changed')
    for report,script in expected.items():
        if {k for k,v in mapping.items()if v==script}!={report}:raise ValueError('New proof hidden behind maintenance verifier')
