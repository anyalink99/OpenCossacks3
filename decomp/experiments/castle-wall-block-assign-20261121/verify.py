"""Reproduce TXWallBlockItem.Assign on the pinned CastleGraph Pascal carrier."""
import argparse
import dataclasses
import importlib.util
import json
from pathlib import Path
import shutil
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
SEED = PROJECT / 'project-manifest/layers/0040-pascal-castle-graph.json'
SCENE = HERE.parent / 'glscene-scene-batch-20261025/build.py'
VMT = HERE.parent / 'save-replay-18/metadata_contract.py'
SOURCE = PROJECT / 'pascal-castle-graph/C3CastleGraph.pas'
META = D / 'reference/delphi_metadata.json'
sys.path.insert(0, str(D / 'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from address_link import address_fields, decode, image_bytes, prove_body, relocation_types, replay_link, sha
from fixed_image import compile_pascal
from graph_link import bounded_body, code_symbols
from library_batch import map_entries

VA, SIZE, LEFT, RIGHT = 0x749484, 63, 0x749434, 0x7494C4
SYMBOL = 'C3CastleGraph.TXWallBlockItem.Assign'
UNIT = 'C3CastleGraph'
CHILDREN = 0x749758
ASSIGN_SLOT = 8


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


scene = load('_castle_scene_abi', SCENE)
vmt = load('_castle_vmt', VMT)


def read(path):
    return json.loads(path.read_bytes())


def encode(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def input_hashes():
    paths = [Path(__file__).resolve(), SEED, SCENE, VMT, META]
    paths.extend(PROJECT / read(SEED)[key]['path'] for key in ('libraries', 'compiler_support'))
    paths.extend(D / 'toolchain/c3' / name for name in (
        'ghidra_rpc_pilot.py', 'address_link.py', 'fixed_image.py', 'graph_link.py', 'library_batch.py'))
    return {path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths}


def compiler(home, seed):
    home.mkdir()
    config = dict(seed)
    for key in ('compiler', 'library_directory'):
        config[key] = str((PROJECT / config[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        config[key] = [dict(row, path=str((PROJECT / row['path']).resolve())) for row in config.get(key, [])]
    for row in seed['sources']:
        target = home / row['path']
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT / row['path'], target)
        assert sha(target.read_bytes()) == row['sha256']
    pe = compile_pascal(home, config)
    text = (home / config['source_directory'] / 'build/GraphProbe.map').read_text()
    return pe, text, map_entries(text, pe)


def anchor(seed, installed, accepted, names, compiled, native, va):
    row, = [q for q in seed['functions'] if q['va'] == va]
    symbol, size = row['map_symbol'], row['size']
    assert installed[va] == row and accepted[va]['ranges'] == [[va, va + size]]
    ca = names[symbol]
    code, raw = image_bytes(compiled, ca, size), image_bytes(native, va, size)
    assert row['baseline_sha256'] == sha(raw)
    assert replay_link(code, ca, compiled, va, row['link_proof']) == raw
    return dict(symbol=symbol, va=va, compiled_va=ca, size=size, native_sha256=sha(raw), source_credit=0)


def virtual_assign(compiled, native, cls, targets):
    result = []
    for pe, target in zip((compiled, native), targets):
        table, = vmt.vmts(pe, cls)
        cell = table + ASSIGN_SLOT
        assert relocation_types(pe).get(cell) == 3 and scene.pointer(pe, cell) == target
        result.append(dict(vmt=table, size=scene.pointer(pe, table - 40), assignment=target, slot=ASSIGN_SLOT))
    assert result[0]['size'] == result[1]['size']
    return dict(name=cls, owners=result, source_credit=0)


def verify_body(native, index, manifest, pins, home, seed):
    compiled, text, entries = compiler(home, seed)
    names = {q['symbol']:q['address'] for q in entries if q['segment'] == 1}
    symbols = code_symbols(text, compiled, UNIT, allow_methods=True)
    at = names[SYMBOL]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    accepted = {q['va']:q for q in ledger}
    installed = {q['va']:q for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for q in layer['functions']}
    left, right, children = [anchor(seed, installed, accepted, names, compiled, native, va)
                             for va in (LEFT, RIGHT, CHILDREN)]
    assert at == left['compiled_va'] + left['size'] and VA == LEFT + left['size']
    assert symbols[at]['upper_bound'] == right['compiled_va'] == at + SIZE + 1
    assert {key for key in symbols if left['compiled_va'] < key < right['compiled_va']} == {at}
    assert [q['symbol'] for q in entries if q['segment'] == 1 and q['address'] == at] == [SYMBOL]
    assert image_bytes(compiled, at + SIZE, 1) == image_bytes(native, VA + SIZE, 1) == b'\x90'
    code, cg = bounded_body(compiled, at, right['compiled_va'], profile='recovery')
    raw, ng = bounded_body(native, VA, RIGHT, profile='recovery')
    assert len(code) == len(raw) == SIZE
    instruction_sets = [decode(data, start) for data, start in ((code, at), (raw, VA))]
    for instructions in instruction_sets:
        virtual, = [q for q in instructions if q.mnemonic == 'call' and q.op_str.startswith('dword ptr')]
        k = instructions.index(virtual)
        assert [(q.mnemonic, q.op_str) for q in instructions[k-3:k+1]] == [
            ('mov', 'edx, dword ptr [edi + 0x14]'), ('mov', 'eax, dword ptr [ebx + 0x14]'),
            ('mov', 'ecx, dword ptr [eax]'), ('call', 'dword ptr [ecx + 8]')]
    body_owner = virtual_assign(compiled, native, 'TXWallBlockItem', (at, VA))
    child_assignment = virtual_assign(compiled, native, 'TXWallBlockCollection', (children['compiled_va'], CHILDREN))
    source_lines = SOURCE.read_text(encoding='latin1').splitlines()
    decl, = [ln for ln, line in enumerate(source_lines, 1) if line == 'procedure TXWallBlockItem.Assign(Source: TPersistent);']
    assert 'Children.Assign(TXWallBlockItem(Source).Children)' in source_lines[decl]
    assert any('Children: TXWallBlockCollection;' in line for line in source_lines)
    lines = sorted({line for pos,line in scene.line_table(text, compiled, UNIT) if at <= pos < at + SIZE})
    assert lines and all(decl <= line <= decl + 1 for line in lines)
    fields = [address_fields(ins, start, pe) for ins, start, pe in zip(instruction_sets, (at, VA), (compiled, native))]
    left_cell, right_cell = (next(field.target for field in rows if field.offset == 11) for rows in fields)
    class_cell = scene.class_cell(compiled, left_cell, native, right_cell)
    assert class_cell['native_class']['name'] == body_owner['name']
    bindings = {left_cell:right_cell, names['System.@IsClass']:0x40470C, names['System.@LStrAsg']:0x405454}
    for ca, va in bindings.items():
        if ca == left_cell:
            assert relocation_types(compiled).get(ca) == relocation_types(native).get(va) == 3
        else:
            assert any(q['compiled_target'] == ca and q['native_target'] == va
                       for r in seed['functions'] for q in r.get('link_proof', {}).get('patches', []))
    patches = prove_body(code, at, compiled, raw, VA, native, bindings)
    proof = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                 instruction_sizes=[q.size for q in instruction_sets[0]], patches=patches, compiled_finally_handlers=[])
    assert replay_link(code, at, compiled, VA, proof) == raw
    end = VA + SIZE
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    assert not any(q['va'] < end and VA < q['va'] + q['size'] for q in installed.values())
    assert not any(q['start'] < end and VA < q['end'] for r in index['ranges'].values() for q in r['chunks'])
    assert all(q['va'] == VA and q['ranges'] == [[VA, end]] and proof_path in q['proof_sources']
               for q in ledger if any(lo < end and VA < hi for lo, hi in q['ranges']))
    row = dict(unit=UNIT, name=SYMBOL.split('.', 1)[1], map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=0,
               instructions=len(proof['instruction_sizes']), link_proof=proof, baseline_sha256=sha(raw),
               file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Typed wall-block virtual assignment and child-collection dispatch.',
                 origin='recovered_pascal', functions=[row])
    graph = lambda value: value if isinstance(value, dict) else [dataclasses.asdict(q) for q in value]
    body = dict(**proof, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                compiled_graph=graph(cg), native_graph=graph(ng), owner_bounds=[left, right], class_reference=class_cell,
                body_owner=body_owner, child_assignment=child_assignment, source_lines=lines,
                indexed_bytes=0, outside_index_bytes=SIZE, native_chunks=[], status='full_pascal_exact')
    document = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE,
                    indexed_bytes=0, outside_index_bytes=SIZE,
                    sources={q['path']:q['sha256'] for q in seed['sources']},
                    pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
                    source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, document


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = pilot.inputs()
    shard = read(SEED)
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == shard['module']]
    for key in ('libraries', 'compiler_support'):
        path = PROJECT / shard[key]['path']
        assert sha(path.read_bytes()) == shard[key]['sha256']
        shard[key] = read(path)
    assert seed == shard
    pinned = input_hashes()
    layer, document = verify_body(native, index, manifest, pins, ROOT / '.local' / ('wall-' + uuid4().hex[:7]), seed)
    assert pinned == input_hashes()
    frozen, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encode(manifest))
        frozen.write_bytes(encode(document))
        inventory.write_bytes(encode(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encode(document) and inventory.read_bytes() == encode(pinned)


if __name__ == '__main__':
    main()
