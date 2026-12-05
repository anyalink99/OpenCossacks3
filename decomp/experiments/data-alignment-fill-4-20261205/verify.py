"""data-alignment-fill-4-20261205: DCC32 witness, declared neighbours, ownership, NASM replay, install.

python verify.py [--install] [--inventory INV]
1. Pins (inputs-sha256.json): this family's files, FillWitness.dpr, DCC32 and its RTL library, NASM.
2. DCC32 witness: FillWitness.dpr (typed constants of 1, 2 and 3 bytes, each followed by an Integer typed constant)
   is compiled afresh (detailed MAP); every Integer must start on a four-byte boundary right after the gap, and the
   compiled gap bytes in DATA must be the rule's fill (`8D 40 00`, `8B C0`, `90`).
3. Every gap: 1-3 bytes in the file-backed DATA section, ending on a four-byte boundary, native bytes == the rule's
   fill, outside every chunk row and installed body of the manifest view. With --inventory (required for --install):
   the gap is unowned (or owned by this batch) and the rows right before/after it are owned with the recorded owner
   kind/symbol/evidence of selection.json.
4. Each chunk is assembled by NASM from the generated text and must restore the inverted native bytes.
5. --install writes decomp/recovered/data_alignment_fill_04/*.asm, the manifest rows and proof.json.
"""
import argparse
import csv
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

import physical

ROOT = physical.ROOT
REC = ROOT / 'decomp/recovered'
DCC = REC / 'tools/Delphi7'
NO_WINDOW = 0x08000000


def read(path):
    return (ROOT / path).read_bytes()


def witness():
    import pefile
    with tempfile.TemporaryDirectory(prefix='daf-') as tmp:
        shutil.copy(physical.HERE / 'FillWitness.dpr', tmp)
        r = subprocess.run([str(DCC / 'bin/DCC32.EXE'), '-Q', '-B', '-GD', '-U' + str(DCC / 'lib'), 'FillWitness.dpr'],
                           cwd=tmp, capture_output=True, text=True, creationflags=NO_WINDOW)
        physical.require(r.returncode == 0, 'Witness compile failed: ' + r.stdout[-300:])
        text = (Path(tmp) / 'FillWitness.map').read_text(errors='replace')
        pe = pefile.PE(str(Path(tmp) / 'FillWitness.dll'))
        sec = [s for s in pe.sections if s.Name.rstrip(b'\0') in (b'DATA', b'.data')][0]
        at = {m[2]: int(m[1], 16) for m in re.finditer(r'0002:([0-9A-F]{8})\s+(A[123]|B[123])\b', text)}
        out = {}
        for k in (1, 2, 3):
            lo, hi = at['A%d' % k] + k, at['B%d' % k]
            physical.require(hi % 4 == 0 and hi - lo == 4 - k, 'Witness layout differs for %d' % k)
            got = pe.get_data(sec.VirtualAddress + lo, hi - lo)
            physical.require(got == physical.fill(4 - k), 'Witness fill differs for %d-byte constant' % k)
            out[4 - k] = got.hex()
        pe.close()
    return out


def check_inventory(directory, selection, installed):
    ranges = list(csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((Path(directory) / 'owners.json').read_bytes())
    starts = {int(r['file_start'], 16): i for i, r in enumerate(ranges)}
    for g in selection:
        i = starts.get(g['file_offset'])
        physical.require(i is not None and int(ranges[i]['file_end'], 16) == g['file_offset'] + g['size'],
                         'Gap is not one inventory row: %08x' % g['va'])
        own = owners[int(ranges[i]['owner_id'])]
        if installed:
            physical.require(own.get('evidence') == physical.EXP + 'proof.json', 'Gap not owned by this batch: %08x' % g['va'])
        else:
            physical.require(ranges[i]['source_availability'] == 'no_accepted_pascal', 'Gap already owned: %08x' % g['va'])
        for j, key in ((i - 1, 'prev'), (i + 1, 'next')):
            o = owners[int(ranges[j]['owner_id'])]
            rec = dict(kind=o.get('kind'), symbol=o.get('symbol') or o.get('name') or '',
                       evidence=o.get('evidence') or (o.get('proof_sources') or [''])[0])
            physical.require(rec == g[key] and rec['kind'] in ('source_owned_data', 'installed_pascal'),
                             'Neighbour differs: %08x %s' % (g['va'], key))


def main(install, inventory):
    physical.pins(read)
    current = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    physical.require(physical.digest(native) == current['original_sha256'], 'Wrong game image')
    installed = any(c['source'].startswith(physical.PREFIX) for c in current['chunks'])
    prior = physical.prior_manifest(read, current) if installed else current
    physical.require(inventory or not install, '--install requires --inventory')
    fills = witness()
    selection = json.loads(read(physical.EXP + 'selection.json'))
    if inventory:
        check_inventory(inventory, selection, installed)
    generated = physical.chunks(read, prior)
    section = [s for s in prior['sections'] if s['name'] == 'DATA'][0]
    lo, hi = section['raw_offset'], section['raw_offset'] + min(section['raw_size'], section['virtual_size'])
    taken = [(c['file_offset'], c['file_offset'] + c['size']) for c in prior['chunks']]
    for layer in [prior['pascal'], *prior['pascal_layers']]:
        taken += [(f['file_offset'], f['file_offset'] + f['size']) for f in layer['functions']]
    damaged = bytearray(native)
    with tempfile.TemporaryDirectory(prefix='daf-') as tmp:
        for row, assembly, fields in generated:
            a, b = row['file_offset'], row['file_offset'] + row['size']
            physical.require(lo <= a and b <= hi, 'Outside file-backed DATA: ' + row['source'])
            physical.require(not any(x < b and a < y for x, y in taken), 'Already produced: ' + row['source'])
            for off, symbol, payload in fields:
                physical.require(native[off:off + len(payload)] == payload, 'Rule fill differs from native: ' + symbol)
            src = Path(tmp) / 'chunk.asm'
            src.write_bytes(assembly)
            subprocess.run([str(REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', str(src), '-o', str(Path(tmp) / 'chunk.bin')],
                           check=True, capture_output=True, creationflags=NO_WINDOW)
            out = (Path(tmp) / 'chunk.bin').read_bytes()
            damaged[a:b] = bytes(x ^ 255 for x in native[a:b])
            physical.require(len(out) == row['size'], 'Assembled size differs: ' + row['source'])
            damaged[a:b] = out
    physical.require(bytes(damaged) == native, 'Assembled chunks do not restore the native image')
    report = dict(native_sha256=physical.digest(native), physical_bytes=sum(g['size'] for g in selection), gaps=len(selection),
                  intervals=[r for r, _, _ in generated], witness=fills)
    proof = ROOT / physical.EXP / 'proof.json'
    sys.path.insert(0, str(ROOT / 'tools'))
    from project_manifest import encode, pack
    if install:
        physical.require(not installed, 'data-alignment-fill already installed')
        (REC / physical.PREFIX).mkdir(exist_ok=True)
        for row, assembly, _ in generated:
            physical.require(not (REC / row['source']).exists(), 'Existing assembly ' + row['source'])
            (REC / row['source']).write_bytes(assembly)
        current = dict(prior, chunks=prior['chunks'] + [r for r, _, _ in generated])
        (REC / 'project.json').write_bytes(encode(current))
        pack(REC)
        proof.write_bytes(encode(report))
    physical.require(json.loads(proof.read_bytes()) == json.loads(encode(report)), 'Different data-alignment-fill proof')
    owned = physical.owners(read, json.loads(read('decomp/recovered/project.json')), native)
    physical.require(sum(r['size'] for r in owned) == report['physical_bytes'], 'Physical inventory total differs')
    print(json.dumps(dict(bytes=report['physical_bytes'], gaps=report['gaps'], chunks=len(generated), witness=fills)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    a = parser.parse_args()
    main(a.install, a.inventory)
