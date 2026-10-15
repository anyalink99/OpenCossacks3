"""Persistent batch orchestration; no game control and no unbounded retries."""
import argparse
import json
from pathlib import Path
import time
import uuid

from address_link import sha
from batch_recovery import checkpoint, job_lock, run_batch
from behavior_batch import run as behavior
from fixed_image import ROOT, build_project, inside, pascal_sets
from library_batch import run as libraries
from primitive_recovery import run as primitives


def inputs(project, index, session, binary, workbench, worker, limit):
    manifest=json.loads((project/'project.json').read_text(encoding='utf-8'))
    dependencies={}
    for settings in pascal_sets(manifest):
        for source in settings['sources']:
            if sha(inside(project,source['path']).read_bytes())!=source['sha256']:
                raise ValueError('Pinned pipeline source changed: '+source['path'])
        rows=[{'path':settings['compiler'],'sha256':settings['compiler_sha256']}]
        rows+=settings['libraries']+settings.get('compiler_support',[])
        for row in rows:
            path=Path(row['path']) if Path(row['path']).is_absolute() else inside(project,row['path'])
            if path in dependencies and dependencies[path]!=row['sha256']:
                raise ValueError('Conflicting dependency pins')
            dependencies[path]=row['sha256']
    dependencies[project/'tools/nasm.exe']=manifest['nasm_sha256']
    for chunk in manifest['chunks']:
        dependencies[inside(project,chunk['source'])]=chunk['source_sha256']
    for path,expected in dependencies.items():
        if sha(path.read_bytes())!=expected:
            raise ValueError('Pipeline dependency/assembly changed: '+str(path))
    paths=[index,session,binary,workbench,worker]
    paths+=list((ROOT/'toolchain/c3').glob('*.py'))
    return sha(json.dumps({'files':{str(p):sha(p.read_bytes()) for p in paths},
        'base_sources':manifest['pascal']['sources'],'limit':limit},sort_keys=True).encode())


def execute_step(state,name,operation,path,journal):
    """A completed step is immutable; a failure gets at most one retry/run."""
    row=state['steps'].get(name,{})
    if row.get('status')=='complete':
        print('Reuse completed step: '+name,flush=True)
        return row
    row={'status':'running','attempts':row.get('attempts',0)+1,'started_unix':time.time()}
    state['steps'][name]=row
    checkpoint(path,state)
    print('Run step: '+name,flush=True)
    try:
        row['result']=operation()
        row['status']='complete'
    except (ValueError,RuntimeError,OSError) as error:
        row.update(status='failed',error=str(error))
    row['finished_unix']=time.time()
    state['expected_manifest_sha256']=sha((path.parent.parent/'project.json').read_bytes())
    checkpoint(path,state)
    with journal.open('a',encoding='utf-8') as stream:
        stream.write(json.dumps({'job':state['job'],'step':name,**row},ensure_ascii=False)+'\n')
    if row['status']=='failed':
        raise RuntimeError('Pipeline step '+name+' failed: '+row['error'])
    return row


def run(project,index,session,binary,workbench,worker,limit=1000,new_job=False):
    (project/'build').mkdir(exist_ok=True)
    with job_lock(project,'pipeline.lock'):
        path=project/'build/pipeline-state.json'
        journal=project/'build/pipeline-events.jsonl'
        key=inputs(project,index,session,binary,workbench,worker,limit)
        previous=json.loads(path.read_text(encoding='utf-8')) if path.exists() else {}
        reuse=(previous.get('input_key')==key and not new_job and
            previous.get('expected_manifest_sha256')==sha((project/'project.json').read_bytes()))
        state=previous if reuse else {
            'schema':1,'job':uuid.uuid4().hex,'input_key':key,'steps':{},'started_unix':time.time()}
        step=lambda name,operation:execute_step(state,name,operation,path,journal)
        step('address-link',lambda:run_batch(project,session,index,binary,workbench)['summary'])
        def generate():
            # An interrupted compile may leave immutable generated sources.
            # Use a new attempt directory rather than overwrite possible edits.
            attempt=state['steps']['generate']['attempts']
            layer='auto-'+state['job'][:10]+'-'+str(attempt)
            try:
                report=primitives(project,binary,index,limit,0x4b0000,layer)
                return {'layer':report.get('layer',layer),'cached_failures':report.get('cached_failures',0),
                        **{k:report[k] for k in ('candidates','accepted_bodies','accepted_native_bytes','blocked_reasons')}}
            except ValueError as error:
                if str(error)!='No complete native primitive candidates found':
                    raise
                return {'status':'exhausted_current_templates','layer':None,'accepted_bodies':0}
        step('generate',generate)
        step('stock-libraries',lambda:{k:v for k,v in libraries(project,binary,index,session,workbench,
            retry=(project/'pascal-stock-rtl').exists()).items() if k not in ('accepted','blocked')})
        manifest=json.loads((project/'project.json').read_text(encoding='utf-8'))
        for settings in pascal_sets(manifest):
            directory=settings.get('source_directory','pascal')
            if not directory.startswith('pascal-primitives') and not directory.startswith('pascal-auto-'):
                continue
            layer=directory[len('pascal-'):]
            def test(layer=layer):
                report=behavior(project,layer,binary,worker)
                # A behavior-only failure in an unaccepted candidate is expected.
                # An installed exact body's counterexample fails the pipeline.
                current=json.loads((project/'project.json').read_text(encoding='utf-8'))
                accepted={r['va'] for s in pascal_sets(current)
                    if s.get('source_directory')=='pascal-'+layer for r in s['functions']}
                bad=[r['va'] for r in report['results'] if not r['equal'] and r['va'] in accepted]
                if bad:
                    raise RuntimeError('Accepted bodies failed behavior tests: '+str(bad))
                return {k:v for k,v in report.items() if k not in ('results','excluded')}
            step('behavior-'+layer,test)
        completed=state['steps'].get('whole-image-build',{})
        image=project/'build/cossacks.exe'
        if (completed.get('status')=='complete' and
                (not image.exists() or sha(image.read_bytes())!=completed['result']['sha256'])):
            completed['status']='invalidated_output'
        step('whole-image-build',lambda:build_project(project,project/'tools/nasm.exe'))
        state.update(status='complete',finished_unix=time.time(),
            claim='Current supported template/DCU batches complete, NOT all game source recovered')
        checkpoint(path,state)
        print('Pipeline job complete: '+str(path),flush=True)
        return state


def main(args=None):
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'.local/automation')
    parser.add_argument('--index',type=Path,default=ROOT/'reference/native_ranges.json')
    parser.add_argument('--session',type=Path,default=ROOT/'.local/match/session.json')
    parser.add_argument('--binary',type=Path,default=ROOT/'game/cossacks.exe')
    parser.add_argument('--workbench',type=Path,default=ROOT/'.local/build/project/Cossacks.exe')
    parser.add_argument('--worker',type=Path,default=ROOT/'.local/behavior-worker/behavior_worker.exe')
    parser.add_argument('--limit',type=int,default=1000)
    parser.add_argument('--new-job',action='store_true')
    opts=parser.parse_args(args)
    if not 1<=opts.limit<=5000:
        parser.error('--limit 1..5000 required')
    run(opts.project.resolve(),opts.index.resolve(),opts.session.resolve(),opts.binary.resolve(),
        opts.workbench.resolve(),opts.worker.resolve(),opts.limit,opts.new_job)


if __name__=='__main__':
    main()
