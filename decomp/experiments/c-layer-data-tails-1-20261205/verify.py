"""c-layer-data-tails-1-20261205: fresh C compile, relocation and ownership checks, NASM replay, install.

python verify.py [--install] [--inventory INV]
1. Pins (inputs-sha256.json): this family's files, the C producers (toolchain), every C source of both layers.
2. Both accepted recovered_c layers (c-zlib104-core-20261124, c-jpeg6b-core-20261123) are compiled afresh from the
   manifest's layer settings by their own producers; each whole compiled _DATA segment must equal the native bytes,
   and its absolute fixups must be exactly the native HIGHLOW relocations inside the segment.
3. Every gap of selection.json: inside one segment, bytes == compiled bytes == native, relocated fields recorded
   exactly and wholly inside the gap or wholly outside it, outside every chunk row and installed body of the manifest
   view. With --inventory (required for --install): each gap is one inventory row, unowned (or owned by this batch).
4. Each chunk is assembled by NASM from the generated text and must restore the inverted native bytes.
5. --install writes decomp/recovered/c_layer_data_tails_01/*.asm, the manifest rows and proof.json.
"""
import argparse
import csv
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import physical
import compiled as C

ROOT = physical.ROOT
REC = ROOT / 'decomp/recovered'
NO_WINDOW = 0x08000000


def read(path):
    return (ROOT / path).read_bytes()


def check_compile(comp, native_pe):
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    from address_link import image_bytes, relocation_types
    relocs = relocation_types(native_pe)
    out = {}
    for module, c in comp.items():
        base, size = c['base'], len(c['image'])
        physical.require(c['image'] == image_bytes(native_pe, base, size), 'Compiled _DATA differs from native: ' + module)
        native_fields = sorted(a for a, t in relocs.items() if base <= a < base + size)
        physical.require(all(relocs[a] == 3 for a in native_fields), 'Non-HIGHLOW relocation in ' + module)
        physical.require(native_fields == c['absolute'], 'Relocations differ from compiled fixups: ' + module)
        out[module] = dict(va=base, size=size, sha256=physical.digest(c['image']), absolute_fields=len(c['absolute']))
    return out


def check_selection(comp, selection, native):
    for g in selection:
        c = comp[g['layer']]
        lo = c['base']
        va, n = g['va'], g['size']
        payload = c['image'][va - lo:va - lo + n]
        physical.require(lo <= va and va + n <= lo + len(c['image']) and payload.hex() == g['hex'],
                         'Gap bytes differ from the compiled segment: %08x' % va)
        physical.require(native[g['file_offset']:g['file_offset'] + n] == payload, 'Native differs: %08x' % va)
        physical.require(C.locate(comp, g['layer'], va) == (g['object'], g['object_offset']), 'Object differs: %08x' % va)
        inside = [f for f in c['absolute'] if va <= f < va + n]
        physical.require(inside == g['absolute'] and all(f + 4 <= va + n for f in inside), 'Relocated field split: %08x' % va)
        physical.require(not any(f < va < f + 4 for f in c['absolute']), 'Relocated field split at start: %08x' % va)


def check_inventory(directory, selection, installed):
    ranges = list(csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((Path(directory) / 'owners.json').read_bytes())
    starts = {int(r['file_start'], 16): i for i, r in enumerate(ranges)}
    for g in selection:
        i = starts.get(g['file_offset'])
        physical.require(i is not None and int(ranges[i]['file_end'], 16) == g['file_offset'] + g['size'],
                         'Gap is not one inventory row: %08x' % g['va'])
        if installed:
            own = owners[int(ranges[i]['owner_id'])]
            physical.require(own.get('evidence') == physical.EXP + 'proof.json', 'Gap not owned by this batch: %08x' % g['va'])
        else:
            physical.require(ranges[i]['source_availability'] == 'no_accepted_pascal', 'Gap already owned: %08x' % g['va'])


def main(install, inventory):
    physical.pins(read)
    current = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    physical.require(physical.digest(native) == current['original_sha256'], 'Wrong game image')
    installed = any(c['source'].startswith(physical.PREFIX) for c in current['chunks'])
    prior = physical.prior_manifest(read, current) if installed else current
    physical.require(inventory or not install, '--install requires --inventory')
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    from address_link import load_pe
    comp = C.compile_all(prior)
    segments = check_compile(comp, load_pe(native))
    selection = json.loads(read(physical.EXP + 'selection.json'))
    check_selection(comp, selection, native)
    if inventory:
        check_inventory(inventory, selection, installed)
    generated = physical.chunks(read, prior)
    section = [s for s in prior['sections'] if s['name'] == 'DATA'][0]
    lo, hi = section['raw_offset'], section['raw_offset'] + min(section['raw_size'], section['virtual_size'])
    taken = [(c['file_offset'], c['file_offset'] + c['size']) for c in prior['chunks']]
    for layer in [prior['pascal'], *prior['pascal_layers']]:
        taken += [(f['file_offset'], f['file_offset'] + f['size']) for f in layer['functions']]
    damaged = bytearray(native)
    with tempfile.TemporaryDirectory(prefix='cldt-') as tmp:
        for row, assembly, fields in generated:
            a, b = row['file_offset'], row['file_offset'] + row['size']
            physical.require(lo <= a and b <= hi, 'Outside file-backed DATA: ' + row['source'])
            physical.require(not any(x < b and a < y for x, y in taken), 'Already produced: ' + row['source'])
            src = Path(tmp) / 'chunk.asm'
            src.write_bytes(assembly)
            subprocess.run([str(REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', str(src), '-o', str(Path(tmp) / 'chunk.bin')],
                           check=True, capture_output=True, creationflags=NO_WINDOW)
            out = (Path(tmp) / 'chunk.bin').read_bytes()
            damaged[a:b] = bytes(x ^ 255 for x in native[a:b])
            physical.require(len(out) == row['size'], 'Assembled size differs: ' + row['source'])
            damaged[a:b] = out
    physical.require(bytes(damaged) == native, 'Assembled chunks do not restore the native image')
    report = dict(native_sha256=physical.digest(native), physical_bytes=sum(g['size'] for g in selection),
                  gaps=len(selection), intervals=[r for r, _, _ in generated], segments=segments,
                  layer_settings_sha256={k: physical.layer_digest(v) for k, v in physical.layers(prior).items()},
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    proof = ROOT / physical.EXP / 'proof.json'
    sys.path.insert(0, str(ROOT / 'tools'))
    from project_manifest import encode, pack
    if install:
        physical.require(not installed, 'c-layer-data-tails already installed')
        (REC / physical.PREFIX).mkdir(exist_ok=True)
        for row, assembly, _ in generated:
            physical.require(not (REC / row['source']).exists(), 'Existing assembly ' + row['source'])
            (REC / row['source']).write_bytes(assembly)
        current = dict(prior, chunks=prior['chunks'] + [r for r, _, _ in generated])
        (REC / 'project.json').write_bytes(encode(current))
        pack(REC)
        proof.write_bytes(encode(report))
    physical.require(json.loads(proof.read_bytes()) == json.loads(encode(report)), 'Different c-layer-data-tails proof')
    owned = physical.owners(read, json.loads(read('decomp/recovered/project.json')), native)
    physical.require(sum(r['size'] for r in owned) == report['physical_bytes'], 'Physical inventory total differs')
    print(json.dumps(dict(bytes=report['physical_bytes'], gaps=report['gaps'], chunks=len(generated),
                          segments={k: v['absolute_fields'] for k, v in segments.items()})))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    a = parser.parse_args()
    main(a.install, a.inventory)
