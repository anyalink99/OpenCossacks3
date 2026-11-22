"""Prove the exact SynEdit Shift+Tab and selection-deletion helpers."""
import argparse
import csv
import importlib.util
from pathlib import Path
import shutil
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
PAIR = HERE.parent / 'synedit-wordwrap-more-20261117' / 'verify.py'
DEPENDENCIES = {
    0x8AC3B0: '0231-pascal-ui-synedit-20261116c.json',
    0x8B0F58: '0577-pascal-ui-synedit-20261116c.json',
    0x8BB080: '0231-pascal-ui-synedit-20261116c.json',
}
LAYERS = PROJECT / 'project-manifest/layers'
DEPENDENCY_CARRIER = 'pascal-ui-synedit-20261116c'
NATIVE_ENTRIES = HERE.parent / 'native-index-audit-20261116/entries/entries.csv'
spec = importlib.util.spec_from_file_location('_synedit_editing_ownership', PAIR)
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
v = prior.v
SOURCE = PROJECT / 'pascal-synedit78/upstream'
FINALLY = 0x404D1C
PARENT = 0x8B59C8
SLOT = 78 * 4
TARGETS = (
    ('SynEdit.SetSelectedTextEmpty', 0x8B5870, 221, 0x8B5950,
     ((0x6DC, 0x6DC), (0xCF4, 0xD09)), bytes.fromhex('84c0740c55'), bytes.fromhex('59e9')),
    ('SynEdit.TCustomSynEdit.DoShiftTabKey', 0x8BA62C, 521, 0x8BA838,
     ((0x18EA, 0x18EB),), bytes.fromhex('8b45fc'), bytes.fromhex('e9')),
)
read, sha, image, encoded = prior.read, prior.sha, prior.image_bytes, prior.encoded


def inputs():
    records = v.inputs()
    paths = {Path(__file__).resolve(), PAIR, NATIVE_ENTRIES}
    for filename in set(DEPENDENCIES.values()):
        path = LAYERS / filename
        paths.add(path)
        for row in read(path)['sources']:
            source = PROJECT / row['path']
            assert sha(source.read_bytes()) == row['sha256']
            paths.add(source)
    for path in paths:
        records[path.relative_to(D).as_posix()] = sha(path.read_bytes())
    return records


def matched_calls(compiled, native, entries, names, symbols, symbol, va, sites, prefix, suffix):
    parent = names['SynEdit.TCustomSynEdit.ExecuteCommand']
    children = names[symbol], va
    calls = []
    for pe, vmt, outer, target, offsets in zip(
            (compiled, native), v.b.prior.class_identity(compiled, native, 'TCustomSynEdit'),
            (parent, PARENT), children, zip(*sites)):
        cell = vmt + SLOT
        assert v.b.prior.ptr(pe, cell) == outer and v.relocation_types(pe).get(cell) == 3
        addresses = []
        for offset in offsets:
            at = outer + offset
            assert image(pe, at - len(prefix), len(prefix)) == prefix
            assert image(pe, at + 5, len(suffix)) == suffix
            call, = prior.decode(image(pe, at, 5), at)
            assert call.mnemonic == 'call'
            assert call.operands[0].imm == target
            addresses.append(at)
        calls.append(dict(parent=outer, vmt=vmt, slot=SLOT, call_sites=addresses, callee=target))
    assert all(at < symbols[parent]['upper_bound'] for at in calls[0]['call_sites'])
    assert [row['symbol'] for row in entries if row['segment'] == 1 and row['address'] == children[0]] == [symbol]
    return calls


def buffer_coord(compiled, native, names):
    # Delphi passes the two Integer fields in EAX/EDX and the record result
    # address in ECX. Keep the independently indexed BufferCoord entry even
    # though DisplayCoord has the same six instruction bytes.
    src = (SOURCE / 'SynEditTypes.pas').read_text(encoding='latin1')
    assert 'function BufferCoord(AChar, ALine: Integer): TBufferCoord;' in src
    assert 'Result.Char := AChar;' in src and 'Result.Line := ALine;' in src
    at, va = names['SynEditTypes.BufferCoord'], 0x8A1304
    exact = bytes.fromhex('8901895104c3')
    assert at != names['SynEditTypes.DisplayCoord'] and va != 0x8A12FC
    assert image(compiled, at, len(exact)) == image(native, va, len(exact)) == exact
    return dict(symbol='SynEditTypes.BufferCoord', compiled_va=at, native_va=va,
                complete_body_sha256=sha(exact), source_credit=0)


def dependency_carrier(home, manifest):
    # Accepted callees use the UI carrier's source variant. Reproduce it in
    # its own directory and retain its bindings across the shared class ABI.
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == 'ui-synedit-20261116c']
    config = v.b.settings(manifest)
    for key in ('source_directory', 'unit_directories', 'output_image', 'entry_point', 'compiler_profile'):
        config[key] = seed[key]
    for row in seed['sources']:
        path = row['path']
        target = home / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PROJECT / path, target)
        assert sha(target.read_bytes()) == row['sha256']
    image_path = home / DEPENDENCY_CARRIER / 'build' / seed['output_image']
    compiled = v.b.base.carrier_compile.compile_carrier(home, config)
    text = image_path.with_suffix('.map').read_text()
    return compiled, v.b.base.b.b.b.map_entries(text, compiled)


def replay_dependencies(compiled, native, entries, other, other_entries, manifest, ledger):
    assert v.b.prior.class_identity(compiled, native, 'TCustomSynEdit')
    assert v.b.prior.class_identity(other, native, 'TCustomSynEdit')
    accepted = {row['va']: row for row in ledger}
    installed = {row['va']: row for layer in manifest['pascal_layers'] for row in layer['functions']}
    for va, filename in DEPENDENCIES.items():
        row, = [row for row in read(LAYERS / filename)['functions'] if row['va'] == va]
        symbol, size = row['map_symbol'], row['size']
        assert row == installed[va] and accepted[va]['ranges'] == [[va, va + size]]
        at, = {entry['address'] for entry in entries if entry['segment'] == 1 and entry['symbol'] == symbol}
        replay_at, = {entry['address'] for entry in other_entries if entry['segment'] == 1 and entry['symbol'] == symbol}
        code, raw = image(other, replay_at, size), image(native, va, size)
        assert row['baseline_sha256'] == sha(raw)
        assert prior.replay_link(code, replay_at, other, va, row['link_proof']) == raw
        yield dict(symbol=symbol, compiled_va=at, dependency_compiled_va=replay_at, native_va=va,
                   size=size, dependency_compiled_sha256=sha(code),
                   native_sha256=sha(raw), manifest=filename, source_credit=0)


def recover(native, index, manifest, pins, home):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, boundaries, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    coord = buffer_coord(compiled, native, names)
    bindings[coord['compiled_va']] = coord['native_va']
    undo, = [row for row in boundaries if row.get('native_va') == 0x8A6A38
             and row.get('ownership') == 'retained native undo service']
    symbols = prior.code_symbols(text, compiled, 'SynEdit', allow_methods=True)
    selected = {q[1] for q in TARGETS}
    with NATIVE_ENTRIES.open(encoding='utf-8', newline='') as stream:
        native_labels = {int(row['address']): row['name'] for row in csv.DictReader(stream)
                         if row['kind'] == 'idr_label' and row['name'].startswith('SynEdit.')
                         and int(row['address']) in selected}
    assert native_labels.keys() == selected
    chunks = {int(va): row['chunks'] for va, row in index['ranges'].items()}
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    other, other_entries = dependency_carrier(home, manifest)
    dependencies = list(replay_dependencies(compiled, native, entries, other, other_entries, manifest, ledger))
    for row in dependencies:
        at, va = row['compiled_va'], row['native_va']
        assert bindings.get(at, va) == va
        bindings[at] = va
    installed = [(r['va'], r['va'] + r['size']) for item in [manifest['pascal'], *manifest['pascal_layers']]
                 if item.get('module') != MODULE for r in item['functions']]
    seed, = [item for item in manifest['pascal_layers'] if item.get('module') == 'synedit-78']
    layer = dict(seed, module=MODULE, origin='recovered_pascal', functions=[],
                 claim='Full managed Pascal selection deletion and Shift+Tab editing bodies.')
    source = (SOURCE / 'SynEdit.pas').read_text(encoding='latin1')
    assert 'procedure TCustomSynEdit.ExecuteCommand' in source and 'procedure SetSelectedTextEmpty;' in source
    assert 'DoShiftTabKey;' in source
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    rows = []
    for symbol, va, size, upper, sites, prefix, suffix in TARGETS:
        at = names[symbol]
        end = va + size
        assert not any(lo < end and va < hi for lo, hi in installed)
        assert all(row['va'] == va and row['ranges'] == [[va, end]] and proof_path in row['proof_sources']
                   for row in ledger if any(lo < end and va < hi for lo, hi in row['ranges']))
        assert not any(ch['start'] < end and va < ch['end'] for owner, intervals in chunks.items()
                       if owner not in selected for ch in intervals)
        assert va in chunks and upper in chunks
        caller = matched_calls(compiled, native, entries, names, symbols, symbol, va, sites, prefix, suffix)
        ch = names['System.@HandleFinally']
        code, compiled_graph = v.b.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], ch)
        raw, native_graph = v.b.prior.managed.bounded(native, va, upper, FINALLY)
        assert len(code) == len(raw) == size
        patches = prior.prove_body(code, at, compiled, raw, va, native, bindings,
                                   spans=spans, finally_handlers=(FINALLY,))
        link = dict(schema=1, native_va=va, compiled_va=at, size=size, compiled_sha256=sha(code),
                    native_sha256=sha(raw), instruction_sizes=[i.size for i in prior.decode(code, at)],
                    patches=patches, compiled_finally_handlers=[ch])
        assert prior.replay_link(code, at, compiled, va, link) == raw
        name = symbol.split('.', 1)[1]
        indexed = sum(max(0, min(end, q['end']) - max(va, q['start'])) for q in chunks[va])
        rows.append(dict(**link, va=va, name=name, symbol=symbol, map_symbol=symbol, indexed_bytes=indexed,
                         outside_index_bytes=size - indexed, native_chunks=chunks[va], code=code.hex(),
                         native=raw.hex(), compiled_graph=compiled_graph, native_graph=native_graph,
                         source=prior.source_owner(symbol, at, size, text, compiled, SOURCE / 'SynEdit.pas'),
                         idr_entry=native_labels[va],
                         owner_calls=caller, status='full_pascal_exact'))
        layer['functions'].append(dict(unit='SynEdit', name=name, map_symbol=symbol, va=va, size=size,
                                       indexed_bytes=indexed, instructions=len(link['instruction_sizes']),
                                       link_proof=link, baseline_sha256=sha(raw),
                                       file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
        print(symbol, size, 'bytes verified', flush=True)
    total, indexed = (sum(row[key] for row in rows) for key in ('size', 'indexed_bytes'))
    proof = dict(module=MODULE, functions=rows, accepted_count=len(rows), full_native_bytes=total,
                 indexed_bytes=indexed, outside_index_bytes=total-indexed,
                 retained_boundaries=[coord, undo, *dependencies],
                 sources={item['path']:item['sha256'] for item in seed['sources']},
                 pins={key:value for key,value in pins.items() if key!='manifest_sha256'},
                 source_edit_tested=False, runtime_tested=False)
    return layer, proof


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument('--install', action='store_true')
    install = args.parse_args().install
    native, index, manifest, pins = v.b.base.p.inputs()
    pinned = inputs()
    layer, proof = recover(native, index, manifest, pins, ROOT / '.local' / ('edit-' + uuid4().hex[:7]))
    assert pinned == inputs()
    frozen, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    old = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    if install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encoded(manifest))
        frozen.write_bytes(encoded(proof))
        inventory.write_bytes(encoded(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encoded(proof) and inventory.read_bytes() == encoded(pinned)


if __name__ == '__main__':
    main()
