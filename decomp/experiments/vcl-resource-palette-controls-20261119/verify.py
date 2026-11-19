"""Verify bitmap palette, focus and grid operations using typed resources."""
import argparse
from collections import defaultdict
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
sys.path.insert(0, str(HERE))
from trial import digest, forms, prepare, read, require, save, strict, symbols, v
from call_bindings import import_thunks, requests
from address_link import address_fields, relocation_types, resource_string_identity

IDR = tuple(HERE.parent / relative for relative in (
    'fast-vcl-129/native-identities.map', 'terra-vcl-20261116-c/native-idr-evidence.map',
    'fast-script-98aa/native-idr-evidence.map', 'ui-synedit-20261116c/native-identities.map',
    'ui-unicode-20261116c/native-identities.map', 'fast-rtl-123/native-identities.map',
))
SOURCE_CHECK = HERE.parent / 'network-sockets-20261115/verify.py'
loader = importlib.util.spec_from_file_location('_shared_controls_source', SOURCE_CHECK)
source_check = importlib.util.module_from_spec(loader)
loader.loader.exec_module(source_check)

RETAINED = HERE.parent / 'vcl-retained-window-storage-20261119/retained.py'
retained = v.load('_dock_capture_retained', RETAINED).retained


WINDOWS_SOURCE = ROOT / 'decomp/reference/delphi7/Source/Rtl/Win/Windows.pas'


def palette_resources(compiled, native, blocks, mapped):
    images = compiled, native
    reloc = tuple(relocation_types(image) for image in images)
    requested = set()
    for ca, code, va, raw in blocks.values():
        terms = []
        for image, start, blob in zip(images, (ca, va), (code, raw)):
            terms.append({(field.offset, field.width, field.kind): field.target
                          for field in address_fields(v.decode(blob, start), start, image)})
        left, right = terms
        requested.update((left[site], right[site]) for site in left.keys() & right.keys()
                         if site[2] == 'image_memory')
    for ca, va in sorted(requested):
        if [r.get(at) for r, at in zip(reloc, (ca, va))] != [3, 3]:
            continue
        sections = [image.get_section_by_rva(at - image.OPTIONAL_HEADER.ImageBase)
                    for image, at in zip(images, (ca, va))]
        if any(section is None or section.Characteristics & 0x20000000 for section in sections):
            continue
        descriptors = tuple(int.from_bytes(v.image_bytes(image, at, 4), 'little') for image, at in zip(images, (ca, va)))
        left, right = (resource_string_identity(image, addr) for image, addr in zip(images, descriptors))
        if left and right and left[0] in mapped[2, 'sysinit.hinstance'] and right[0] == 0x8FD668 and left[1] == right[1]:
            yield ca, va, dict(kind='complete resource descriptor and translations', compiled=ca, native=va,
                compiled_descriptor=descriptors[0], native_descriptor=descriptors[1], translations=left[1])

    frozen = read(forms.FROZEN)
    for row in frozen['native_boundaries']:
        if row.get('kind') != 'named_exception_class_cell':
            continue
        pair = row['compiled_cell'], row['native_cell']
        if pair not in requested:
            continue
        headers = v.s.class_identity(compiled, native, row['name'])
        require(headers == (row['compiled_vmt'], row['native_vmt']), 'Exception class VMT changed')
        for image, field_types, cell, header in zip(images, reloc, pair, headers):
            require(field_types.get(cell) == 3 and v.s.ptr(image, cell) == header and
                    v.s.ptr(image, header - 40) == row['instance_size'], 'Exception class reference changed')
        yield pair[0], pair[1], row

    if 'Graphics.TBitmap.WriteStream' not in blocks:
        return
    source = (v.D / 'recovered/pascal-vcl-142/Graphics.pas').read_text(encoding='latin1')
    require('PalSize: array [Boolean] of Byte = (sizeof(TRGBQuad), sizeof(TRGBTriple));' in source and
            'Stream.WriteBuffer(Colors, ColorCount * PalSize[FOS2Format]);' in source, 'Palette source changed')
    win = WINDOWS_SOURCE.read_text(encoding='latin1')
    sizes = tuple(re.search(fr'tagRGB{suffix} = packed record(.*?)end;', win, re.S)[1].count(': Byte;')
                  for suffix in ('QUAD', 'TRIPLE'))
    require(sizes == (4, 3), 'Changed packed Windows palette records')
    ca, code, va, raw = blocks['Graphics.TBitmap.WriteStream']
    table = []
    for image, field_types, at, body in zip(images, reloc, (ca, va), (code, raw)):
        require(field_types.get(at + 0x286) == 3 and body[0x27D:0x286] == bytes.fromhex('33c08a457033c98a88')
                and body[0x28A:0x28F] == bytes.fromhex('0faf4c2404'), 'Palette index, use or relocation changed')
        address = int.from_bytes(body[0x286:0x28A], 'little')
        section = image.get_section_by_rva(address - image.OPTIONAL_HEADER.ImageBase)
        require(section and section.Name.rstrip(b'\0') == b'DATA' and v.image_bytes(image, address, 2) == bytes(sizes),
                'Changed complete palette table')
        table.append(address)
    require(mapped[2, 'graphics.palsize'] == {table[0]}, 'Named palette table MAP address changed')
    yield table[0], table[1], dict(kind='PalSize packed palette entry widths and indexed WriteStream use',
                       compiled=table[0], native=table[1], values=sizes)


def layer_seed(manifest):
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == v.MODULE]
    return seed


def recover(home, seed, native, index, fresh, selected=None):
    rows = read(HERE / 'forecast.json')['bodies']
    if selected:
        rows = [row for row in rows if row['symbol'] in selected]
        require(len(rows) == len(selected), 'Unknown proof target')
    _, _, manifest, _ = v.s.base.p.inputs()
    compiled, entries, _, _ = prepare(home, manifest, read(forms.FROZEN)['sources'], fresh)
    map_text = (home / v.UNIT / 'build' / (v.ENTRY + '.map')).read_text()
    mapped, idr = symbols(entries)
    for path in IDR:
        for name, addr in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            idr[name.casefold()].add(int(addr, 16))
    units = {row['symbol'].partition('.')[0] for row in rows}
    bounds = {}
    for unit in sorted(units):
        bounds.update(v.code_symbols(map_text, compiled, unit, allow_methods=True))
    consumer_bytes = {}
    for row in rows:
        name, va, size = row['symbol'], row['va'], row['size']
        ca, = mapped[1, name.casefold()]
        consumer_bytes[name] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)
    entry_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            entry_names[entry['address']].add(entry['symbol'].casefold())
    thunk_id = import_thunks(compiled), import_thunks(native)
    pairs, binding_evidence, diagnostics = retained(compiled, native, index, entries, map_text, consumer_bytes)
    require(not diagnostics, f"Unverified retained anchor: {diagnostics}")
    for (ca, va), callers in sorted(requests(consumer_bytes, compiled, native).items()):
        names = [name for name in sorted(entry_names[ca]) if mapped[1, name] == {ca} and idr[name] == {va}]
        left, right = (lookup(address) for lookup, address in zip(thunk_id, (ca, va)))
        if names:
            evidence = dict(kind='unique MAP and native IDR', names=names)
        elif left and left == right:
            evidence = dict(kind='identical import thunk', library=left[0].decode('ascii'),
                            entry=left[1].decode('ascii'))
        else:
            continue
        require(pairs.get(ca, va) == va, 'Conflicting direct branch ownership')
        pairs[ca] = va
        binding_evidence.setdefault(ca, dict(evidence, compiled=ca, native=va, callers=sorted(callers)))
    for ca, va, evidence in palette_resources(compiled, native, consumer_bytes, mapped):
        require(pairs.get(ca, va) == va, 'Conflicting resource identity')
        pairs[ca], binding_evidence[ca] = va, evidence
    result = dict(functions=[], failures={}, bindings={})
    source_hashes = {entry['path']: entry['sha256'] for entry in seed['sources']}
    for item in rows:
        symbol, va, size = item['symbol'], item['va'], item['size']
        try:
            ca, = mapped[1, symbol.casefold()]
            path = item['source_path']
            require(digest(home / path) == source_hashes[path], 'Unpinned carrier implementation')
            source = source_check.source_owner((home / path).parent, symbol, map_text, compiled, ca, size)
            require(source == item['source'], 'MAP points to different Pascal source')
            proof = strict(item, (compiled, native), index, bounds, mapped, idr, pairs, [])
            require(proof['native_sha256'] == item['native_sha256'], 'Native forecast changed')
            proof['source'] = dict(source, path=path)
            result['functions'].append(proof)
        except (AssertionError, ValueError, KeyError, StopIteration) as error:
            result['failures'][symbol] = str(error) or repr(error)
        print(symbol, result['failures'].get(symbol, 'passed'), flush=True)
    bound_operands = {patch['compiled_target'] for proof in result['functions'] for patch in proof['patches']
                      if patch['evidence'] == 'pinned_symbol_binding'}
    for ca, evidence in binding_evidence.items():
        if ca not in bound_operands:
            continue
        if 'report' in evidence:
            context = {key: value for key, value in evidence.items() if key != 'report'}
            evidence = dict(context, witness_sha256=v.sha(v.ENC(evidence['report'])),
                            compiled=ca, native=pairs[ca], witness_count=len(evidence['report']))
        result['bindings'][ca] = evidence
    return result


def inventory():
    prior = HERE.parent / 'controls-paired-20261119/inputs-sha256.json'
    hashes = read(prior)
    for relative, expected in hashes.items():
        require(digest(v.D / relative) == expected, 'Changed dependency: ' + relative)
    paths = (prior, *IDR, HERE / 'verify.py', HERE / 'forecast.json', RETAINED, SOURCE_CHECK, WINDOWS_SOURCE,
             HERE.parent / 'imagelist-construction-20261118/verify.py',
             HERE.parent / 'vcl-dialogs-window-lookup-20261119/verify.py',
             Path(sys.modules[requests.__module__].__file__))
    for path in paths:
        hashes[path.relative_to(v.D).as_posix()] = digest(path)
    return hashes


def admit(home, install):
    pinned_inputs = inventory()
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not install)
    require(not result['failures'], 'A resource or palette method remains unproved')
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='VCL palette output, grid dimensions and resource-backed controls.', functions=[])
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    existing = [entry for entry in layers if entry.get('module') == HERE.name]
    occupied = [(row['va'], row['va'] + row['size']) for entry in layers
                if entry.get('module') != HERE.name for row in entry['functions']]
    report_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(lo < va + size and va < hi for lo, hi in occupied), 'Installed owner overlaps body')
        for entry in ledger:
            if any(lo < va + size and va < hi for lo, hi in entry['ranges']):
                require(entry['va'] == va and entry['ranges'] == [[va, va + size]]
                        and report_path in entry['proof_sources'], 'Ledger owner overlaps body')
        occupied.append((va, va + size))
        layer['functions'].append(dict(unit=row['symbol'].partition('.')[0], name=row['name'],
            map_symbol=row['symbol'], va=va, size=size, indexed_bytes=size,
            instructions=len(row['instruction_sizes']), link_proof=v.proof(row), baseline_sha256=row['native_sha256'],
            file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
    total = sum(row['size'] for row in layer['functions'])
    report = dict(module=HERE.name, functions=result['functions'], bindings=result['bindings'],
                  accepted_count=len(layer['functions']), sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=total, indexed_bytes=total, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    require(inventory() == pinned_inputs, 'Proof inputs changed')
    proof_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    if install:
        require(not existing and not proof_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(pinned_inputs))
    else:
        require(read(pin_path) == pinned_inputs, 'Proof inputs differ')
        require(existing == [layer] and proof_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
    print(f'{len(layer["functions"])} bodies / {total} verified bytes')


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    parser.add_argument('--reuse', action='store_true')
    parser.add_argument('--symbol', action='append')
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('vcl-palette-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    native, index, manifest, _ = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not args.reuse, selected=args.symbol)
    save(home / ('result-' + uuid4().hex[:8] + '.json'), result)


if __name__ == '__main__':
    main()
