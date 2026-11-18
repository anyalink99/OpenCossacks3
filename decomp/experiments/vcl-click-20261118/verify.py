"""Recover two official inherited Click overrides from the existing VCL142 carrier."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import struct
import sys
from time import perf_counter
from uuid import uuid4

if not __debug__:
    raise ValueError('Assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
VCL = EXP.parent / 'official-vcl-142'
spec = importlib.util.spec_from_file_location('clicks_vcl', VCL / 'build.py')
v = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v)
MODULE = 'vcl-click-20261118'
TARGETS = {'Buttons.TSpeedButton.Click': 0x4489B0, 'ComCtrls.TToolButton.Click': 0x459E98}
BASE = 'Controls.TControl.Click'
read = lambda p: json.loads(p.read_bytes())


def slots(pe, cls):
    vmt, = v.base.meta.vmts(pe, cls)
    table = int.from_bytes(v.image_bytes(pe, vmt - 48, 4), 'little')
    count = int.from_bytes(v.image_bytes(pe, table, 2), 'little')
    assert 0 < count < 2048
    keys = struct.unpack(f'<{count}h', v.image_bytes(pe, table + 2, 2 * count))
    assert keys.count(-21) == 1
    offset = table + 2 + 2 * count + 4 * keys.index(-21)
    return dict(vmt=vmt, table=table, entry=offset, target=int.from_bytes(v.image_bytes(pe, offset, 4), 'little'))


def inputs():
    # Inputs of the existing VCL142 source carrier and every loaded repository helper.
    paths = {D / p for p in read(VCL / 'inputs-sha256.json')}
    paths.update([__file__, VCL / 'inputs-sha256.json', D / 'reference/delphi_metadata.json'])
    for module in list(sys.modules.values()):
        path = getattr(module, '__file__', None)
        if path and Path(path).suffix == '.py' and Path(path).resolve().is_relative_to(D):
            paths.add(Path(path).resolve())
    return {Path(p).relative_to(D).as_posix(): v.sha(Path(p).read_bytes()) for p in paths}


def run():
    native, index, manifest, pins = v.s.base.p.inputs()
    local = ROOT / '.local' / 'click-round-18' / uuid4().hex[:10]
    folder = local / v.UNIT
    shutil.copytree(D / 'recovered' / v.UNIT, folder, ignore=shutil.ignore_patterns('build', '*.dcu', '*.drc'))
    started = perf_counter()
    carrier = v.base.carrier_compile.compile_carrier(local, v.settings(manifest))
    elapsed = perf_counter() - started
    text = (folder / 'build' / (v.ENTRY + '.map')).read_text()
    entries = v.s.base.b.b.b.map_entries(text, carrier)
    classes = read(D / 'reference/delphi_metadata.json')
    assert classes['input_sha256'] == pins['binary_sha256']
    bindings, evidence = {}, {}
    for symbol, va in {BASE: 0x48D078, **TARGETS}.items():
        unit, cls, _ = symbol.split('.')
        assert (folder / (unit + '.dcu')).stat().st_size > 1024
        native_slot, compiled_slot = slots(native, cls), slots(carrier, cls)
        addresses = {e['address'] for e in entries if e['symbol'] == symbol and e['segment'] == 1}
        assert addresses == {compiled_slot['target']} and native_slot['target'] == va, (symbol, addresses)
        [meta] = [r for r in classes['classes'] if r['vmt'] == native_slot['vmt'] and r['name'] == cls]
        assert [m['address'] for m in meta['dynamic_methods'] if m['index'] == -21] == [va]
        evidence[symbol] = dict(native=native_slot, compiled=compiled_slot, selector=-21)
        bindings[compiled_slot['target']] = va
    segments = v.source_entries()
    rows = []
    for symbol, va in TARGETS.items():
        group_started = perf_counter()
        unit, cls, _ = symbol.split('.')
        [source] = segments[symbol.lower()]
        assert re.match(r'(?is)\s*procedure\s+' + cls + r'\.Click;\s*begin\s+inherited Click;\s*end;', source)
        at = evidence[symbol]['compiled']['target']
        upper = v.code_symbols(text, carrier, unit, allow_methods=True)[at]['upper_bound']
        chunks = index['ranges'][str(va)]['chunks']
        assert chunks == [dict(start=va, end=va+6)]
        code, graph = v.s.managed.bounded(carrier, at, upper, 0)
        raw, native_graph = v.s.managed.bounded(native, va, va+6, 0)
        instructions = list(v.decode(code, at))
        assert [i.mnemonic for i in instructions] == ['call','ret'] and len(raw) == len(code) == 6
        assert instructions[0].operands[0].imm == evidence[BASE]['compiled']['target']
        patches = v.prove_body(code, at, carrier, raw, va, native, bindings)
        row = dict(name=cls+'.Click', symbol=symbol, map_symbol=symbol, va=va, compiled_va=at,
                   code=code.hex(), native=raw.hex(), graph=graph, native_graph=native_graph,
                   size=6, indexed_bytes=6, outside_index_bytes=0, compiled_sha256=v.sha(code), native_sha256=v.sha(raw),
                   compiled_finally_handlers=[], instruction_sizes=[i.size for i in instructions], patches=patches,
                   native_chunks=chunks, profile='ordinary', status='full_pascal_exact')
        assert v.replay_link(code, at, carrier, va, v.proof(row)) == raw
        rows.append(row)
        print(json.dumps(dict(group=symbol, proof_seconds=perf_counter()-group_started,
                              matched_bytes=6, elapsed_since_compile_start=perf_counter()-started)),flush=True)
    seed, = [l for l in manifest['pascal_layers'] if l.get('module')=='official-vcl-142']
    sources = {r['path']:r['sha256'] for r in seed['sources']}
    assert all(v.sha((local / p).read_bytes()) == h for p,h in sources.items())
    report = dict(module=MODULE, functions=rows, pins={k:a for k,a in pins.items() if k!='manifest_sha256'},
                  sources=sources, dynamic_dispatch=evidence, accepted_count=len(rows), full_native_bytes=12,
                  indexed_bytes=12, outside_index_bytes=0, source_edit_completed=False, runtime_tested=False)
    print(json.dumps(dict(compiler_seconds=elapsed, carrier=local.name, proved=[hex(r['va']) for r in rows])),flush=True)
    return report, native, manifest, seed


def integrate(report, native, m, seed, install):
    rows = report['functions']
    layer = copy.deepcopy(seed)
    layer.update(module=MODULE, claim='Two official VCL inherited Click overrides; the TControl target remains native.',
                 functions=[dict(unit=r['symbol'].partition('.')[0],name=r['name'],map_symbol=r['symbol'],
                     va=r['va'], size=r['size'], indexed_bytes=r['size'], instructions=len(r['instruction_sizes']),
                     link_proof=v.proof(r), baseline_sha256=r['native_sha256'],
                     file_offset=native.get_offset_from_rva(r['va']-m['image_base'])) for r in rows])
    layer = json.loads(v.ENC(layer))
    ranges = [(r['va'],r['va']+r['size']) for r in rows]
    for other in [m['pascal'],*m['pascal_layers']]:
        if other.get('module') == MODULE:
            continue
        for r in other.get('functions',[]):
            assert all(r['va']+r['size']<=a or r['va']>=b for a,b in ranges)
    for r in read(ROOT/'recovery/accepted.json')['functions']:
        for a,b in ranges:
            if any(c<b and a<d for c,d in r['ranges']):
                assert r['va']==a and (EXP.relative_to(ROOT)/'proof.json').as_posix() in r['proof_sources']
    previous = [l for l in m['pascal_layers'] if l.get('module') == MODULE]
    if install:
        assert not previous
        m['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes(v.ENC(m))
    else:
        assert previous == [layer]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--install-new',action='store_true')
    args = parser.parse_args()
    before = inputs()
    if not args.install_new:
        assert before == read(EXP/'inputs-sha256.json')
    result, native, manifest, seed = run()
    assert inputs() == before
    raw = v.ENC(result)
    if args.install_new:
        assert not (EXP/'proof.json').exists() and not (EXP/'inputs-sha256.json').exists()
    else:
        assert raw == (EXP/'proof.json').read_bytes()
    integrate(result,native,manifest,seed,args.install_new)
    if args.install_new:
        (EXP/'proof.json').write_bytes(raw)
        (EXP/'inputs-sha256.json').write_bytes(v.ENC(before))


if __name__ == '__main__':
    main()
