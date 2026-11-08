"""Fresh flow63 regressions and immutable input/old-checker preservation audit."""
import hashlib,json,subprocess,sys
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
import checks,flow,epoch62
ROOT=flow.ROOT;EXP=flow.EXP

def inputs():
    paths=list(EXP.glob('*.py'))+[EXP/'adapters.json',EXP/'resources.json',EXP/'README.md',EXP/'pilot.json',ROOT/'RECOVERY_WORKFLOW.md',ROOT/'tools/recovery_flow.py',ROOT/'tools/recovery_task.py',ROOT/'tools/recovery_epoch.py']
    return {p.relative_to(ROOT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest()for p in sorted(paths)}

def produce():
    result=checks.run()
    config=ROOT/'.local/recovery-config.json'
    settings=json.loads(config.read_bytes())if config.exists()else{}
    flow.fixed_image_cached.configure(settings.get('validation_cache')or ROOT/'.local/flow63-audit-cache')
    changed=subprocess.check_output(['git','diff','--name-only',flow.BASE,'HEAD'],cwd=ROOT,text=True).splitlines()
    exceptions={'README.md','decomp/README.md','recovery/accepted.json'}
    for name in changed:
        if name in exceptions:continue
        if subprocess.run(['git','cat-file','-e',flow.BASE+':'+name],cwd=ROOT,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode==0:
            raise ValueError('Existing checker/source/evidence changed: '+name)
    for script in json.loads((EXP/'adapters.json').read_bytes()):flow.audit_adapter(script)
    ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())
    pilot=json.loads((EXP/'pilot.json').read_bytes())
    manifest=ROOT/'decomp/recovered/project.json'
    if not pilot['passed']or pilot['complete']or pilot['snapshots_remaining']or not pilot['history_reused']:
        raise ValueError('Incomplete pilot evidence')
    if pilot['flow_sha256']!=flow.digest(EXP/'flow.py')or pilot['runner_sha256']!=flow.digest(ROOT/'tools/recovery_flow.py')or pilot['source_project_sha256']!=flow.digest(manifest):
        raise ValueError('Pilot implementation/project changed')
    if pilot['full_EXE_sha256']!=json.loads(manifest.read_bytes())['original_sha256']or len(pilot['scripts'])!=2 or pilot['concurrency_overlap_lower_bound_seconds']<=0:
        raise ValueError('Pilot baseline/concurrency evidence missing')
    if len({row['workspace_identity']for row in pilot['scripts']})!=2:raise ValueError('Pilot workspaces not isolated')
    for row in pilot['scripts']:
        if flow.audit_adapter(row['script'])is None or not row['original_run_code_unchanged']:raise ValueError('Unaudited pilot')
        frozen=json.loads((ROOT/Path(row['script']).parent/'edit-demo.json').read_bytes())
        if row['proof_sha256']!=flow.SHA(flow.ENC(frozen)):raise ValueError('Pilot frozen comparison changed')
    preservation=epoch62.preservation()
    return dict(schema=1,module='validation-flow-63',functions=[],pins={k:ledger[k]for k in ['binary_sha256','index_sha256']},
                regressions=result,original_checker_base=flow.BASE,original_checkers_preserved=True,
                audited_edit_adapters=6,independent_snapshots=True,maximum_workers=2,opt_in_epoch62_audited=True,
                epoch62_preservation=preservation,
                pilot=pilot,
                scope='Operational scheduling, explicit workspace services, owned snapshots and bounded workflow. Separate opt-in epoch62 audit: explicit complete fresh certification, authenticated prefix/runtime reuse; all new obligations remain fresh. Original53 checks preserved. No source credit or environment data in Git.')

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
