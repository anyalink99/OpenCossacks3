"""Reproduce the reentrancy guard and callback dispatch of SynEdit MouseDown."""
import argparse
import importlib.util
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
BASE = HERE.parent / 'synedit-wordwrap-updates-20261121/verify.py'
SHARD = PROJECT / 'project-manifest/layers/0574-pascal-ui-synedit-20261116c.json'
spec = importlib.util.spec_from_file_location('_mouse_down_base', BASE)
wrap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wrap)
prior, v = wrap.prior, wrap.v
read, sha, image, encode = wrap.read, wrap.sha, wrap.image, wrap.encoded
MODULE, UNIT = HERE.name, 'SynEditKbdHandler'
SYMBOL = UNIT + '.TSynEditKbdHandler.ExecuteMouseDown'
SOURCE = PROJECT / 'pascal-synedit78/upstream' / (UNIT + '.pas')
VA, SIZE, LEFT, RIGHT = 0x8A8988, 150, 0x8A88E8, 0x8A8A20
HANDLER = 0x404D1C


def inputs():
    pins = v.inputs()
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in (BASE, SHARD, Path(__file__).resolve())})
    return pins


def recover(native, index, manifest, binary_pins, home):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, _, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    at = names[SYMBOL]
    bounds = prior.code_symbols(text, compiled, UNIT, allow_methods=True)
    assert [q['symbol'] for q in entries if q['address'] == at and q['segment'] == 1] == [SYMBOL]
    ledger = {row['va']:row for row in read(ROOT/'recovery/accepted.json')['functions']}
    installed = {row['va']:row for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for row in layer['functions']}
    neighbors = []
    for va in (LEFT, RIGHT):
        row, = [row for row in read(SHARD)['functions'] if row['va'] == va]
        assert row == installed[va] and ledger[va]['ranges'] == [[va, va+row['size']]]
        ca, size = names[row['map_symbol']], row['size']
        code, raw = image(compiled, ca, size), image(native, va, size)
        assert prior.replay_link(code, ca, compiled, va, row['link_proof']) == raw
        for patch in row['link_proof']['patches']:
            if patch['evidence'] == 'pinned_symbol_binding':
                a, b = patch['compiled_target'], patch['native_target']
                assert bindings.get(a, b) == b
                bindings[a] = b
        neighbors.append(dict(va=va, compiled_va=ca, size=size, symbol=row['map_symbol'], native_sha256=sha(raw)))
    left, right = neighbors
    upper = right['compiled_va']
    assert {ca for ca in bounds if left['compiled_va'] < ca < upper} == {at}
    assert bounds[at]['upper_bound'] == upper
    assert wrap.alignment(compiled, left['compiled_va'] + left['size'], at) == wrap.alignment(native, LEFT + left['size'], VA)
    assert wrap.alignment(compiled, at + SIZE, upper) == wrap.alignment(native, VA + SIZE, RIGHT)
    assert bindings[names[UNIT+'.TMethodList.GetCount']] == 0x8A8BA8
    assert bindings[names[UNIT+'.TMethodList.GetItem']] == 0x8A8BB8
    handler = names['System.@HandleFinally']
    code, cg = v.b.prior.managed.bounded(compiled, at, upper, handler)
    raw, ng = v.b.prior.managed.bounded(native, VA, RIGHT, HANDLER)
    assert len(code) == len(raw) == SIZE
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans, finally_handlers=(HANDLER,))
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in prior.decode(code, at)], patches=patches, compiled_finally_handlers=[handler])
    assert prior.replay_link(code, at, compiled, VA, link) == raw
    end = VA + SIZE
    chunks = index['ranges'][str(VA)]['chunks']
    indexed = sum(q['end']-q['start'] for q in chunks)
    assert all(VA <= q['start'] < q['end'] <= end for q in chunks)
    assert not any(q['start'] < end and VA < q['end'] for owner, ranges in index['ranges'].items()
                   if int(owner) != VA for q in ranges['chunks'])
    assert not any(q['va'] < end and VA < q['va']+q['size'] for q in installed.values())
    proof_path = (HERE/'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA,end]] and proof_path in q['proof_sources']
               for q in ledger.values() if any(lo < end and VA < hi for lo,hi in q['ranges']))
    seed, = [q for q in manifest['pascal_layers'] if q.get('module') == 'synedit-78']
    row = dict(unit=UNIT, name=SYMBOL.split('.', 1)[1], map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=indexed,
               link_proof=link, instructions=len(link['instruction_sizes']), baseline_sha256=sha(raw),
               file_offset=native.get_offset_from_rva(VA-manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Guarded mouse-down event dispatch and callback cleanup.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                compiled_graph=cg, native_graph=ng, source=prior.source_owner(SYMBOL, at, SIZE, text, compiled, SOURCE),
                neighbors=neighbors, native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=SIZE-indexed,
                status='full_pascal_exact')
    document = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE, indexed_bytes=indexed,
                    outside_index_bytes=SIZE-indexed, sources={q['path']:q['sha256'] for q in seed['sources']},
                    pins={key:value for key,value in binary_pins.items() if key != 'manifest_sha256'},
                    source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, document


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, binary_pins = v.b.base.p.inputs()
    pinned = inputs()
    layer, doc = recover(native, index, manifest, binary_pins, ROOT/'.local'/('md-'+uuid4().hex[:7]))
    assert pinned == inputs()
    proof, inventory = HERE/'proof.json', HERE/'inputs-sha256.json'
    old = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.install:
        assert not old and not proof.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encode(manifest))
        proof.write_bytes(encode(doc))
        inventory.write_bytes(encode(pinned))
    else:
        assert old == [layer] and proof.read_bytes() == encode(doc) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
