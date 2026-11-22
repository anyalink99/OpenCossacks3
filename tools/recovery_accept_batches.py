"""Run multiple existing --install verifiers, one pack/ledger/preflight, then fresh replays."""
from contextlib import contextmanager
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from time import monotonic

from recovery_scan import atomic_json
from recovery_scan_inputs import BASELINE, ROOT, fingerprint, read

def arguments(parser):
    parser.add_argument('--batch',type=Path,action='append',required=True,
                        help='Experiment with verify.py --install and ordinary fresh verification')
    parser.add_argument('--input',type=Path,action='append',default=[],
                        help='Additional prepared files/directories to take into the isolated clone')
    parser.add_argument('--workspace',type=Path,required=True,help='New private staging clone, or the same completed run')
    parser.add_argument('--base',default='HEAD',help='Local integration base; a historical base is useful for replay')
    parser.add_argument('--apply',action='store_true',help='Fast-forward this checkout to the verified local commit')
    parser.add_argument('--claim',action='append',default=[],help='Owned claim for native work; repeat for jointly covered batches')
    parser.add_argument('--queue',type=Path,help='Compare all fresh bodies to an optional scan or live queue')

def git(root,*args):
    return subprocess.check_output(['git',*map(str,args)],cwd=root).decode('utf-8').strip()

@contextmanager
def exclusive(path):
    # OS lock is released on process exit. The zero-value lock file may remain.
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open('a+b') as f:
        f.seek(0,2)
        if f.tell()==0:
            f.write(b'\0')
            f.flush()
        f.seek(0)
        if os.name=='nt':
            import msvcrt
            msvcrt.locking(f.fileno(),msvcrt.LK_NBLCK,1)
        else:
            import fcntl
            fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        try:
            yield
        finally:
            if os.name=='nt':
                f.seek(0)
                msvcrt.locking(f.fileno(),msvcrt.LK_UNLCK,1)
            else:
                fcntl.flock(f,fcntl.LOCK_UN)

def selected_inputs(batches,inputs):
    all_inputs={}
    for path in [*batches,*inputs]:
        if path.is_absolute() or '..' in path.parts or not path.parts or path.parts[0] not in ('decomp','docs'):
            raise ValueError(f'Expected a repository-relative input under decomp or docs: {path}')
        if len(path.parts)<2 or path in (Path('decomp/recovered'),Path('decomp/experiments')) or 'project-manifest' in path.parts or path.name in ('project.json','project-manifest.json'):
            raise ValueError('Select individual source or experiment directories')
        if not (ROOT/path).resolve().is_relative_to(ROOT):
            raise ValueError(f'Input outside checkout: {path}')
        names=git(ROOT,'ls-files','--cached','--others','--exclude-standard','-z','--',path).split('\0')
        for name in filter(None,names):
            rel=Path(name)
            if any(rel==batch/output for batch in batches for output in ('proof.json','inputs-sha256.json')):
                continue
            f=ROOT/rel
            if not f.is_file() or not f.resolve().is_relative_to(ROOT) or f.is_symlink():
                raise ValueError(f'Missing or linked input: {f}')
            all_inputs[rel.as_posix()]=hashlib.sha256(f.read_bytes()).hexdigest()
    for batch in batches:
        if (batch/'verify.py').as_posix() not in all_inputs:
            raise ValueError(f'Missing verifier: {batch}')
    return all_inputs

def apply_verified(work,base,commit,claims,repo):
    from project_manifest import ensure
    if git(ROOT,'rev-parse','HEAD')==commit:
        ensure(ROOT/'decomp/recovered')
        return
    if git(ROOT,'rev-parse','HEAD')!=base:
        raise ValueError('Local HEAD moved; keep the verified commit and integrate against the new base')
    if not claims:
        raise ValueError('Applying new source requires the owning VA claim(s)')
    coverage=[]
    for identity in claims:
        row,remote,_=repo.current(identity,check_reuse=False)
        if subprocess.run(['git','merge-base','--is-ancestor',remote,base],cwd=ROOT).returncode:
            raise ValueError('Updated remote base needs integration before local acceptance')
        coverage.extend((a,b) for item in row['targets'] for a,b in item['ranges'])
    ensure(ROOT/'decomp/recovered')
    old={f['va'] for f in json.loads(git(ROOT,'show',base+':recovery/accepted.json'))['functions']}
    for f in read(work/'recovery/accepted.json')['functions']:
        if f['va'] not in old and not all(any(lo<=a and b<=hi for lo,hi in coverage) for a,b in f['ranges']):
            raise ValueError(f'Unclaimed interval at {f["va"]:08x}')
    git(ROOT,'fetch','--no-tags',work,commit)
    from recovery_batch_merge import integrate
    integrate(ROOT,work,base,commit)
    ensure(ROOT/'decomp/recovered')

def check_queue(queue,rows):
    if queue is not None:
        for row in rows:
            if queue.get(row['va'])!=(row['size'],row['native_sha256']):
                raise ValueError(f'Fresh result absent or different in the supplied queue: {row["va"]:08x}')


def run(args,repo):
    from recovery_batch_targets import producer_targets, normalize
    from recovery_coordination import Refusal
    if len(set(args.batch))!=len(args.batch):
        raise ValueError('Duplicate batch')
    base=git(ROOT,'rev-parse','--verify','--end-of-options',args.base+'^{commit}')
    work=args.workspace.resolve()
    if work==ROOT or ROOT.is_relative_to(work) or (work.is_relative_to(ROOT) and not work.is_relative_to(ROOT/'.local')):
        raise ValueError('Use a dedicated staging directory outside the checkout or under .local')
    inputs=selected_inputs(args.batch,args.input)
    claims = args.claim or ([os.environ['C3_RECOVERY_CLAIM']] if 'C3_RECOVERY_CLAIM' in os.environ else [])
    # Bind the admission to the inputs that will be copied and hash-checked below.
    targets = normalize(row for batch in args.batch
                        for row in producer_targets(repo,[str(batch/'verify.py'),'--install'],input_hashes=inputs))
    planned = {row['va']:row['ranges'] for row in targets}
    repo.admit(claims,targets)
    queue=None
    if args.queue:
        doc=read(args.queue)
        if doc['baseline']!=BASELINE:
            raise ValueError('Queue belongs to another native image')
        ready=doc.get('queue',doc)['ready']
        queue={row['va']:(row['size'],row['proof']['native_sha256']) for row in ready}
    key=fingerprint(dict(base=base,inputs=inputs,batches=[p.as_posix() for p in args.batch],
                         implementation=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()))
    receipt=work/'.local/group-accept.json'
    with exclusive(work.parent/(work.name+'.accept.lock')):
        if receipt.exists():
            previous=read(receipt)
            if previous['inputs']!=key or git(work,'rev-parse','HEAD')!=previous['commit'] or git(work,'status','--porcelain'):
                raise ValueError('Staging clone has different inputs or local changes; choose a new workspace')
            if queue is not None:
                for batch in args.batch:
                    check_queue(queue,read(work/batch/'proof.json')['functions'])
            result=previous
        else:
            if work.exists():
                raise ValueError('An unfinished or unrelated workspace is preserved here; choose a new workspace')
            started=monotonic()
            timings=[]
            def step(stage,argv):
                then=monotonic()
                subprocess.run(argv,cwd=work,check=True)
                timings.append(dict(stage=stage,seconds=round(monotonic()-then,3)))
            git(ROOT,'clone','--local','--no-checkout',ROOT,work)
            git(work,'-c','core.longpaths=true','switch','-c','work/niotid/batch-'+key[:12],base)
            for name in inputs:
                source,target=ROOT/name,work/name
                if not target.resolve().is_relative_to(work):
                    raise ValueError('Staged input escaped clone')
                target.parent.mkdir(parents=True,exist_ok=True)
                raw=source.read_bytes()
                if hashlib.sha256(raw).hexdigest()!=inputs[name]:
                    raise ValueError('Prepared input changed: '+name)
                if target.is_file() and target.read_bytes()!=raw:
                    raise ValueError('Prepared input would replace an existing file in the base: '+name)
                if not target.is_file():
                    target.write_bytes(raw)
            python=[sys.executable,'-B']
            recovery=python+['tools/recovery.py']
            step('setup',recovery+['setup','--skip-venv'])
            for batch in args.batch:
                step('install '+batch.name,python+[str(batch/'verify.py'),'--install'])
            step('pack',python+['tools/project_manifest.py','pack'])
            command=recovery+['ledger']
            new_vas=set()
            for batch in args.batch:
                report=(batch/'proof.json').as_posix()
                verifier=(batch/'verify.py').as_posix()
                rows=read(work/report)['functions']
                if not rows or any(not f.get('status','').endswith('_exact') for f in rows):
                    raise ValueError('Expected a nonempty exact-source report: '+report)
                check_queue(queue,rows)
                for f in rows:
                    if f['va'] in new_vas:
                        raise ValueError(f'Duplicate ready VA {f["va"]:08x}')
                    new_vas.add(f['va'])
                command.extend(['--experiment',report,'--experiment-verifier',report+'='+verifier])
            step('ledger',command)
            step('preflight',recovery+['preflight','--base',base])
            for batch in args.batch:
                step('fresh replay '+batch.name,python+[str(batch/'verify.py')])
            old=json.loads(git(work,'show',base+':recovery/accepted.json'))
            ledger=read(work/'recovery/accepted.json')
            delta={f['va'] for f in ledger['functions']}-{f['va'] for f in old['functions']}
            if delta!=new_vas:
                raise ValueError('Batch reports do not exactly cover the new ledger entries')
            for row in ledger['functions']:
                if row['va'] in delta and not all(any(a<=lo and hi<=b for a,b in planned.get(row['va'],[]))
                                                 for lo,hi in row['ranges']):
                    raise Refusal('undeclared_result', f"Verifier produced bytes outside its batch at {row['va']:08X}")
            # Only the declared inputs, producer outputs and canonical accounting enter the commit.
            files=[*inputs,'decomp/recovered/project-manifest.json','decomp/recovered/project-manifest','recovery/accepted.json']
            for batch in args.batch:
                files.append((batch/'proof.json').as_posix())
                pins=batch/'inputs-sha256.json'
                if (work/pins).exists():
                    files.append(pins.as_posix())
            pathspec=work/'.local/batch-paths'
            pathspec.write_bytes(b'\0'.join(n.encode('utf-8') for n in files)+b'\0')
            git(work,'add','--pathspec-from-file='+str(pathspec),'--pathspec-file-nul')
            if git(work,'diff','--name-only') or git(work,'ls-files','--others','--exclude-standard'):
                raise ValueError('Unexpected verifier outputs remain outside the batch commit')
            git(work,'commit','-m','Accept verified Pascal batches: '+', '.join(b.name for b in args.batch))
            commit=git(work,'rev-parse','HEAD')
            result=dict(inputs=key,base=base,commit=commit,bodies=len(delta),
                        unique_bytes=ledger['source']['full_proved_bytes']-old['source']['full_proved_bytes'],
                        timings=timings,elapsed_s=round(monotonic()-started,3))
            atomic_json(receipt,result)
        if args.apply:
            with exclusive(ROOT/'.local/group-apply.lock'):
                apply_verified(work,base,result['commit'],claims,repo)
    print(json.dumps(result,indent=2))
    return 0
