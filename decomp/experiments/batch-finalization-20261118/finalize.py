"""Read-only finalization preflight; never writes a publication receipt."""
import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import time
import uuid

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
SCRIPT=HERE.relative_to(ROOT).as_posix()+'/finalize.py'
ROUTES={'iteration126':'decomp/experiments/recovery-iteration-126/runner.py',
        'tooling124':'decomp/experiments/validation-tooling-124/runner.py',
        'process123':'decomp/experiments/validation-process-123/runner.py'}


def require(ok,message):
    if not ok:raise ValueError(message)


def git(root,*args):
    return subprocess.check_output(['git','-c','core.autocrlf=false',*args],cwd=root).decode().strip()


def capture(root,base_ref):
    require(not git(root,'status','--porcelain'), 'Commit inputs first; dirty tree preserved')
    head=git(root,'rev-parse','HEAD');base=git(root,'rev-parse',base_ref)
    git(root,'merge-base','--is-ancestor',base,head)
    return head,base


def unchanged(root,base_ref,head,base):
    require(capture(root,base_ref)==(head,base),'HEAD/base or working tree changed during preflight')


def load(path,name):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    return module


def metadata(root,base):
    sys.path.insert(0,str(root/'tools'))
    import project_manifest
    import recovery
    import recovery_preflight
    from recovery_coordination import Repository
    # Check before calling historical helpers that may materialize a missing file.
    storage=project_manifest.check(root/'decomp/recovered')
    scope=recovery_preflight.preflight(Repository(root),base)
    ledger=recovery.ledger(root,check=True)
    generator=load(root/'decomp/experiments/native-index-integration-20261116/generate.py','_finalization_catalog')
    actual=(root/'decomp/reference/native_index_v2.json').read_bytes()
    require(actual==generator.ENC(generator.generate()),
        'Stale catalog: run native-index-integration-20261116/generate.py, review and commit before retry')
    return dict(passed=True,storage=storage,scope=scope,ledger_status=ledger['status'],
                catalog_sha256=hashlib.sha256(actual).hexdigest(),compiler_invocations=0)


def remove_owned_snapshot(root,archive,work,head):
    require(archive.is_relative_to(root/'.local/finalization') and archive.resolve()==archive,
            'Unsafe archive path')
    marker=json.loads((archive/'owner.json').read_bytes())
    require(marker==dict(head=head,purpose='finalization-preflight',snapshot='snapshot') and
            work==archive/'snapshot' and work.resolve()==work and
            git(work,'rev-parse','HEAD')==head, 'Foreign snapshot; preserved')
    # No force: unexpected files or edits must be preserved for inspection.
    git(root,'worktree','remove',str(work))


def check(root,base_ref,route):
    require(route in ROUTES,'Unsupported checkpoint route')
    head,base=capture(root,base_ref)
    directory=root/'.local/finalization'
    require(directory.resolve()==directory,'Linked finalization directory')
    directory.mkdir(parents=True,exist_ok=True)
    archive=directory/uuid.uuid4().hex;archive.mkdir()
    work=archive/'snapshot'
    stages=[]
    report=dict(schema=1,passed=False,head=head,base=base,checkpoint_route=route,
                source_credit=0,compiler_invocations=0,full_exe_built=False,
                new_proofs_executed=False,publication_receipt=False,stages=stages)
    def command(name,args,cwd):
        start=time.perf_counter()
        with (archive/(name+'.log')).open('wb') as stream:
            result=subprocess.run(args,cwd=cwd,stdout=stream,stderr=subprocess.STDOUT)
        stages.append(dict(stage=name,seconds=time.perf_counter()-start,exit_code=result.returncode))
        require(result.returncode==0,'Finalization refused at '+name+'; retained '+archive.relative_to(root).as_posix())
    start=time.perf_counter()
    try:
        # Fail on stale local metadata before paying for a clean snapshot.
        command('metadata',[sys.executable,str(root/SCRIPT),'metadata','--base',base],root)
        unchanged(root,base_ref,head,base)
        (archive/'owner.json').write_text(json.dumps(dict(head=head,purpose='finalization-preflight',snapshot='snapshot')))
        command('snapshot',['git','-c','core.autocrlf=false','worktree','add','--detach',str(work),head],root)
        command('setup',[sys.executable,'tools/recovery.py','setup','--skip-venv'],work)
        # Even audit-only Process123 validates its compiler storage-path budget.
        # Use a short repository-owned policy directory, not the nested snapshot.
        command('checkpoint-audit',[sys.executable,ROUTES[route],'audit','--base',base,'--head',head,
                                    '--storage',str(root/'.local/f124')],work)
        unchanged(root,base_ref,head,base)
        audit=json.loads((archive/'checkpoint-audit.log').read_bytes())
        require(audit['head']==head and audit['remote_base']==base,'Audit checked another revision')
        report.update(passed=True,new_proof_obligations=audit['new'],
                      protected_digest=audit['protected_digest'],
                      audit_sha256=hashlib.sha256((archive/'checkpoint-audit.log').read_bytes()).hexdigest())
        remove_owned_snapshot(root,archive,work,head)
    except Exception as error:
        report['passed']=False
        report['failure']=str(error)
        raise
    finally:
        report['seconds']=time.perf_counter()-start
        (archive/'result.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    return dict(report,archive=archive.relative_to(root).as_posix())


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',choices=('check','metadata'))
    parser.add_argument('--base',default='origin/main')
    parser.add_argument('--route',choices=sorted(ROUTES),default='iteration126')
    parser.add_argument('--format',choices=('text','json'),default='text')
    args=parser.parse_args()
    try:
        result=metadata(ROOT,args.base) if args.action=='metadata' else check(ROOT,args.base,args.route)
    except (ValueError,OSError,subprocess.CalledProcessError) as error:
        result=dict(passed=False,error=str(error),source_credit=0)
    if args.format=='json' or args.action=='metadata':print(json.dumps(result,indent=2))
    elif result['passed']:
        print(f"READY for checkpoint: {result['head'][:12]}; {len(result['new_proof_obligations'])} fresh proof obligations; "
              f"no compile/full EXE; {result['seconds']:.2f}s; {result['archive']}")
    else:print('REFUSED: '+result['error'])
    return 0 if result['passed'] else 2


if __name__=='__main__':raise SystemExit(main())
