"""Run the original family verifiers in a child that cannot start any process."""
import json
from pathlib import Path
import re
import sys
from refusal_state import store

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'shared-batch-proof-20261118'))
import retry
import run as shared


def check(request):
    shared.require(re.fullmatch('[0-9a-f]{32}',request['run']) and re.fullmatch('[0-9a-f]{64}',request['receipt']),
                   'Invalid saved carrier identifier')
    directory = shared.ROOT/'.local/shared-batch-proof'/request['run']
    digest = request['receipt']
    folder = shared.ROOT/'.local/refusal-review/strict'
    receipt = shared.read(retry.checked_file(directory/'run.json',digest))
    spec = shared.read(shared.RECIPE)
    oracles = shared.check_pins(spec)
    ctx,final_check,_ = retry.source_context(directory,receipt,digest,spec,oracles,{})
    from evidence import resolve, v
    # Previous bodies are reusable only under the same authenticated recipe,
    # runner and saved compilation/proof context, with current ownership.
    inputs = dict(receipt=digest,worker=shared.digest(Path(__file__)),retry=shared.digest(Path(retry.__file__)),
                  preparation=shared.digest(shared.HERE/'retry_inputs.py'))
    prior = {}
    resume = request.get('resume')
    if resume:
        shared.require(re.fullmatch('[a-f0-9]{64}',resume),'Invalid resume digest')
        previous = shared.read(retry.checked_file(folder/(resume+'.json'),resume))
        if previous['inputs']==inputs:
            prior = previous['bodies']
    scenario = request.get('scenario')
    summary = retry.check_previous(directory,scenario,receipt,oracles) if scenario else None
    bodies = {}
    attempted = []
    for family in spec['families']:
        selected = [r for r in request['cases'] if r['symbol'] in family['profiles']]
        if not selected:
            continue
        unit = family['unit']
        materials = None
        for c in selected:
            name = c['symbol']
            oracle, = [f for f in oracles[unit]['functions'] if f['symbol']==name]
            partial = dict(stage='candidate identity')
            try:
                shared.require((oracle['va'],oracle['compiled_va'],oracle['size'])==
                               (c['va'],c['entry'],c['size']),'Caller differs from supported proof')
                origin = None
                ref = prior.get(name,{})
                if ref.get('status')=='passed':
                    proof_hash = ref['proof_sha256']
                    saved = shared.read(retry.checked_file(folder/(proof_hash+'.json'),proof_hash))
                    shared.require(saved==oracle,'Previous proof differs from the pinned oracle')
                    origin = 'resume'
                elif summary and summary['bodies'][name]['status']=='passed':
                    origin = 'producer scenario'
                if origin:
                    shared.ownership(ctx,family,oracle,v)
                    row = oracle
                else:
                    attempted.append(name)
                    partial['stage'] = 'independent family witnesses'
                    if materials is None:
                        materials = resolve(ctx,unit,oracles[unit])
                    row = shared.verify_body(ctx,family,name,family['profiles'][name],*materials,oracle,partial)
                bodies[name] = dict(status='passed',via=origin or 'strict replay',size=row['size'],
                                    proof_sha256=store(folder,row))
            except (ValueError,KeyError,AssertionError,OSError) as exc:
                bodies[name] = dict(status='failed',stage=partial['stage'],reason=str(exc) or type(exc).__name__)
    if scenario:
        retry.check_previous(directory,scenario,receipt,oracles)
    retry.checked_file(directory/'run.json',digest)
    shared.check_pins(spec)
    final_check()
    shared.require(set(bodies)=={r['symbol'] for r in request['cases']},'Unaccounted strict body')
    passed = sum(r['status']=='passed' for r in bodies.values())
    state = dict(inputs=inputs,bodies={**prior,**bodies})
    return dict(status='passed' if passed==len(bodies) else 'partial' if passed else 'failed',
                state_sha256=store(folder,state),bodies=bodies,verified_now=attempted,compiler_launches=0)


if __name__=='__main__':
    def guard(event,_):
        if event in ('subprocess.Popen','os.system','os.spawn','os.posix_spawn'):
            raise RuntimeError('Child process forbidden during strict replay')
    sys.addaudithook(guard)
    try:
        result = check(json.load(sys.stdin))
    except (ValueError,KeyError,OSError,AssertionError) as error:
        reason = str(error) or type(error).__name__
        build = any(k in reason for k in ('source trees differ','Pinned carrier source changed','compiler_tree_sha256',
                    'compiler_environment_sha256','copied_inputs','working_directory','settings'))
        result = dict(status='context changed',reason=reason,action='restore the producer build context or rebuild the affected carrier'
                      if build else 'restore authenticated inputs or update the proof context',compiler_launches=0)
    print(json.dumps(result))
