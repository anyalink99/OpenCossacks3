"""Verify the stock Delphi Any variant negation callback and recursive dispatcher."""
import argparse
from collections import defaultdict
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
sys.path.insert(0, str(EXPERIMENTS / 'cadencer-subscriber-properties-20261121'))
from pascal_batch import ROOT, PROJECT, base, digest, image_bytes, read, names_and_bounds
from address_link import decode, prove_body, replay_link, relocation_types
import d7_frames_bounds as frames
from recovery_scan_inputs import BASELINE, INDEX, IDR
from recovery_carriers import EXCLUDED

DONOR = EXPERIMENTS / 'variants-pascal-remainder-20261122'
DISPATCH = 0x41FD74
INITIALIZER = 0x420A7C


def identify(case, ca, compiled, va, native, entries, layer):
    symbols = defaultdict(set)
    for item in entries:
        symbols[item['symbol'].casefold()].add(item['address'])
    dispatcher, = symbols['c3stockvariants._varneg']
    init, = symbols['c3stockvariants.c3stockvariants']
    storage, = symbols['c3stockvariants.changeanyproc']
    parent, = (r for r in read(DONOR / 'proof.json')['functions'] if r['va'] == DISPATCH)
    accepted, = (r for r in read(ROOT / 'recovery/accepted.json')['functions'] if r['va'] == DISPATCH)
    assert accepted['ranges'] == [[DISPATCH, DISPATCH + parent['size']]]
    assert (DONOR / 'proof.json').relative_to(ROOT).as_posix() in accepted['proof_sources']
    edge, = (p for p in parent['patches'] if p['native_target'] == va)
    assert edge['kind'] == 'relative_branch'
    stores = []
    for pe, start, owner, table, expected_hash in (
        (compiled, dispatcher, ca, init, parent['compiled_sha256']),
        (native, DISPATCH, va, INITIALIZER, parent['native_sha256']),
    ):
        assert digest(image_bytes(pe, start, parent['size'])) == expected_hash
        call = start + edge['offset'] - 1
        assert image_bytes(pe, call, 1) == b'\xe8'
        assert call + 5 + int.from_bytes(image_bytes(pe, call + 1, 4), 'little', signed=True) == owner
        assert image_bytes(pe, table + 0x3d, 2) == b'\x89\x15'
        assert relocation_types(pe)[table + 0x3f] == 3
        cell = int.from_bytes(image_bytes(pe, table + 0x3f, 4), 'little')
        assert relocation_types(pe)[owner + 7] == 3
        assert image_bytes(pe, owner + 5, 2) == b'\xff\x15'
        assert int.from_bytes(image_bytes(pe, owner + 7, 4), 'little') == cell
        stores.append(cell)
    assert stores[0] == storage
    instructions = decode(image_bytes(native, va, case['size']), va)
    assert [(i.mnemonic, i.op_str) for i in instructions if i.mnemonic != 'call'] == [
        ('push', 'ebx'), ('mov', 'ebx, eax'), ('mov', 'eax, ebx'), ('mov', 'eax, ebx'), ('pop', 'ebx'), ('ret', '')]
    evidence = dict(dispatcher=DISPATCH, compiled_dispatcher=dispatcher, incoming_call_operand=edge['offset'],
                    native_initializer=INITIALIZER, compiled_initializer=init, storage=stores,
                    abi='The caller passes Dest by reference in EAX. EBX preserves it across ChangeAnyProc; _VarNeg receives the same address.')
    return (), (), {dispatcher: DISPATCH, storage: stores[1]}, evidence


def main(install):
    assert not sys.flags.optimize
    current = read(PROJECT / 'project.json')
    seed, = (r for r in current['pascal_layers'] if r.get('module') == 'stock-variant-operators-20261121')
    layer = {k: v for k, v in seed.items() if k not in EXCLUDED}
    src = base.SOURCE.as_posix()
    assert (PROJECT / src).read_bytes() == base.STOCK.read_bytes().replace(b'unit Variants;', b'unit C3StockVariants;', 1)
    targets = read(HERE / 'cases.json')['targets']
    assert targets == [dict(method='NegateAny', size=20, va=0x41fd34)]
    va, size = targets[0]['va'], targets[0]['size']
    label = 'C3StockVariants.NegateAny'
    source_path = PROJECT / src
    file = HERE / 'proof.json'
    self_ref = file.relative_to(ROOT).as_posix()
    ledger = read(ROOT / 'recovery/accepted.json')
    occupied = [(a, b) for r in ledger['functions'] if self_ref not in r['proof_sources'] for a,b in r['ranges']]
    installed = [current['pascal'], *current['pascal_layers']]
    occupied.extend((r['va'], r['va']+r['size']) for old in installed if old.get('module') != HERE.name for r in old['functions'])
    assert not any(a < va+size and va < b for a,b in occupied)
    _, owners, spans, _ = names_and_bounds()
    assert owners[va] == va+size and not any(a < va+size and va < b and owner != va for a,b,owner in spans)
    historical = ROOT / 'decomp/reference/native_ranges.json'
    chunks = read(historical)['ranges'][str(va)]['chunks']
    assert chunks == [dict(start=va, end=va+size)]
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    with TemporaryDirectory(prefix='neg-any-', dir=ROOT/'.local') as tmp:
        work = Path(tmp) / 'carrier'
        compiled, text = base.shared.compile_owned(base.helper, work, layer)
        entries = base.map_entries(text, compiled)
        mapped = base.MapBounds(text, compiled, entries).for_unit('c3stockvariants')
        ca, = (a for a,m in mapped.items() if m['name'].casefold() == 'negateany')
        source = base.engine.declarations.source_owner(base.engine.declarations.source_index(work/src),
            base.engine.line_tables(text,compiled)['c3stockvariants'], label.casefold(), ca, size)
        assert source['parent'] is None and source['declaration'].casefold() == 'procedure negateany(var dest: tvardata);'
        _, _, bindings, witness = identify(targets[0],ca,compiled,va,native,entries,layer)
        code, _, graph = frames.bounded(compiled, ca, mapped[ca]['upper_bound'], ())
        raw, _, native_graph = frames.bounded(native, va, va+size, ())
        assert len(code) == len(raw) == size
        patches = prove_body(code, ca, compiled, raw, va, native, bindings)
        assert {p['offset'] for p in patches} == {7,14}
        link = dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=digest(code),
                    native_sha256=digest(raw),patches=patches,instruction_sizes=[i.size for i in decode(code,ca)],
                    compiled_finally_handlers=[])
        assert replay_link(code, ca, compiled, va, link) == raw
    rec = dict(unit='C3StockVariants', name='NegateAny', map_symbol=label, va=va, size=size,
               indexed_bytes=size,baseline_sha256=digest(raw),file_offset=native.get_offset_from_rva(va-current['image_base']),
               instructions=len(link['instruction_sizes']),link_proof=link)
    layer.update(module=HERE.name,origin='recovered_pascal',functions=[rec],claim='Stock Variants Any negation and callback storage.')
    details = dict(link,va=va,symbol=label,status='full_pascal_exact',source=dict(source,path=src),code=code.hex(),native=raw.hex(),
                   graph=graph,native_graph=native_graph,native_chunks=chunks,indexed_bytes=size,outside_index_bytes=0,ownership=witness)
    proof = dict(module=HERE.name,accepted_count=1,full_native_bytes=size,indexed_bytes=size,outside_index_bytes=0,
                 functions=[details],pins=dict(binary_sha256=BASELINE,index_sha256=digest(historical.read_bytes())),
                 runtime_tested=False,source_edit_tested=False)
    dependencies = [Path(__file__), HERE/'cases.json', DONOR/'proof.json', source_path, base.STOCK, INDEX, IDR, historical,
                    Path(frames.__file__), ROOT/'tools/recovery_carriers.py', ROOT/'tools/recovery_compile_group.py',
                    ROOT/'decomp/toolchain/c3/address_link.py', ROOT/'decomp/experiments/save-replay-38/carrier_compile.py',
                    EXPERIMENTS/'cadencer-subscriber-properties-20261121/pascal_batch.py']
    pins = read(EXPERIMENTS/'stock-variant-operators-20261121/inputs-sha256.json')
    pins = dict(pins, **{p.relative_to(ROOT).as_posix():digest(p.read_bytes()) for p in dependencies})
    pins.update({'decomp/recovered/'+r['path']:r['sha256'] for r in layer['sources']})
    prior = [x for x in installed if x.get('module') == HERE.name]
    if install:
        assert not prior and not file.exists()
        current['pascal_layers'].append(layer)
        file.write_bytes(base.encode(proof))
        (HERE/'inputs-sha256.json').write_bytes(base.encode(pins))
        (PROJECT/'project.json').write_bytes(base.v.ENC(current))
    else:
        assert prior == [layer] and read(file) == proof and read(HERE/'inputs-sha256.json') == pins
    print('Verified NegateAny: 20 unique bytes, 8 instructions, 2 operand bindings',flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
