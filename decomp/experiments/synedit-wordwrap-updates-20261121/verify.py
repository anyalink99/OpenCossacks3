"""Prove exact SynEdit WordWrap updates between independently replayed owners."""
import argparse
import csv
import dataclasses
import importlib.util
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
PRIOR = HERE.parent / 'synedit-wordwrap-more-20261117'
MODULE = HERE.name
spec = importlib.util.spec_from_file_location('_wordwrap_updates_prior', PRIOR / 'verify.py')
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
v = prior.v
UNIT = 'SynEditWordWrap'
CLASS = UNIT + '.TSynWordWrapPlugin.'
SOURCE = PROJECT / 'pascal-synedit78/upstream' / (UNIT + '.pas')
NATIVE_ENTRIES = HERE.parent / 'native-index-audit-20261116/entries/entries.csv'
TARGETS = {
    0x8A8EC0: ('DisplayChanged', 24, 0x8A8E88, 0x8A8ED8),
    0x8A90BC: ('LinesDeleted', 128, 0x8A9084, 0x8A913C),
    0x8A91DC: ('LinesPutted', 58, 0x8A913C, 0x8A9218),
}
ANCHOR_SHARDS = (
    '0133-pascal-synedit78.json', '0292-pascal-synedit78.json',
    '0580-pascal-ui-synedit-20261116c.json',
)
ANCHOR_PATHS = [PROJECT / 'project-manifest/layers' / path for path in ANCHOR_SHARDS]
sha = prior.sha
image = prior.image_bytes
read = prior.read
encoded = prior.encoded


def inputs():
    pins = v.inputs()
    paths = [Path(__file__).resolve(), PRIOR / 'verify.py', PRIOR / 'proof.json', NATIVE_ENTRIES, *ANCHOR_PATHS]
    pins.update({path.relative_to(D).as_posix(): sha(path.read_bytes()) for path in paths})
    return pins


def accepted_anchors(compiled, native, names, symbols, manifest, ledger):
    vas = {at for _, _, left, right in TARGETS.values() for at in (left, right)} | {0x8A9274}
    current = {row['va']: row for layer in manifest['pascal_layers'] for row in layer['functions']}
    result = {}
    for path in ANCHOR_PATHS:
        for row in read(path)['functions']:
            va, size = row['va'], row['size']
            if va not in vas:
                continue
            assert va not in result and row == current[va]
            symbol = row['map_symbol']
            at = names[symbol]
            assert symbol.startswith(CLASS) and symbols[at]['upper_bound'] >= at + size
            assert ledger[va]['ranges'] == [[va, va + size]]
            raw, code = image(native, va, size), image(compiled, at, size)
            assert row['baseline_sha256'] == sha(raw)
            assert prior.replay_link(code, at, compiled, va, row['link_proof']) == raw
            result[va] = dict(native_va=va, compiled_va=at, size=size, symbol=symbol,
                              native_sha256=sha(raw), compiled_sha256=sha(code),
                              manifest=path.relative_to(ROOT).as_posix(), source_credit=0)
    assert result.keys() == vas
    return result


def alignment(pe, end, next_start):
    size = next_start - end
    assert size == (-end) % 4
    expected = (b'', bytes.fromhex('90'), bytes.fromhex('8bc0'), bytes.fromhex('8d4000'))[size]
    assert (image(pe, end, size) if size else b'') == expected
    return expected.hex()


def prove(manifest, native, index, pins, home, source_pins):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, _, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    symbols = prior.code_symbols(text, compiled, UNIT, allow_methods=True)
    accepted = read(ROOT / 'recovery/accepted.json')['functions']
    ledger = {row['va']: row for row in accepted}
    anchors = accepted_anchors(compiled, native, names, symbols, manifest, ledger)
    installed = [(row['va'], row['va'] + row['size'])
                 for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for row in layer['functions']]
    bindings.update({row['compiled_va']:row['native_va'] for row in anchors.values()})
    with NATIVE_ENTRIES.open(encoding='utf-8', newline='') as stream:
        idr = {int(row['address']): row['name'] for row in csv.DictReader(stream)
               if row['kind'] == 'idr_label' and row['section'] == 'CODE' and row['name'].startswith('_Unit422.')}

    # ReWrapLine is called by the fully replayed LinesInserted anchor. Its
    # exact CALL field supplies the symbol binding without claiming that body.
    rewrap = names[CLASS + 'ReWrapLine']
    inserted_manifest = ROOT / anchors[0x8A913C]['manifest']
    inserted, = [row for row in read(inserted_manifest)['functions'] if row['va'] == 0x8A913C]
    rewrap_patch, = [p for p in inserted['link_proof']['patches'] if p['compiled_target'] == rewrap]
    assert rewrap_patch['relative'] and rewrap_patch['native_target'] == 0x8A9310
    assert str(0x8A9310) in index['ranges']
    bindings[rewrap] = rewrap_patch['native_target']

    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == 'synedit-78']
    layer = dict(seed, module=MODULE, claim='Source-owned SynEdit WordWrap updates between accepted anchors.',
                 origin='recovered_pascal', functions=[])
    body_proofs = []
    report_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    for va, (label, size, left, right) in TARGETS.items():
        symbol = CLASS + label
        at = names[symbol]
        prior_at, next_at = (anchors[x]['compiled_va'] for x in (left, right))
        assert set(x for x in symbols if prior_at < x < next_at) == {at}
        assert [q['symbol'] for q in entries if q['segment'] == 1 and q['address'] == at] == [symbol]
        assert symbols[at]['upper_bound'] == next_at
        assert set(x for x in idr if left < x < right) == {va}
        left_size = anchors[left]['size']
        assert alignment(compiled, prior_at + left_size, at) == alignment(native, left + left_size, va)
        assert alignment(compiled, at + size, next_at) == alignment(native, va + size, right)
        code, graph = prior.bounded_body(compiled, at, next_at, profile='recovery')
        raw, native_graph = prior.bounded_body(native, va, right, profile='recovery')
        assert len(code) == len(raw) == size
        source = prior.source_owner(symbol, at, size, text, compiled, SOURCE)
        patches = prior.prove_body(code, at, compiled, raw, va, native, bindings, spans=spans)
        link = dict(schema=1, native_va=va, compiled_va=at, size=size, compiled_sha256=sha(code),
                    native_sha256=sha(raw), instruction_sizes=[i.size for i in prior.decode(code, at)],
                    patches=patches, compiled_finally_handlers=[])
        assert prior.replay_link(code, at, compiled, va, link) == raw
        end = va + size
        assert not any(lo < end and va < hi for lo, hi in installed)
        assert all(row['va'] == va and row['ranges'] == [[va, end]] and report_path in row['proof_sources']
                   for row in accepted if any(lo < end and va < hi for lo, hi in row['ranges']))
        assert not any(ch['start'] < end and va < ch['end']
                       for row in index['ranges'].values() for ch in row['chunks'])
        graph_rows = lambda value: value if isinstance(value, dict) else [dataclasses.asdict(x) for x in value]
        body_proofs.append(dict(**link, va=va, symbol=symbol, map_symbol=symbol, name=symbol.split('.', 1)[1],
                                source=source, indexed_bytes=0, native_chunks=[], outside_index_bytes=size,
                                code=code.hex(), native=raw.hex(), native_graph=graph_rows(native_graph),
                                compiled_graph=graph_rows(graph), owner_bounds=[anchors[left], anchors[right]],
                                idr_entry=idr[va], status='full_pascal_exact'))
        layer['functions'].append(dict(unit=UNIT, name=symbol.split('.', 1)[1], map_symbol=symbol,
                                       va=va, size=size, indexed_bytes=0, instructions=len(link['instruction_sizes']),
                                       link_proof=link, baseline_sha256=sha(raw),
                                       file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
        print(symbol, size, 'bytes verified', flush=True)
    total = sum(row['size'] for row in body_proofs)
    document = dict(module=MODULE, functions=body_proofs, accepted_count=len(body_proofs),
                    full_native_bytes=total, indexed_bytes=0, outside_index_bytes=total,
                    sources={row['path']:row['sha256'] for row in seed['sources']},
                    pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
                    retained_rewrapline=dict(source=anchors[0x8A913C], patch=rewrap_patch, source_credit=0),
                    source_edit_tested=False, runtime_tested=False)
    assert source_pins == inputs()
    return layer, document


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = v.b.base.p.inputs()
    sources = inputs()
    layer, document = prove(manifest, native, index, pins, ROOT / '.local' / ('wrap-' + uuid4().hex[:7]), sources)
    proof, hashes = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    current = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if args.install:
        assert not current and not proof.exists() and not hashes.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encoded(manifest))
        proof.write_bytes(encoded(document))
        hashes.write_bytes(encoded(sources))
    else:
        assert current == [layer] and encoded(document) == proof.read_bytes()
        assert encoded(sources) == hashes.read_bytes()


if __name__ == '__main__':
    main()
