"""Reproduce the SynEdit highlighter attribute Registry writer."""
import argparse
import importlib.util
import re
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
BASE = HERE.parent / 'synedit-wordwrap-updates-20261121/verify.py'
LAYERS = PROJECT / 'project-manifest/layers'
ANCHORS = {0x8A226C: '0233-pascal-synedit78.json', 0x8A24A0: '0133-pascal-synedit78.json'}
RUNTIME = HERE.parent / 'save-replay-01/runtime_identity.py'
IDR = HERE.parent / 'ui-synedit-20261116c/native-identities.map'
REGISTRY = D / 'reference/delphi7/Source/Rtl/Common/Registry.pas'
spec = importlib.util.spec_from_file_location('_mouse_down_base', BASE)
wrap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wrap)
prior, v = wrap.prior, wrap.v
spec = importlib.util.spec_from_file_location('_registry_abi_shape', RUNTIME)
runtime = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runtime)
read, sha, image, encode = wrap.read, wrap.sha, wrap.image, wrap.encoded
MODULE, UNIT = HERE.name, 'SynEditHighlighter'
SYMBOL = UNIT + '.TSynHighlighterAttributes.SaveToRegistry'
SOURCE = PROJECT / 'pascal-synedit78/upstream' / (UNIT + '.pas')
VA, SIZE, LEFT, RIGHT = 0x8A23A4, 181, 0x8A226C, 0x8A24A0
HANDLER = 0x404D1C


def inputs():
    pins = v.inputs()
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in (BASE, RUNTIME, IDR, REGISTRY, Path(__file__).resolve(),
                               *(LAYERS / name for name in ANCHORS.values()))})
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
        row, = [row for row in read(LAYERS / ANCHORS[va])['functions'] if row['va'] == va]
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
    assert left['va'] + left['size'] < VA < VA + SIZE < RIGHT
    assert left['compiled_va'] + left['size'] < at < at + SIZE < upper
    # Compare the independently named full Delphi service spans. The writer
    # calls these native services with the original Registry object ABI.
    registry_source = REGISTRY.read_text(encoding='latin1')
    assert 'function OpenKey(const Key: string; CanCreate: Boolean): Boolean;' in registry_source
    assert 'procedure WriteInteger(const Name: string; Value: Integer);' in registry_source
    idr = IDR.read_text(encoding='utf-8')
    native_labels = {int(value, 16) for value in re.findall(
        r'^\s*0001:[0-9A-Fa-f]+\s+SynEditHighlighter\.\S+_([0-9A-Fa-f]{8})\s*$', idr, re.M)}
    assert {q for q in native_labels if LEFT < q < RIGHT} == {VA}
    services = []
    for label, va, size in (('OpenKey', 0x44A038, 261), ('WriteInteger', 0x44A534, 19)):
        symbol = 'Registry.TRegistry.' + label
        ca, = {q['address'] for q in entries if q['segment'] == 1 and q['symbol'] == symbol}
        hits = re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+'+re.escape(symbol)+r'_([0-9A-Fa-f]{8})\s*$', idr, re.M)
        assert {int(q, 16) for q in hits} == {va}
        code, raw = image(compiled, ca, size), image(native, va, size)
        assert runtime.normalized(compiled, code, ca) == runtime.normalized(native, raw, va)
        assert bindings.get(ca, va) == va
        bindings[ca] = va
        services.append(dict(symbol=symbol, compiled_va=ca, native_va=va, size=size, native_sha256=sha(raw)))
    handler = names['System.@HandleFinally']
    code, cg = v.b.prior.managed.bounded(compiled, at, upper, handler)
    raw, ng = v.b.prior.managed.bounded(native, VA, RIGHT, HANDLER)
    assert len(code) == len(raw) == SIZE
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans, finally_handlers=(HANDLER,))
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in prior.decode(code, at)], patches=patches, compiled_finally_handlers=[handler])
    assert prior.replay_link(code, at, compiled, VA, link) == raw
    literals = [q for q in patches if q['evidence'].startswith('immortal_ansi_string_')]
    assert len(literals) == 4 and all(VA + SIZE <= q['native_target'] - 8 < RIGHT for q in literals)
    end = VA + SIZE
    chunks = index['ranges'].get(str(VA), {}).get('chunks', [])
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
    layer = dict(seed, module=MODULE, claim='Write original highlighter attributes through the pinned Registry API.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                compiled_graph=cg, native_graph=ng, source=prior.source_owner(SYMBOL, at, SIZE, text, compiled, SOURCE),
                neighbors=neighbors, retained_services=services, native_chunks=chunks, indexed_bytes=indexed, outside_index_bytes=SIZE-indexed,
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
    layer, doc = recover(native, index, manifest, binary_pins, ROOT/'.local'/('attr-'+uuid4().hex[:7]))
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
