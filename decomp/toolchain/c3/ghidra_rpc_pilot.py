"""Pinned, isolated Ghidra RPC pilot; source candidates never change the baseline.

The existing native index owns reference boundaries; MAP + reachable CFG owns
compiled boundaries. Acceptance uses the existing independent address linker.
This is a small-function feasibility experiment, not a model/transport A/B test.
"""
import argparse
from collections import Counter
import copy
import json
import os
from pathlib import Path
import re
import subprocess
import time

from address_link import LinkFailure, decode, image_bytes, load_pe, prove_body, sha
from fixed_image import ROOT, TARGET, compile_pascal, pascal_sets, write_json
from graph_link import bounded_body, code_symbols
from primitive_recovery import generate_source, recognize
from recovery_gate import FailureCache, candidate_key, compiler_context, preflight
from batch_recovery import job_lock

PILOT = ROOT / '.local/ghidra-rpc-pilot-20261011'
CONFIG_PATH=Path(os.environ.get('C3_RECOVERY_CONFIG',ROOT.parent/'.local/recovery-config.json'))
CONFIG=json.loads(CONFIG_PATH.read_text(encoding='utf-8'))if CONFIG_PATH.exists()else{}
# Historical fallbacks preserve old local replay scripts; new contributors use setup/doctor.
SKILL=Path(CONFIG.get('ghidra_rpc_dir',Path.home()/'.codex/skills/ghidra-rpc'))
UV=Path(CONFIG.get('uv',Path.home()/'AppData/Local/Programs/Python/Python314/Scripts/uv.exe'))
GPR=Path(CONFIG.get('ghidra_project','C:/re/experiments/ghidra-rpc-pilot-20261011/cossacks.gpr'))
GHIDRA_INSTALL=Path(CONFIG.get('ghidra_install','C:/re/ghidra'))
UPSTREAM = '5b5cb7ba4666215122718ce1ac5a1299ea3db722'


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def inputs():
    binary = ROOT / 'game/cossacks.exe'
    index = ROOT / 'reference/native_ranges.json'
    manifest = ROOT / 'recovered/project.json'
    data = binary.read_bytes()
    if sha(data) != TARGET:
        raise ValueError('Reference binary changed')
    return load_pe(data), read(index), read(manifest), {
        'binary_sha256': sha(data), 'index_sha256': sha(index.read_bytes()),
        'manifest_sha256': sha(manifest.read_bytes()),
        'checker_sha256': sha((ROOT / 'toolchain/c3/address_link.py').read_bytes()),
        'bounds_checker_sha256': sha((ROOT / 'toolchain/c3/graph_link.py').read_bytes()),
        'recovery_gate_sha256': sha((ROOT / 'toolchain/c3/recovery_gate.py').read_bytes()),
        'abi_helper_sha256': sha((ROOT / 'toolchain/c3/delphi_abi.py').read_bytes()),
        'seh_checker_sha256': sha((ROOT / 'toolchain/c3/recovery_seh.py').read_bytes()),
        'seh_shape_sha256': sha((ROOT / 'toolchain/c3/seh_supplement.py').read_bytes()),
        'runtime_catalog_sha256': sha((ROOT / 'reference/library_matches.json').read_bytes()),
        'ghidra_rpc_revision': UPSTREAM,
    }


def shape(instructions):
    # Collapse the common identical getter/setter algorithms at different fields.
    text = ';'.join(i.mnemonic + ' ' + i.op_str for i in instructions)
    return re.sub(r'0x[0-9a-f]+|\b\d+\b', '#', text)


def select():
    native, index, manifest, pins = inputs()
    output = PILOT / 'selection.json'
    if output.exists():
        raise ValueError('Selection is frozen; do not replace it after seeing results')
    existing = {f['va'] for s in pascal_sets(manifest) for f in s['functions']}
    census = ROOT / 'experiments/mass-census/report.jsonl'
    excluded = {'indirect_calls', 'indirect_jumps', 'external_tail_edges',
                'multi_span_or_nonentry_start', 'incomplete_decode',
                'segmented_memory_or_seh', 'relocated_image_data',
                'image_immediate', 'absolute_memory', 'x87'}
    pool = []
    for line in census.read_text(encoding='utf-8').splitlines():
        row = json.loads(line)
        va, size = row['va'], row['declared_bytes']
        if (va in existing or va < 0x4b0000 or not 8 <= size <= 100
                or row['cfg'] != 'closed_under_supported_static_rules'
                or excluded.intersection(row['features'])):
            continue
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        if chunks != [{'start': va, 'end': va + size}]:
            continue
        code = image_bytes(native, va, size)
        instructions = decode(code, va)
        features = row['features']
        group = ('calls' if 'direct_calls' in features else 'loops' if 'back_edges' in features
                 else 'branches' if 'conditional_branches' in features else 'leaves')
        pool.append({**row, 'group': group, 'native_sha256': sha(code),
                     'shape': shape(instructions), 'name': 'sub_%08X' % va,
                     'asm': [{'address': i.address, 'bytes': i.bytes.hex(),
                              'text': i.mnemonic + ' ' + i.op_str} for i in instructions]})
    selected = []
    for group, count in [('leaves', 10), ('branches', 20), ('loops', 5), ('calls', 5)]:
        seen = set()
        for row in sorted((r for r in pool if r['group'] == group),
                          key=lambda r: (r['declared_bytes'], r['va'])):
            if row['shape'] in seen:
                continue
            seen.add(row['shape'])
            selected.append(row)
            if len(seen) == count:
                break
        if len(seen) != count:
            raise ValueError('Insufficient distinct shapes for ' + group)
    report = {'schema': 1, 'pins': pins, 'count': len(selected),
              'selection_rule': '10 leaves,20 branches,5 loops,5 calls; shortest first, '
                                'one normalized instruction shape per stratum; 8..100 bytes; '
                                'not present in baseline; no FPU/SEH/image-data/indirect flow',
              'scope': 'Purposive small-function pilot; not random or representative of the whole game',
              'census_sha256': sha(census.read_bytes()), 'functions': selected}
    write_json(output, report)
    print(json.dumps({'count': len(selected), 'groups': dict(Counter(r['group'] for r in selected)),
                      'native_bytes': sum(r['declared_bytes'] for r in selected)}, indent=2))


def selection():
    frozen = read(PILOT / 'selection.json')
    native, index, manifest, pins = inputs()
    if frozen['pins'] != pins:
        raise ValueError('Pinned pilot inputs/checker changed')
    for row in frozen['functions']:
        if sha(image_bytes(native, row['va'], row['declared_bytes'])) != row['native_sha256']:
            raise ValueError('Selected native body changed')
    return frozen, native, manifest


def rpc(*args):
    started = time.perf_counter()
    result = subprocess.run([str(UV), 'run', '--frozen', 'ghidra-rpc', *map(str, args),
                             '--project', str(GPR)], cwd=SKILL, capture_output=True,
                            text=True, encoding='utf-8', errors='replace', timeout=50)
    try:
        parsed = json.loads(result.stdout)
    except ValueError:
        parsed = {'ok': False, 'stdout': result.stdout, 'stderr': result.stderr}
    return {'seconds': time.perf_counter() - started, 'returncode': result.returncode,
            'response': parsed}


def connect():
    """An auto-restarted daemon may be alive with no program loaded."""
    status = rpc('status')
    records = {'status': status}
    if not status['response'].get('result', {}).get('running'):
        records['start'] = rpc('start', '--ghidra-install-dir', str(GHIDRA_INSTALL),
                               '--headless', '--detach', '--timeout', 40)
        if not records['start']['response'].get('ok'):
            raise RuntimeError('Ghidra daemon startup failed: ' + repr(records['start']))
    records['load'] = rpc('load', ROOT / 'game/cossacks.exe', '--no-analyze')
    records['metadata'] = rpc('metadata', 'cossacks.exe')
    write_json(PILOT / ('connection-%d.json' % time.time_ns()), records)
    if not all(records[key]['response'].get('ok') for key in ('load', 'metadata')):
        raise RuntimeError('Could not reopen the saved analysis database')
    print(json.dumps(records['metadata']['response'], indent=2))


def collect():
    frozen, native, _ = selection()
    connect()
    directory = PILOT / 'evidence'
    directory.mkdir(exist_ok=True)
    metadata = rpc('metadata', 'cossacks.exe')
    write_json(PILOT / 'ghidra-metadata.json', metadata)
    for n, row in enumerate(frozen['functions'], 1):
        path = directory / (row['name'] + '.json')
        if path.exists():
            continue
        address = '0x%08X' % row['va']
        evidence = {'va': row['va'], 'name': row['name']}
        for label, args in [
            ('bytes', ['read-bytes', 'cossacks.exe', address, row['declared_bytes']]),
            ('decompile', ['decompile', 'cossacks.exe', address, '--timeout', 20]),
            ('cfg', ['basic-blocks', 'cossacks.exe', address, '--limit', 100]),
            ('xrefs', ['xrefs-from', 'cossacks.exe', address, '--no-stack', '--limit', 50]),
        ]:
            evidence[label] = rpc(*args)
        response = evidence['bytes']['response']
        evidence['bytes_match_reference'] = bool(response.get('ok') and
            response.get('result', {}).get('hex', '').replace(' ', '').lower() ==
            image_bytes(native, row['va'], row['declared_bytes']).hex())
        write_json(path, evidence)
        print('%d/%d %s bytes=%s decompile=%s' % (n, len(frozen['functions']), row['name'],
              evidence['bytes_match_reference'], evidence['decompile']['response'].get('ok')), flush=True)


def settings_for(manifest, source_directory):
    settings = copy.deepcopy(manifest['pascal'])
    # Use existing pinned toolchain without copying the baseline's huge ASM tree.
    for key in ('compiler', 'library_directory'):
        path = Path(settings[key])
        if not path.is_absolute():
            settings[key] = str(ROOT / 'recovered' / path)
    for key in ('libraries', 'compiler_support'):
        for row in settings.get(key, []):
            path = Path(row['path'])
            if not path.is_absolute():
                row['path'] = str(ROOT / 'recovered' / path)
    settings.update(source_directory=source_directory, entry_point='Pilot.dpr',
                    output_image='Pilot.dll', functions=[], sources=[])
    return settings


def check_compiled(pe, source_dir, row, native, dependencies, unit='PilotUnit'):
    map_text = (source_dir / 'build/Pilot.map').read_text(errors='replace')
    symbols = code_symbols(map_text, pe, unit)
    roots = [s for s in symbols.values() if s['name'].lower() == row['name'].lower()]
    if len(roots) != 1:
        raise LinkFailure('compiled_root_identity_ambiguous')
    root = roots[0]
    from recovery_seh import runtime_bindings
    runtime=runtime_bindings(map_text,pe,native)
    code, _ = bounded_body(pe, root['va'], root['upper_bound'], profile='recovery',finally_handlers=tuple(runtime))
    bindings = dict(runtime)
    for dep in dependencies:
        hits = [s for s in symbols.values() if s['name'].lower() == dep['name'].lower()]
        if len(hits) != 1 or dep['va'] not in row['direct_dependencies']:
            raise LinkFailure('dependency_identity_not_declared_by_native_calls')
        bindings[hits[0]['va']] = dep['va']
    original = image_bytes(native, row['va'], row['declared_bytes'])
    patches = prove_body(code, root['va'], pe, original, row['va'], native, bindings,finally_handlers=tuple(runtime.values()))
    from delphi_abi import observations
    return {'compiled_va': root['va'], 'compiled_size': len(code),
            'compiled_sha256': sha(code), 'native_sha256': sha(original),
            'status': 'address_resolved_exact' if patches else 'literal_exact',
            'patches': patches, 'dependency_bindings': bindings,
            'compiled_finally_handlers':list(runtime), 'native_finally_handlers':list(runtime.values()),
            'runtime_identity_claim':'Pinned catalog/MAP symbol binding only; runtime source not recovered',
            'native_abi_observations': observations(decode(original,row['va'])),
            'claim': 'Exact complete body; called dependencies are not recovered by this proof'}


def baseline():
    frozen, native, manifest = selection()
    out = PILOT / 'baseline'
    if out.exists():
        raise ValueError('Baseline already run')
    out.mkdir()
    started = time.perf_counter()
    rows, candidates = [], []
    for row in frozen['functions']:
        t = time.perf_counter()
        template = recognize(image_bytes(native, row['va'], row['declared_bytes']), row['va'], native)
        rows.append({'va': row['va'], 'name': row['name'], 'recognized': template is not None,
                     'recognition_seconds': time.perf_counter() - t,
                     'status': 'not_recognized' if template is None else 'pending'})
        if template:
            candidates.append({'va': row['va'], 'name': row['name'],
                               'size': row['declared_bytes'], 'template': template})
    if candidates:
        sources = generate_source(candidates)
        unit = sources['C3NativePrimitives.pas'].replace('C3NativePrimitives', 'PilotUnit')
        dpr = sources['C3Primitives.dpr'].replace('C3Primitives', 'Pilot').replace('C3NativePrimitives', 'PilotUnit')
        (out / 'PilotUnit.pas').write_text(unit, encoding='utf-8')
        (out / 'Pilot.dpr').write_text(dpr, encoding='utf-8')
        settings = settings_for(manifest, 'baseline')
        pe = compile_pascal(PILOT, settings)
        by_va = {r['va']: r for r in frozen['functions']}
        for row in rows:
            if row['recognized']:
                try:
                    row.update(check_compiled(pe, out, by_va[row['va']], native, []))
                except (ValueError, LinkFailure) as e:
                    row.update(status='rejected', reason=getattr(e, 'reason', str(e)))
    report = {'seconds': time.perf_counter() - started, 'rows': rows,
              'accepted': sum(r['status'].endswith('_exact') for r in rows),
              'claim': 'Existing primitive recognizer only; not a same-model no-RPC control'}
    write_json(PILOT / 'baseline-report.json', report)
    print(json.dumps(report, indent=2))


def evaluate(submissions, round_name):
    frozen, native, manifest = selection()
    if not re.fullmatch(r'[a-z0-9-]+', round_name):
        raise ValueError('Invalid round name')
    directory = PILOT / round_name
    if directory.exists():
        raise ValueError('Never overwrite previous attempts')
    directory.mkdir()
    proposals = read(submissions)
    by_name = {r['name']: r for r in frozen['functions']}
    if len({p['name'] for p in proposals}) != len(proposals):
        raise ValueError('Duplicate candidate')
    (directory / 'submissions.json').write_bytes(submissions.read_bytes())
    report = {'round': round_name, 'pins': frozen['pins'], 'rows': []}
    for proposal in proposals:
        row = by_name[proposal['name']]
        out = directory / row['name']
        out.mkdir()
        result = {'name': row['name'], 'va': row['va'], 'group': row['group'],
                  'native_size': row['declared_bytes']}
        started = time.perf_counter()
        source = proposal['source']
        try:
            if re.search(r'\b(asm|assembler|absolute|external)\b', re.sub(r'//[^\n]*', '', source), re.I):
                raise ValueError('ASM/absolute addresses/external directives forbidden')
            (out / 'PilotUnit.pas').write_text(source, encoding='utf-8', newline='\n')
            dependencies = proposal.get('dependencies', [])
            exports = [row['name']] + [d['name'] for d in dependencies]
            (out / 'Pilot.dpr').write_text('library Pilot;\nuses PilotUnit;\nexports\n' +
                ',\n'.join(exports) + ';\nbegin end.\n', encoding='utf-8', newline='\n')
            settings = settings_for(manifest, round_name + '/' + row['name'])
            pe = compile_pascal(PILOT, settings)
            result.update(check_compiled(pe, out, row, native, dependencies))
        except (ValueError, RuntimeError, LinkFailure) as error:
            result.update(status='rejected', reason=getattr(error, 'reason', 'compile_or_bounds_error'),
                          detail=str(error))
            if (out / 'build/Pilot.dll').exists():
                try:
                    pe = load_pe((out / 'build/Pilot.dll').read_bytes())
                    map_text = (out / 'build/Pilot.map').read_text(errors='replace')
                    symbols = code_symbols(map_text, pe, 'PilotUnit')
                    symbol = next(s for s in symbols.values() if s['name'].lower() == row['name'].lower())
                    from recovery_seh import runtime_bindings
                    code, _ = bounded_body(pe, symbol['va'], symbol['upper_bound'],profile='recovery',
                                           finally_handlers=tuple(runtime_bindings(map_text,pe,native)))
                    result['compiled_diagnostic'] = {
                        'size': len(code), 'hex': code.hex(),
                        'asm': [{'address': i.address, 'bytes': i.bytes.hex(),
                                 'text': i.mnemonic + ' ' + i.op_str}
                                for i in decode(code, symbol['va'])]}
                except (ValueError, StopIteration, KeyError):
                    pass
        result['compile_verify_seconds'] = time.perf_counter() - started
        report['rows'].append(result)
        write_json(directory / 'report.json', report)
        print(row['name'], result['status'], result.get('reason', ''), flush=True)
    print('accepted', sum(r['status'].endswith('_exact') for r in report['rows']), '/', len(report['rows']))


def evaluate_batch(submissions, round_name, retry_failures=False):
    with job_lock(PILOT, 'recovery-evaluate.lock'):
        return _evaluate_batch(submissions, round_name, retry_failures)


def _evaluate_batch(submissions, round_name, retry_failures=False):
    frozen, native, manifest = selection()
    if not re.fullmatch(r'[a-z0-9-]+', round_name):
        raise ValueError('Invalid round name')
    directory = PILOT / round_name
    directory.mkdir()  # Never overwrite previous attempts.
    proposals = read(submissions)
    by_name = {r['name']: r for r in frozen['functions']}
    if len({p['name'] for p in proposals}) != len(proposals):
        raise ValueError('Duplicate candidate')
    (directory / 'submissions.json').write_bytes(submissions.read_bytes())
    index = read(ROOT / 'reference/native_ranges.json')
    settings = settings_for(manifest, round_name)
    context = {'pins':frozen['pins'], 'compiler':compiler_context(PILOT,settings)}
    cache = FailureCache(PILOT / 'recovery-failures.json')
    active, outcomes, keys = [], {}, {}
    for proposal in proposals:
        source = proposal['source']
        if re.search(r'\b(asm|assembler|absolute|external)\b', re.sub(r'//[^\n]*', '', source), re.I):
            raise ValueError('ASM/absolute addresses/external directives forbidden')
        row = by_name[proposal['name']]
        key = candidate_key(native,index,row['va'],source,context,proposal.get('dependencies',[]))
        keys[row['name']] = key
        saved = cache.get(key,retry_failures)
        base = {k:row[k] for k in ('name','va','group')}
        base['native_size'] = row['declared_bytes']
        if saved:
            outcomes[row['name']] = {**base,**saved,'cached':True}
            continue
        gate = preflight(native,index,row['va'])
        if gate['status']!='supported':
            negative = {**base,**gate}
            cache.put(key,negative)
            outcomes[row['name']] = negative
            continue
        active.append(proposal)
    units, exports = [], []
    for number, proposal in enumerate(active, 1):
        source = proposal['source']
        unit = 'PilotUnit%02d' % number
        units.append(unit)
        (directory / (unit + '.pas')).write_text(source.replace('PilotUnit', unit), encoding='utf-8')
        exports += [unit + '.' + proposal['name']]
        exports += [unit + '.' + d['name'] for d in proposal.get('dependencies', [])]
    started = time.perf_counter()
    report = {'round': round_name, 'pins': frozen['pins'], 'rows': []}
    if active:
        (directory / 'Pilot.dpr').write_text('library Pilot;\nuses ' + ','.join(units) +
            ';\nexports\n' + ',\n'.join(exports) + ';\nbegin end.\n', encoding='utf-8')
        try:
            pe = compile_pascal(PILOT, settings)
        except (RuntimeError,OSError,ValueError) as error:
            write_json(directory/'report.json', {**report,'status':'compile_failed',
                       'rows':list(outcomes.values()),'detail':str(error),'negative_cache_written_for_compile_failure':False})
            raise
    for proposal, unit in zip(active, units):
        row = by_name[proposal['name']]
        result = {'name': row['name'], 'va': row['va'], 'group': row['group'],
                  'native_size': row['declared_bytes']}
        try:
            result.update(check_compiled(pe, directory, row, native,
                                         proposal.get('dependencies', []), unit))
            cache.discard(keys[row['name']])
        except (ValueError, LinkFailure) as error:
            result.update(status='rejected', reason=getattr(error, 'reason', 'bounds_error'),
                          detail=str(error))
            if isinstance(error,LinkFailure):
                cache.put(keys[row['name']],{**result,'stage':'compiled_body_proof'})
            try:
                map_text = (directory / 'build/Pilot.map').read_text(errors='replace')
                symbols = code_symbols(map_text, pe, unit)
                symbol = next(s for s in symbols.values() if s['name'].lower() == row['name'].lower())
                from recovery_seh import runtime_bindings
                code, _ = bounded_body(pe, symbol['va'], symbol['upper_bound'],profile='recovery',
                                       finally_handlers=tuple(runtime_bindings(map_text,pe,native)))
                result['compiled_diagnostic'] = {'size': len(code), 'hex': code.hex(),
                    'asm': [i.mnemonic + ' ' + i.op_str for i in decode(code, symbol['va'])]}
            except (ValueError, StopIteration, KeyError):
                pass
        result['compiled_unit'] = unit
        outcomes[row['name']] = result
        print(row['name'], result['status'], result.get('detail', ''), flush=True)
    report['rows'] = [outcomes[p['name']] for p in proposals]
    report['compiled_candidates'] = len(active)
    report['cached_failures'] = sum(bool(r.get('cached')) for r in report['rows'])
    report['preflight_blocked'] = sum(r.get('stage')=='native_preflight' and not r.get('cached') for r in report['rows'])
    report['compile_verify_seconds'] = time.perf_counter() - started
    report['accepted'] = sum(r['status'].endswith('_exact') for r in report['rows'])
    write_json(directory / 'report.json', report)
    print('accepted', report['accepted'], '/', len(report['rows']))
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=['connect', 'select', 'collect', 'baseline', 'evaluate', 'evaluate-batch'])
    parser.add_argument('--submissions', type=Path)
    parser.add_argument('--round')
    parser.add_argument('--retry-failures',action='store_true')
    args = parser.parse_args()
    PILOT.mkdir(parents=True, exist_ok=True)
    if args.command in ('evaluate', 'evaluate-batch'):
        if not args.submissions or not args.round:
            parser.error('evaluate requires --submissions and --round')
        if args.command == 'evaluate-batch':
            evaluate_batch(args.submissions,args.round,args.retry_failures)
        else:
            evaluate(args.submissions,args.round)
    else:
        globals()[args.command]()


if __name__ == '__main__':
    main()
