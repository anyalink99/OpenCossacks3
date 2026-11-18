"""Verify the installed Forms and Graphics bodies with one fresh carrier per run."""
import argparse
from dataclasses import dataclass
from hashlib import sha256
import json
from pathlib import Path
import re
import shutil
import sys
from time import perf_counter
from uuid import uuid4

if not __debug__:
    raise RuntimeError('The strict checkers require assertions')
HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
RECIPE = HERE/'batch.json'
sys.path.insert(0, str(ROOT/'tools'))
from recovery_attempt import record_failure


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def save(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    pending = path.with_suffix('.tmp')
    pending.write_bytes((json.dumps(data, indent=2, sort_keys=True)+'\n').encode())
    pending.replace(path)


def check_pins(spec):
    """Verify the frozen checker/source inventories before loading either producer."""
    pins = {}
    oracles = {}
    for family in spec['families']:
        directory = HERE.parent/family['module']
        inventory = directory/'inputs-sha256.json'
        report = directory/'proof.json'
        require(digest(inventory) == family['inventory_sha256'], 'Inventory changed: '+str(inventory))
        require(digest(report) == family['proof_sha256'], 'Frozen proof changed: '+str(report))
        oracles[family['unit']] = read(report)
        for name, value in read(inventory).items():
            require(pins.setdefault(name, value) == value, 'Conflicting pin: '+name)
    for name, value in pins.items():
        require(digest(D/name) == value, 'Historical input changed: '+name)
    return oracles


@dataclass
class Context:
    built: object
    native: object
    index: dict
    manifest: dict
    folder: Path
    entries: list
    bounds: dict
    boundaries: list
    ledger: dict


def installed_inputs(recipe, oracles):
    from evidence import v
    from project_manifest import load
    native, index, manifest, pins = v.s.base.p.inputs()
    require(load(D/'recovered') == manifest, 'Expanded project differs from installed manifest')
    pins = {k:h for k,h in pins.items() if k != 'manifest_sha256'}
    [seed] = [l for l in manifest['pascal_layers'] if l.get('module') == recipe['carrier']]
    sources = {r['path']:r['sha256'] for r in seed['sources']}
    def carrier_config(layer):
        return {k:value for k,value in layer.items() if k not in {'module','claim','functions'}}
    for family in recipe['families']:
        [layer] = [l for l in manifest['pascal_layers'] if l.get('module') == family['module']]
        require(carrier_config(layer) == carrier_config(seed), 'Installed carrier configuration changed')
        require(sorted(f['map_symbol'] for f in layer['functions']) == sorted(family['profiles']),
                'Installed symbol set differs: '+family['module'])
    for unit, oracle in oracles.items():
        require(oracle['pins'] == pins and oracle['sources'] == sources, 'Carrier inputs differ: '+unit)
    return native, index, manifest, pins, sources


def context_from_artifacts(directory, built, native, index, manifest, units):
    from evidence import forms, v
    folder = directory/v.UNIT
    text = (folder/'build'/(v.ENTRY+'.map')).read_text()
    entries = v.s.base.b.b.b.map_entries(text, built)
    bounds = {u:v.code_symbols(text, built, u, allow_methods=True) for u in units}
    return Context(built, native, index, manifest, folder, entries, bounds,
                   read(forms.FROZEN)['native_boundaries'], read(ROOT/'recovery/accepted.json'))


def prepare(directory, recipe, oracles, run):
    from evidence import v
    from carrier_context import compilation_context
    native, index, manifest, pins, sources = installed_inputs(recipe, oracles)
    folder = directory/v.UNIT
    shutil.copytree(D/'recovered'/v.UNIT, folder, ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
    settings = v.settings(manifest)
    run['compilation_context'] = compilation_context(directory, settings, sources)
    compiler = (directory/Path(settings['compiler'])).resolve()
    require(digest(compiler) == settings['compiler_sha256'], 'Compiler pin changed')
    def audit(event, args):
        if event != 'subprocess.Popen':
            return
        executable, command, cwd, _ = args
        if executable is None:
            # Windows Popen passes lpApplicationName=NULL and a quoted command line.
            first = re.match(r'^\s*(?:"([^"]+)"|(\S+))', command)
            executable = first[1] or first[2]
        if Path(executable).name.lower() == compiler.name.lower():
            require(Path(executable).resolve() == compiler, 'Unexpected compiler executable')
            run['compiler_launches'].append(dict(executable=str(compiler), sha256=settings['compiler_sha256'],
                                                 arguments=command, cwd=str(cwd)))
            save(directory/'run.json', run)
    sys.addaudithook(audit)
    started = perf_counter()
    built = v.base.carrier_compile.compile_carrier(directory, settings)
    run['compiler_seconds'] = perf_counter()-started
    require(len(run['compiler_launches']) == 1, 'Expected one real Delphi process')
    build = folder/'build'
    files = [build/(v.ENTRY+'.dll'), build/(v.ENTRY+'.map'), build/'compiler.log']
    for unit in oracles:
        dcu = folder/(unit+'.dcu')
        require(dcu.stat().st_size > 1024, 'Missing fresh unit: '+unit)
        files.append(dcu)
    run['artifacts'] = {p.relative_to(directory).as_posix():digest(p) for p in files}
    run['pins'] = pins
    save(directory/'run.json', run)
    require(compilation_context(directory, settings, sources)==run['compilation_context'], 'Compilation context changed during build')
    return context_from_artifacts(directory, built, native, index, manifest, oracles)


def ownership(ctx, family, row, v):
    lo, hi = row['va'], row['va']+row['size']
    overlapping = [f for f in ctx.ledger['functions'] if any(a<hi and lo<b for a,b in f['ranges'])]
    require(len(overlapping) == 1 and overlapping[0]['ranges'] == [[lo,hi]]
            and overlapping[0]['va'] == lo, 'Ledger ownership differs')
    module = family['module']
    require('decomp/experiments/'+module+'/proof.json' in overlapping[0]['proof_sources'], 'Wrong ledger proof')
    layers = [ctx.manifest['pascal'],*ctx.manifest['pascal_layers']]
    installed = [(l.get('module'),f) for l in layers for f in l.get('functions',[])
                 if f['va']<hi and lo<f['va']+f['size']]
    expected = dict(unit=family['unit'], name=row['name'], map_symbol=row['symbol'], va=lo,
                    size=hi-lo, indexed_bytes=hi-lo, instructions=len(row['instruction_sizes']),
                    baseline_sha256=row['native_sha256'], link_proof=v.proof(row),
                    file_offset=ctx.native.get_offset_from_rva(lo-ctx.manifest['image_base']))
    require(installed == [(module,expected)], 'Installed body or link proof differs')


def verify_body(ctx, family, symbol, profile, bindings, spans, oracle, partial):
    from evidence import forms, graphics, v
    partial['stage'] = 'bounds'
    ca = forms.map_va(ctx.entries, symbol, 1)
    va = graphics.native_symbol(symbol)
    partial.update(va=va, compiled_va=ca)
    [chunk] = ctx.index['ranges'][str(va)]['chunks']
    require(chunk['start']==va and not any(c['start']<chunk['end'] and c['end']>va
            for k,r in ctx.index['ranges'].items() if int(k)!=va for c in r['chunks']), 'Native extent conflict')
    upper = ctx.bounds[family['unit']][ca]['upper_bound']
    if profile == 'ordinary':
        code, graph = v.s.managed.bounded(ctx.built, ca, upper, 0)
        partial.update(code=code, graph=graph)
        raw, ng = v.s.managed.bounded(ctx.native, va, chunk['end'], 0)
    elif profile == 'constructor':
        helpers = tuple(forms.map_va(ctx.entries,n,1) for n in ('System.@ClassCreate','System.@AfterConstruction'))
        code, graph = v.ctor.constructor_body(ctx.built,ca,upper,helpers)
        partial.update(code=code, graph=graph)
        raw, ng = v.ctor.constructor_body(ctx.native,va,chunk['end'],tuple(bindings[h] for h in helpers))
    else:
        raise ValueError('Unsupported body profile: '+profile)
    partial.update(native=raw, native_graph=ng)
    require(len(raw)==chunk['end']-va, 'Incomplete native extent')
    partial['stage'] = 'link'
    patches = v.prove_body(code,ca,ctx.built,raw,va,ctx.native,bindings,spans=spans)
    row = dict(symbol=symbol, map_symbol=symbol, name=symbol.partition('.')[2], va=va, compiled_va=ca,
               size=len(raw), indexed_bytes=len(raw), outside_index_bytes=0, native_chunks=[chunk],
               graph=graph, native_graph=ng, code=code.hex(), native=raw.hex(), compiled_sha256=v.sha(code),
               native_sha256=v.sha(raw), patches=patches, compiled_finally_handlers=[],
               instruction_sizes=[i.size for i in v.decode(code,ca)], profile=profile, status='full_pascal_exact')
    partial['stage'] = 'replay'
    require(v.replay_link(code,ca,ctx.built,va,v.proof(row)) == raw, 'Replay differs from native bytes')
    partial['stage'] = 'frozen-equivalence'
    require(row == oracle, 'Body differs from frozen report: '+symbol)
    partial['stage'] = 'installed-ownership'
    ownership(ctx,family,row,v)
    return row


def failure(folder, symbol, exc, partial, ctx, pins):
    stage = partial.pop('stage')
    path = folder/(symbol+'.failure.json')
    record_failure(path, symbol=symbol, error=exc, pins=pins, **partial)
    result = dict(status='failed', stage=stage, error=str(exc) or type(exc).__name__,
                  evidence=path.name, sha256=digest(path), reason=getattr(exc,'reason',type(exc).__name__))
    match = re.search(r'unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+)',str(exc))
    if match and 'code' in partial:
        from address_link import address_fields, decode
        target = int(match[1],16)
        ca = partial['compiled_va']
        fields = address_fields(decode(partial['code'],ca),ca,ctx.built)
        result.update(compiled_target=target, native_target=int(match[2],16),
                      operand_offsets=[f.offset for f in fields if f.target==target],
                      map_symbols=sorted({e['symbol'] for e in ctx.entries if e['address']==target}))
    return result


def scenario(directory, ctx, recipe, oracles, materials, run, name, fault):
    folder = directory/name
    folder.mkdir()
    result = dict(status='running', passed=0, failed=0, proved_bytes=0, bodies={})
    save(folder/'summary.json',result)
    for family in recipe['families']:
        unit = family['unit']
        base, spans, error = materials[unit]
        bindings = base.copy()
        if fault and fault[0] in bindings:
            key, replacement = fault
            if replacement is None:
                del bindings[key]
            else:
                bindings[key] = replacement
        rows = {r['symbol']:r for r in oracles[unit]['functions']}
        require(set(rows)==set(family['profiles']), 'Recipe and frozen body set differ')
        for symbol, profile in family['profiles'].items():
            partial = dict(va=rows[symbol]['va'], stage='family-evidence')
            try:
                if error:
                    raise ValueError(error)
                row = verify_body(ctx,family,symbol,profile,bindings,spans,rows[symbol],partial)
            except (ValueError, AssertionError, KeyError) as exc:
                outcome = failure(folder,symbol,exc,partial,ctx,run['pins'])
                result['failed'] += 1
            else:
                path = folder/(symbol+'.proof.json')
                save(path,row)
                outcome = dict(status='passed', bytes=row['size'], evidence=path.name, sha256=digest(path))
                result['passed'] += 1
                result['proved_bytes'] += row['size']
            result['bodies'][symbol] = outcome
            save(folder/'summary.json',result)
    result['status'] = 'partial' if result['failed'] and result['passed'] else ('failed' if result['failed'] else 'passed')
    save(folder/'summary.json',result)
    return result


def check_exercise(results, directory, oracles):
    control = results['baseline']
    require((control['passed'],control['failed'],control['proved_bytes'])==(6,0,504),'Baseline regression')
    expected = {r['symbol']:r for oracle in oracles.values() for r in oracle['functions']}
    for name, result in results.items():
        folder = directory/name
        require(read(folder/'summary.json')==result,'Persisted summary differs: '+name)
        for symbol,outcome in result['bodies'].items():
            path = folder/outcome['evidence']
            require(digest(path)==outcome['sha256'],'Saved evidence digest differs: '+symbol)
            data = read(path)
            if outcome['status']=='passed':
                require(data==expected[symbol],'Saved body differs: '+symbol)
            else:
                [failed] = data['deferred']
                for field in ('symbol','va','compiled_va','code','native','graph','native_graph',
                              'compiled_sha256','native_sha256'):
                    require(failed[field]==expected[symbol][field],'Failure evidence differs: '+field)
    for case in ('missing','wrong'):
        test = results[case]
        require((test['passed'],test['failed'],test['proved_bytes'])==(5,1,439),'Partial result regression')
        for symbol,passed in control['bodies'].items():
            outcome = test['bodies'][symbol]
            if symbol=='Forms.HintGetMsgHook':
                require(outcome['reason']=='unresolved_address_identity' and outcome['stage']=='link'
                        and outcome['operand_offsets']==[25] and 'Windows.CallNextHookEx' in outcome['map_symbols'],
                        'Unexpected fault location')
            else:
                require(passed==outcome,'Unaffected proof differs: '+symbol)


def protected_files():
    return [RECIPE, HERE/'run.py', HERE/'evidence.py', HERE/'carrier_context.py',
            ROOT/'tools/recovery_attempt.py', ROOT/'recovery/accepted.json',
            ROOT/'tools/project_manifest.py', D/'recovered/project-manifest.json', D/'recovered/project.json',
            *sorted((D/'recovered/project-manifest').rglob('*.json'))]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--exercise-partial', action='store_true', help='Compare baseline, omitted and incorrect binding on one compilation')
    modes.add_argument('--omit-binding', metavar='MAP_SYMBOL', action='append',
                       help='One independent omission scenario per option, on one compilation')
    args = parser.parse_args()
    parent = ROOT/'.local/shared-batch-proof'
    parent.mkdir(parents=True, exist_ok=True)
    directory = parent/uuid4().hex
    directory.mkdir()
    print(str(directory),flush=True)
    started = perf_counter()
    run = dict(status='running', compiler_launches=[], scenarios={}, source_credit=0)
    save(directory/'run.json',run)
    try:
        spec = read(RECIPE)
        oracles = check_pins(spec)
        from evidence import forms, resolve
        before = {p:digest(p) for p in protected_files()}
        run['inputs'] = {p.relative_to(ROOT).as_posix():h for p,h in before.items()}
        save(directory/'run.json',run)
        ctx = prepare(directory,spec,oracles,run)
        materials = {}
        for family in spec['families']:
            unit = family['unit']
            try:
                binds, spans = resolve(ctx,unit,oracles[unit])
                materials[unit] = binds, spans, None
            except (ValueError, AssertionError, KeyError) as exc:
                materials[unit] = {}, [], f'{type(exc).__name__}: {exc}'
        cases = {'baseline':None}
        if args.exercise_partial or args.omit_binding:
            targets = [forms.map_va(ctx.entries,symbol,1) for symbol in (args.omit_binding or ['Windows.CallNextHookEx'])]
            require(all(any(t in binds for binds,_,_ in materials.values()) for t in targets),
                    'Unknown or unavailable binding for omission')
            if args.exercise_partial:
                target, = targets
                wrong = forms.map_va(ctx.entries,'Windows.UnhookWindowsHookEx',1)
                require(materials['Forms'][0][target]!=materials['Forms'][0][wrong], 'Wrong-target control is identical')
                cases.update(missing=(target,None),wrong=(target,materials['Forms'][0][wrong]))
            else:
                cases = {('missing' if i==1 else f'missing-{i}'):(t,None) for i,t in enumerate(targets,1)}
        results = {}
        for name,fault in cases.items():
            mark = perf_counter()
            result = scenario(directory,ctx,spec,oracles,materials,run,name,fault)
            results[name] = result
            run['scenarios'][name] = {k:result[k] for k in ('status','passed','failed','proved_bytes')}
            run['scenarios'][name].update(seconds=perf_counter()-mark, summary=f'{name}/summary.json',
                                          summary_sha256=digest(directory/name/'summary.json'),
                                          binding_override=fault)
            save(directory/'run.json',run)
        if args.exercise_partial:
            check_exercise(results,directory,oracles)
        check_pins(spec)
        require(all(digest(p)==h for p,h in before.items()), 'Protected inputs changed')
        require(all(digest(directory/p)==h for p,h in run['artifacts'].items()), 'Carrier artifacts changed')
        require(len(run['compiler_launches'])==1,'Unexpected recompilation')
        states = {r['status'] for r in results.values()}
        run['status'] = 'passed' if args.exercise_partial else (states.pop() if len(states)==1 else 'partial')
    except Exception as exc:
        run.update(status='error',error=f'{type(exc).__name__}: {exc}')
        raise
    finally:
        run['seconds'] = perf_counter()-started
        save(directory/'run.json',run)
        print(json.dumps(dict(status=run['status'],receipt_sha256=digest(directory/'run.json'),compiler_launches=len(run['compiler_launches']),
                              scenarios=run['scenarios'],run=str(directory/'run.json'))),flush=True)
    return 0 if run['status']=='passed' else 1


if __name__=='__main__':
    sys.exit(main())
