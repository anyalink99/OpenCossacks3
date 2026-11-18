"""Repair one refused binding against an existing VCL142 DLL/MAP pair."""
import argparse
import json
import re
import sys
from time import perf_counter
from uuid import uuid4

import run as shared
from run import digest, read, require, save
from retry_inputs import prepare, timer


def checked_file(path, expected):
    require(digest(path) == expected, 'Saved input changed: '+str(path))
    return path


def check_artifacts(directory, artifacts):
    for name, expected in artifacts.items():
        checked_file(directory/name, expected)


def check_build_context(actual, expected):
    changed = sorted(key for key in actual.keys() | expected.keys() if actual.get(key)!=expected.get(key)
                     or (key in actual)!=(key in expected))
    require(not changed,'Compilation or proof environment differs: '+', '.join(changed))


def source_context(directory, receipt, receipt_hash, spec, oracles, timings):
    from carrier_context import compilation_context
    def protected():
        current = {p.relative_to(shared.ROOT).as_posix():digest(p) for p in shared.protected_files()}
        require(current == receipt['inputs'], 'Recipe, verifier, ledger or installed project changed')
    with timer(timings, 'prepare_protected_inputs'):
        protected()
    ctx, settings, sources, hits = prepare(directory, receipt, receipt_hash, spec, oracles, timings)
    require(all(o['sources']==sources and o['pins']==receipt['pins'] for o in oracles.values()),'Carrier inputs differ')
    def check_compilation(phase):
        with timer(timings, phase+'_compiler_and_sources'):
            check_build_context(compilation_context(directory, settings, sources),receipt['compilation_context'])
        with timer(timings, phase+'_artifacts'):
            check_artifacts(directory, receipt['artifacts'])
    check_compilation('prepare')
    def final_check():
        with timer(timings, 'final_protected_inputs'):
            protected()
            checked_file(shared.D/'game/cossacks.exe',receipt['pins']['binary_sha256'])
            checked_file(shared.D/'reference/native_ranges.json',receipt['pins']['index_sha256'])
        check_compilation('final')
    return ctx, final_check, hits


def check_previous(directory, scenario, receipt, oracles):
    item = receipt['scenarios'][scenario]
    require(item['status'] in ('partial','failed'), 'Select a scenario containing a refusal')
    summary = read(checked_file(directory/scenario/'summary.json', item['summary_sha256']))
    rows = {r['symbol']:r for o in oracles.values() for r in o['functions']}
    require(summary['status'] == item['status'] and set(rows) == set(summary['bodies']), 'Incomplete original scenario')
    for symbol, body in summary['bodies'].items():
        path = checked_file(directory/scenario/body['evidence'], body['sha256'])
        if body['status'] == 'passed':
            require(read(path) == rows[symbol], 'Saved sibling differs from frozen proof: '+symbol)
    return summary


def recorded_correction(summary):
    failed = [(name,body) for name,body in summary['bodies'].items() if body['status']=='failed']
    require(len(failed)==1, 'Recorded correction requires exactly one refusal')
    symbol, failure = failed[0]
    names = failure.get('map_symbols',[])
    require(failure.get('stage')=='link' and failure.get('reason')=='unresolved_address_identity'
            and len(names)==1, 'Recorded correction has no unique refused MAP operand')
    return symbol, names[0]


def repair(directory, receipt_hash, scenario, symbol, binding, attempted_launches, reuse_calls=False):
    start = perf_counter()
    timings = {}
    receipt_path = directory/'run.json'
    receipt = read(checked_file(receipt_path,receipt_hash))
    require('compilation_context' in receipt and receipt['compilation_context']['version']==1,
            'Producer receipt lacks a supported compilation context')
    require(receipt['status'] in ('passed','partial','failed') and len(receipt['compiler_launches'])==1,
            'Producer did not complete a single compilation')
    require(scenario in receipt['scenarios'], 'Unknown scenario')
    spec = read(shared.RECIPE)
    with timer(timings, 'prepare_pins'):
        oracles = shared.check_pins(spec)
    with timer(timings, 'prepare_previous'):
        summary = check_previous(directory,scenario,receipt,oracles)
    recorded = symbol is None and binding is None
    if recorded:
        symbol, binding = recorded_correction(summary)
    require(symbol in summary['bodies'], 'Unknown body')
    failure = summary['bodies'][symbol]
    require(failure['status']=='failed' and failure['stage']=='link' and
            failure['reason']=='unresolved_address_identity', 'Body has no repairable binding refusal')
    require(binding in failure.get('map_symbols',[]), 'Binding differs from failed MAP operand')

    ctx, final_check, hits = source_context(directory,receipt,receipt_hash,spec,oracles,timings)
    ready = perf_counter()
    from evidence import forms, resolve
    family, = [f for f in spec['families'] if symbol in f['profiles']]
    unit = family['unit']
    bindings, spans = resolve(ctx,unit,oracles[unit])
    target = forms.map_va(ctx.entries,binding,1)
    oracle, = [r for r in oracles[unit]['functions'] if r['symbol']==symbol]
    call_audit = None
    if reuse_calls or failure.get('error','').endswith('(relative_branch)'):
        from address_link import image_bytes
        from call_bindings import import_thunks, requests, resolve as resolve_calls
        at,va,size = oracle['compiled_va'],oracle['va'],oracle['size']
        demand = requests({symbol:(at,image_bytes(ctx.built,at,size),va,image_bytes(ctx.native,va,size))},
                          ctx.built,ctx.native)
        # The omitted pair must be independently reconstructible without the family
        # answer. Preserve an explicit disagreement and fail closed on an alias.
        base = dict(bindings)
        if base.get(target)==failure['native_target']:
            del base[target]
        additions,call_audit = resolve_calls(demand,ctx.entries,base,ctx.ledger,{}, {},
            lambda v,s:image_bytes(ctx.native,v,s),lambda *_:False,
            imports=(import_thunks(ctx.built),import_thunks(ctx.native)))
        require(not any(r['compiled']==target and r['status']=='conflict' for r in call_audit),
                'Conflicting witnesses for the refused call')
        if additions.get(target)==failure['native_target']:
            bindings = {**base,**additions}
        elif reuse_calls:
            raise ValueError('Call preflight did not establish the refused pair')
    require(target == failure['compiled_target'] and bindings.get(target) == failure['native_target'],
            'Current independent witness does not establish the failed target pair')

    folder = directory/'retries'/uuid4().hex
    folder.mkdir(parents=True)
    original = {s:dict(b,origin=f'../../{scenario}') for s,b in summary['bodies'].items()}
    report = dict(status='running', source_credit=0, producer_receipt_sha256=receipt_hash, scenario=scenario,
                  retry_driver_sha256=digest(shared.HERE/'retry.py'),
                  retry_inputs_sha256=digest(shared.HERE/'retry_inputs.py'), preparation_seconds=ready-start,
                  witness_seconds=perf_counter()-ready, phase_seconds=timings, input_cache_hits=hits,
                  original_summary_sha256=receipt['scenarios'][scenario]['summary_sha256'],
                  artifacts=receipt['artifacts'], verified_symbols=[], bodies=original,
                  correction=dict(selection='recorded' if recorded else 'explicit',
                                  symbol=binding, compiled_target=target,native_target=bindings[target],
                                  original_override=receipt['scenarios'][scenario]['binding_override']))
    partial = dict(va=oracle['va'],stage='family-evidence')
    if call_audit is not None:
        report['call_preflight'] = call_audit
    save(folder/'summary.json',report)
    started = perf_counter()
    try:
        report['verified_symbols'].append(symbol)
        try:
            row = shared.verify_body(ctx,family,symbol,family['profiles'][symbol],bindings,spans,oracle,partial)
        except (ValueError,AssertionError,KeyError) as exc:
            outcome = shared.failure(folder,symbol,exc,partial,ctx,receipt['pins'])
        else:
            path = folder/(symbol+'.proof.json')
            save(path,row)
            outcome = dict(status='passed',bytes=row['size'],evidence=path.name,sha256=digest(path))
        report['body_check_seconds'] = perf_counter()-started
        finished_body = perf_counter()
        # Read-only recheck of inputs and original evidence, before committing a verdict.
        with timer(timings, 'final_previous'):
            checked_file(receipt_path,receipt_hash)
            check_previous(directory,scenario,receipt,oracles)
        with timer(timings, 'final_pins'):
            shared.check_pins(spec)
        final_check()
        require(not attempted_launches, 'External process attempted during retry')
        report['final_audit_seconds'] = perf_counter()-finished_body
        report['bodies'][symbol] = dict(outcome,origin='.')
        report['passed'] = sum(b['status']=='passed' for b in report['bodies'].values())
        report['proved_bytes'] = sum(b.get('bytes',0) for b in report['bodies'].values())
        report['status'] = ('passed' if report['passed']==len(original) else
                            'partial' if report['passed'] else 'failed')
    except Exception as exc:
        report.update(status='error',error=str(exc))
        raise
    finally:
        report['blocked_process_attempts'] = len(attempted_launches)
        report['compiler_launches'] = 0  # The process audit hook refuses every child before launch.
        report['seconds'] = perf_counter()-start
        save(folder/'summary.json',report)
    return report, folder/'summary.json'


def main():
    if sys.argv[1:2] == ['dispatch-layout']:
        from dispatch_layout import main as dispatch_retry
        return dispatch_retry(sys.argv[2:])
    parser = argparse.ArgumentParser(description=__doc__, epilog='For the archived ActionDispatch layout retry, use dispatch-layout --help.')
    parser.add_argument('run_id',help='Directory ID printed by run.py')
    parser.add_argument('--receipt',required=True,help='SHA256 printed by the completed producer invocation')
    parser.add_argument('--scenario',default='missing')
    parser.add_argument('--body',help='Select a refused body; omit both overrides to use the unique archived refusal')
    parser.add_argument('--binding',help='MAP symbol to restore using the verified family witness')
    parser.add_argument('--reuse-calls',action='store_true',help='Re-establish refused direct imports from both archived images before proof')
    args = parser.parse_args()
    if (args.body is None)!=(args.binding is None):
        parser.error('Supply both --body and --binding or omit both')
    require(re.fullmatch('[a-f0-9]{32}',args.run_id) and re.fullmatch('[a-f0-9]{64}',args.receipt),
            'Invalid run ID or receipt SHA256')
    attempts = []
    def no_subprocess(event, detail):
        if event in ('subprocess.Popen','os.system','os.spawn','os.posix_spawn'):
            attempts.append(event)
            raise RuntimeError('External process is forbidden during saved-carrier retry: '+event)
    sys.addaudithook(no_subprocess)
    started = perf_counter()
    report, path = repair(shared.ROOT/'.local/shared-batch-proof'/args.run_id,args.receipt,args.scenario,args.body,args.binding,attempts,args.reuse_calls)
    print(json.dumps(dict(summary=str(path),seconds=perf_counter()-started,
                          **{k:report[k] for k in ('status','verified_symbols','passed','proved_bytes','compiler_launches','body_check_seconds')})))
    return 0 if report['status']=='passed' else 1


if __name__=='__main__':
    try:
        sys.exit(main())
    except (ValueError,OSError) as exc:
        sys.exit('Retry refused: '+str(exc))
