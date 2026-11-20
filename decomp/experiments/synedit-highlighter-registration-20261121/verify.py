"""Verify the source registration path for SynEdit's owned highlighter list."""
import argparse
import dataclasses
import importlib.util
from pathlib import Path
import struct
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
PAIR = HERE.parent / 'synedit-wordwrap-more-20261117/verify.py'
OBSERVATION = HERE.parent / 'synedit-module-20261120/verify.py'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


prior = load('_synedit_register', PAIR)
sys.path.insert(0, str(OBSERVATION.parent))
obs = load('_synedit_register_observer', OBSERVATION)
v = prior.v
read, sha, image, encoded = prior.read, prior.sha, prior.image_bytes, prior.encoded
UNIT = 'SynEditHighlighter'
SOURCE = PROJECT / 'pascal-synedit78/upstream/SynEditHighlighter.pas'
VA, SIZE, UPPER = 0x8A1728, 39, 0x8A1750
SYMBOL = UNIT + '.RegisterPlaceableHighlighter'
NATIVE_HANDLER = 0x404D1C


def inputs():
    pins = v.inputs()
    for path in (Path(__file__).resolve(), PAIR, OBSERVATION, obs.TABLE_WITNESS):
        pins[path.relative_to(D).as_posix()] = sha(path.read_bytes())
    return pins


def verify_storage(compiled, native, names, input_bindings):
    symbols = (UNIT + '.' + UNIT, UNIT + '.Finalization', UNIT + '.G_PlaceableHighlighters')
    pair = [(compiled, *(names[symbol] for symbol in symbols)), (native, 0x8A2C3C, 0x8A2BF8, 0x905460)]
    facts = []
    for pe, init, fini, cell in pair:
        relocs = obs.relocation_types(pe)
        slots = [pos for pos, kind in relocs.items() if kind == 3 and relocs.get(pos + 4) == 3
                 and image(pe, pos, 8) == struct.pack('<II', init, fini)]
        table, = slots
        count = cell - 4
        obs.writable_zero(pe, count, cell + 4)
        creator = obs.tables.one(pe, init + 16)
        assert creator.mnemonic == 'call'
        class_cell = obs.prior.ptr(pe, init + 12)
        for base, offset, prefix, target in ((init, 2, b'\x83\x2d', count),
                                              (fini, 19, b'\xff\x05', count),
                                              (init, 22, b'\xa3', cell),
                                              (fini, 26, b'\xa1', cell),
                                              (fini, 38, b'\xa3', cell)):
            field = base + offset
            assert image(pe, field - len(prefix), len(prefix)) == prefix and relocs.get(field) == 3
            assert obs.prior.ptr(pe, field) == target
        facts.append(dict(initialization=init, finalization=fini, table=table, counter=count, cell=cell,
                          constructor=creator.operands[0].imm, class_cell=class_cell))
    c, n = facts
    cv, nv = obs.prior.class_identity(compiled, native, 'TSynHighlighterList')
    assert c['class_cell'] == cv - 76 and n['class_cell'] == nv - 76
    assert input_bindings[c['constructor']] == n['constructor'] == 0x8A16B4
    bindings = dict(input_bindings)
    bindings.update({c[key]:n[key] for key in ('cell', 'counter', 'class_cell')})
    for role, size in (('initialization', 27), ('finalization', 65)):
        a, b = c[role], n[role]
        code, raw = image(compiled, a, size), image(native, b, size)
        patches = prior.prove_body(code, a, compiled, raw, b, native, bindings, finally_handlers=(NATIVE_HANDLER,))
        c[role + '_sha256'], n[role + '_sha256'] = sha(code), sha(raw)
        assert patches
    return facts, bindings


def recover(native, index, manifest, pins, home):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, _, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    storage, bindings = verify_storage(compiled, native, names, bindings)
    registration = obs.Bindings()
    obs.registration_binding(compiled, native, names, registration)
    at = names[SYMBOL]
    assert registration.pairs()[at] == VA
    source = SOURCE.read_text(encoding='latin1')
    assert 'G_PlaceableHighlighters := TSynHighlighterList.Create;' in source and 'G_PlaceableHighlighters.Free;' in source
    bounds = prior.code_symbols(text, compiled, UNIT, allow_methods=True)
    assert [row['symbol'] for row in entries if row['address'] == at and row['segment'] == 1] == [SYMBOL]
    code, cg = prior.bounded_body(compiled, at, bounds[at]['upper_bound'], profile='recovery')
    raw, ng = prior.bounded_body(native, VA, UPPER, profile='recovery')
    assert len(code) == len(raw) == SIZE
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans)
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code),
                native_sha256=sha(raw), instruction_sizes=[q.size for q in prior.decode(code, at)],
                patches=patches, compiled_finally_handlers=[])
    assert prior.replay_link(code, at, compiled, VA, link) == raw
    end = VA + SIZE
    chunks = index['ranges'][str(VA)]['chunks']
    assert chunks == [dict(start=VA, end=end)]
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA, end]] and proof_path in q['proof_sources']
               for q in read(ROOT / 'recovery/accepted.json')['functions']
               if any(a < end and VA < b for a, b in q['ranges']))
    assert not any(q['va'] < end and VA < q['va'] + q['size'] for item in [manifest['pascal'], *manifest['pascal_layers']]
                   if item.get('module') != MODULE for q in item['functions'])
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == 'synedit-78']
    row = dict(unit=UNIT, name=SYMBOL.split('.', 1)[1], map_symbol=SYMBOL, va=VA, size=SIZE,
               indexed_bytes=SIZE, instructions=len(link['instruction_sizes']), link_proof=link,
               baseline_sha256=sha(raw), file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Source registration of SynEdit highlighter classes.',
                 origin='recovered_pascal', functions=[row])
    graph = lambda value: value if isinstance(value, dict) else [dataclasses.asdict(q) for q in value]
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(),
                native=raw.hex(), compiled_graph=graph(cg), native_graph=graph(ng), native_chunks=chunks,
                indexed_bytes=SIZE, outside_index_bytes=0, status='full_pascal_exact',
                source=prior.source_owner(SYMBOL, at, SIZE, text, compiled, SOURCE),
                registration=registration.grounds(at))
    document = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE,
                    indexed_bytes=SIZE, outside_index_bytes=0, retained_storage=storage,
                    sources={q['path']:q['sha256'] for q in seed['sources']},
                    pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
                    runtime_tested=False, source_edit_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, document


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = v.b.base.p.inputs()
    pinned = inputs()
    layer, document = recover(native, index, manifest, pins, ROOT / '.local' / ('reg-' + uuid4().hex[:7]))
    assert pinned == inputs()
    frozen, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encoded(manifest))
        frozen.write_bytes(encoded(document))
        inventory.write_bytes(encoded(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encoded(document) and inventory.read_bytes() == encoded(pinned)


if __name__ == '__main__':
    main()
