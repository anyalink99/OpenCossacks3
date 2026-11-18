"""Rebuild the three VCL Forms hint-hook routines and verify their retained BSS."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

if not __debug__:
    raise RuntimeError('Assertions required')
HERE = Path(__file__).resolve().parent
D = HERE.parents[1]
ROOT = D.parent
sys.path.insert(0, str(HERE))
import storage_query as x

spec = importlib.util.spec_from_file_location('forms_carrier', HERE.parent/'vcl-click-20261118/verify.py')
carrier = importlib.util.module_from_spec(spec)
spec.loader.exec_module(carrier)
v = carrier.v
read = carrier.read
TARGETS = ('HintGetMsgHook', 'HookHintHooks', 'UnhookHintHooks')
APIS = ('CallNextHookEx', 'GetCurrentThreadId', 'SetWindowsHookEx', 'CreateEvent', 'CreateThread',
        'UnhookWindowsHookEx', 'SetEvent', 'WaitForSingleObject', 'CloseHandle')
FROZEN = carrier.VCL/'proof.json'
IDR = carrier.VCL/'native-idr-evidence.map'


def inputs():
    files = [Path(__file__), Path(x.__file__), Path(x.old.__file__), FROZEN, IDR]
    return {**carrier.inputs(), **{p.relative_to(D).as_posix():v.sha(p.read_bytes()) for p in files}}


def map_va(entries, symbol, segment):
    [va] = {e['address'] for e in entries if e['symbol'] == symbol and e['segment'] == segment}
    return va


def named_functions(entries):
    names = {}
    text = IDR.read_text()
    for short in (*TARGETS, 'HintMouseThread', 'TApplication.IsHintMsg'):
        symbol = 'Forms.'+short
        [va] = {int(m,16) for m in re.findall(r'\s'+re.escape(symbol)+r'_([0-9A-F]{8})\s*$',text,re.M)}
        names[short] = (map_va(entries,symbol,1), va)
    return names


def import_identity(pe, at, imports):
    raw = v.image_bytes(pe, at, 6)
    assert raw[:2] == b'\xff\x25' and v.relocation_types(pe).get(at+2) == 3
    return imports[int.from_bytes(raw[2:],'little')]


def call_boundaries(built, native, entries, boundaries):
    result = {}
    imports = [v.s.imports(pe) for pe in (built,native)]
    for api in APIS:
        symbol = 'Windows.' + api
        [record] = [r for r in boundaries if r.get('symbol') == symbol and
                    r['kind'] == 'complete6byte_import_thunk_identity']
        pair = (map_va(entries,symbol,1), record['va'])
        identity = (record['dll'], record['entry'])
        for pe, va, table in zip((built,native),pair,imports):
            assert import_identity(pe,va,table) == identity
        result[api] = pair
    return result


def adjacent_store(pe, instructions, api):
    """Named API return in EAX immediately stored into a relocated absolute DWORD."""
    [i] = [i for i,k in enumerate(instructions) if k.mnemonic == 'call' and k.operands[0].imm == api]
    store = instructions[i+1]
    assert store.bytes[:1] == b'\xa3' and store.size == 5
    assert v.relocation_types(pe).get(store.address+1) == 3
    va = int.from_bytes(store.bytes[1:],'little')
    assert x.old.describe_field(store,store.address+1,va)['effect'] == 'write'
    section = pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
    assert section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
    layout = x.mapped_storage(pe,va,1,4)
    assert layout['initial_values'] == [0] and va % 4 == 0
    return dict(va=va, api_call_va=instructions[i].address, store_va=store.address, storage=layout)


def check_hook_use(pe, instructions, variable, api, clear=False):
    [i] = [i for i,k in enumerate(instructions) if k.mnemonic == 'call' and k.operands[0].imm == api]
    load, push = instructions[i-2:i]
    assert load.bytes == b'\xa1'+variable.to_bytes(4,'little') and v.relocation_types(pe).get(load.address+1)==3
    assert push.bytes == b'\x50'
    if clear:
        zero, store = instructions[i+1:i+3]
        assert zero.mnemonic == 'xor' and zero.op_str == 'eax, eax'
        assert store.bytes == b'\xa3'+variable.to_bytes(4,'little') and v.relocation_types(pe).get(store.address+1)==3


def storage_bindings(built, native, entries, funcs, apis, bodies, boundaries):
    [application] = [r for r in boundaries if r.get('symbol') == 'Forms.Application'
                     and r['kind'] == 'retained_native_initialized_object_reference']
    app = (map_va(entries,'Forms.Application',2), application['native_va'])
    assert app[0] == application['compiled_va']
    assert v.sha(v.image_bytes(native,application['native_initializer'],application['native_initializer_size'])) == application['native_initializer_sha256']
    cells = {'Application':app}
    witnesses = {}
    for short, owner, api in [('HintHook','HookHintHooks','SetWindowsHookEx'),
                              ('HintDoneEvent','HookHintHooks','CreateEvent'),
                              ('HintThread','HookHintHooks','CreateThread'),
                              ('HintThreadID','HintMouseThread','GetCurrentThreadId')]:
        records = []
        for i, pe in enumerate((built,native)):
            at = funcs[owner][i]
            # The named callback's entry block includes its thread-ID assignment.
            # It is only a reference witness and earns no body credit.
            code = v.image_bytes(pe,at,22) if owner == 'HintMouseThread' else bodies[owner][i][0]
            records.append(adjacent_store(pe,v.decode(code,at),apis[api][i]))
        pair = tuple(r['va'] for r in records)
        assert pair[0] == map_va(entries,'Forms.'+short,2)
        assert records[1]['storage']['zero_fill_bytes'] == 4
        cells[short] = pair
        witnesses[short] = dict(api=api, owner=owner, compiled=records[0], native=records[1])
    assert cells['HintHook'][1] == 0x0090004C
    for i, pe in enumerate((built,native)):
        assert len({cell[i] for cell in cells.values()}) == len(cells)
        for name,api in [('HintGetMsgHook','CallNextHookEx'),('UnhookHintHooks','UnhookWindowsHookEx')]:
            check_hook_use(pe,v.decode(bodies[name][i][0],funcs[name][i]),cells['HintHook'][i],
                           apis[api][i],clear=name=='UnhookHintHooks')
    return cells, witnesses


def run():
    native,index,manifest,pins = v.s.base.p.inputs()
    assert pins['binary_sha256']==x.old.IMAGE and pins['index_sha256']==x.old.INDEX
    [seed] = [layer for layer in manifest['pascal_layers'] if layer.get('module')=='official-vcl-142']
    local = Path(tempfile.mkdtemp(prefix='forms-',dir=ROOT/'.local'))
    folder = local/v.UNIT
    shutil.copytree(D/'recovered'/v.UNIT,folder,ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
    built = v.base.carrier_compile.compile_carrier(local,v.settings(manifest))
    assert (folder/'Forms.dcu').stat().st_size > 1024
    sources = {r['path']:r['sha256'] for r in seed['sources']}
    assert all(v.sha((local/p).read_bytes())==digest for p,digest in sources.items())
    source = (folder/'Forms.pas').read_text(encoding='latin1')
    for declaration in ['HintHook: HHOOK;', 'HintThread: THandle;', 'HintDoneEvent: THandle;',
                        'HintThreadID: DWORD;', 'HintHook := SetWindowsHookEx(', 'HintThread := CreateThread(',
                        'HintDoneEvent := CreateEvent(', 'HintThreadID := GetCurrentThreadID;']:
        assert declaration in source
    text = (folder/'build'/(v.ENTRY+'.map')).read_text()
    entries = v.s.base.b.b.b.map_entries(text,built)
    funcs = named_functions(entries)
    bounds = v.code_symbols(text,built,'Forms',allow_methods=True)
    boundaries = read(FROZEN)['native_boundaries']
    apis = call_boundaries(built,native,entries,boundaries)
    bodies = {}
    for name in TARGETS:
        ca,va = funcs[name]
        [chunk] = index['ranges'][str(va)]['chunks']
        assert chunk['start']==va
        assert not any(c['start'] < chunk['end'] and c['end'] > va for k,r in index['ranges'].items()
                       if int(k)!=va for c in r['chunks'])
        bodies[name] = (v.s.managed.bounded(built,ca,bounds[ca]['upper_bound'],0),
                        v.s.managed.bounded(native,va,chunk['end'],0))
        assert len(bodies[name][1][0]) == chunk['end']-va
    cells,witnesses = storage_bindings(built,native,entries,funcs,apis,bodies,boundaries)
    bindings = dict([*funcs.values(), *apis.values(), *cells.values()])
    assert len(bindings) == len(funcs)+len(apis)+len(cells)
    rows = []
    for name in TARGETS:
        ca,va = funcs[name]
        (code,graph),(raw,native_graph) = bodies[name]
        patches = v.prove_body(code,ca,built,raw,va,native,bindings)
        row = dict(name=name, symbol='Forms.'+name, map_symbol='Forms.'+name, va=va, compiled_va=ca,
                   size=len(raw), indexed_bytes=len(raw), outside_index_bytes=0,
                   native_chunks=index['ranges'][str(va)]['chunks'], code=code.hex(), native=raw.hex(),
                   graph=graph, native_graph=native_graph, compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
                   patches=patches, compiled_finally_handlers=[], instruction_sizes=[i.size for i in v.decode(code,ca)],
                   profile='ordinary', status='full_pascal_exact')
        assert v.replay_link(code,ca,built,va,v.proof(row)) == raw
        rows.append(row)
    total = sum(r['size'] for r in rows)
    query = x.query(native,index,cells['HintHook'][1],1,4)
    expected = {(r['va']+p['offset'],r['va']) for r in rows for p in r['patches']
                if p['native_target']==cells['HintHook'][1]}
    observed = {(f['field_va'],o['indexed_entry_va']) for f in query['highlow_fields'] for o in f['owners']
                if o.get('access_bytes')==4 and o.get('effect') in ('read','write')}
    assert len(expected)==6 and expected <= observed
    return dict(module=HERE.name, functions=rows, sources=sources, retained_cells=cells,
                assignment_witnesses=witnesses, hint_hook_query=query, named_entries=funcs, import_thunks=apis,
                pins={k:h for k,h in pins.items() if k!='manifest_sha256'}, accepted_count=len(rows),
                indexed_bytes=total, full_native_bytes=total, outside_index_bytes=0,
                source_edit_completed=False, runtime_tested=False), native, manifest, seed


def integrate(report,native,manifest,seed,install):
    layer = copy.deepcopy(seed)
    layer.update(module=HERE.name,claim='Three VCL Forms hint routines using original OS handles and storage.',
                 functions=[])
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    layers = [manifest['pascal'],*manifest['pascal_layers']]
    for row in report['functions']:
        va,size = row['va'],row['size']
        for other in layers:
            if other.get('module') != HERE.name:
                assert all(f['va']+f['size']<=va or f['va']>=va+size for f in other.get('functions',[]))
        for owner in ledger:
            if any(a<va+size and va<b for a,b in owner['ranges']):
                assert not install and owner['va']==va and owner['ranges']==[[va,va+size]]
                assert (HERE.relative_to(ROOT)/'proof.json').as_posix() in owner['proof_sources']
        layer['functions'].append(dict(unit='Forms',name=row['name'],map_symbol=row['symbol'],va=va,size=size,
            indexed_bytes=size,instructions=len(row['instruction_sizes']),link_proof=v.proof(row),
            baseline_sha256=row['native_sha256'],file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
    current = [l for l in layers if l.get('module')==HERE.name]
    if install:
        assert not current
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes(v.ENC(manifest))
    else:
        assert current==[layer]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--install-new',action='store_true')
    install = parser.parse_args().install_new
    before = inputs()
    proof,inventory = HERE/'proof.json',HERE/'inputs-sha256.json'
    if install:
        assert not proof.exists() and not inventory.exists()
    else:
        assert before==read(inventory)
    result,native,manifest,seed = run()
    assert before==inputs()
    raw = v.ENC(result)
    if not install:
        assert raw==proof.read_bytes()
    integrate(result,native,manifest,seed,install)
    if install:
        inventory.write_bytes(v.ENC(before))
        proof.write_bytes(raw)
    print(json.dumps({r['symbol']:r['size'] for r in result['functions']}))


if __name__=='__main__':
    main()
