"""Fresh flow63 regressions and immutable input/old-checker preservation audit."""
import hashlib,json,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
import checks,flow
ROOT=flow.ROOT;EXP=flow.EXP

def inputs():
    paths=list(EXP.glob('*.py'))+[EXP/'adapters.json',EXP/'resources.json',EXP/'README.md',ROOT/'RECOVERY_WORKFLOW.md',ROOT/'tools/recovery_flow.py',ROOT/'tools/recovery_task.py']
    return {p.relative_to(ROOT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest()for p in sorted(paths)}

def produce():
    result=checks.run()
    changed=subprocess.check_output(['git','diff','--name-only',flow.BASE,'HEAD'],cwd=ROOT,text=True).splitlines()
    exceptions={'README.md','decomp/README.md','recovery/accepted.json'}
    for name in changed:
        if name in exceptions:continue
        if subprocess.run(['git','cat-file','-e',flow.BASE+':'+name],cwd=ROOT,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode==0:
            raise ValueError('Existing checker/source/evidence changed: '+name)
    for script in json.loads((EXP/'adapters.json').read_bytes()):flow.audit_adapter(script)
    ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())
    return dict(schema=1,module='validation-flow-63',functions=[],pins={k:ledger[k]for k in ['binary_sha256','index_sha256']},
                regressions=result,original_checker_base=flow.BASE,original_checkers_preserved=True,
                audited_edit_adapters=6,independent_snapshots=True,maximum_workers=2,new_historical_epoch=False,
                scope='Operational scheduling, explicit workspace service adapters, owned temporary snapshot lifecycle and bounded recovery workflow. All source/MAP/CFG/SEH/relocation and edited-EXE verifiers remain mandatory. No source coverage credit, environment capture or epoch promotion.')

def main():
    freeze=sys.argv[1:]==['--freeze']
    if sys.argv[1:]not in [[],['--freeze']]:raise ValueError('Unknown arguments')
    if not freeze and json.loads((EXP/'inputs-sha256.json').read_bytes())!=inputs():raise ValueError('Flow63 inputs changed')
    result=produce()
    if freeze:
        if (EXP/'proof.json').exists():raise ValueError('Frozen evidence already exists')
        (EXP/'proof.json').write_bytes(flow.ENC(result));(EXP/'inputs-sha256.json').write_bytes(flow.ENC(inputs()))
    elif json.loads((EXP/'proof.json').read_bytes())!=result:raise ValueError('Flow63 frozen proof differs')
    print(json.dumps(dict(passed=True,tests=result['regressions']['tests'],coverage_credit=0)))

if __name__=='__main__':main()
