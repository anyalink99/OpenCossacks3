"""dvclal-resource-20261203: the RT_RCDATA DVCLAL resource data from its description; ownership, NASM replay, install.

python verify.py [--install] [--inventory INV]
1. Pins (inputs-sha256.json): dvclal.py, physical.py, the description DVCLAL.json, the Delphi 7 SysUtils.pas whose
   AL1s/AL2s classify the key, NASM.
2. Description: the key is a Delphi edition key and its edition (by the RTL's own AL1/AL2 check) is the described one.
3. Placement: the native PE resource directory has exactly one RT_RCDATA/'DVCLAL' entry with one language; its data
   entry (RVA, size) lies inside the file-backed .rsrc section and has the key's size. Native bytes are only compared.
4. Ownership: the interval is outside every chunk row of the manifest view and every installed Pascal body; with
   --inventory (required for --install) every byte is `no_accepted_pascal` in that guarded inventory's physical
   ranges and no owner row of owners.json overlaps it.
5. NASM assembles the generated text to the key; the inverted image patched with it equals the native image; the
   key equals the native bytes.
6. --install writes decomp/recovered/dvclal_resource_01/<va>.asm, appends the row, packs the manifest and writes
   proof.json; then the adapter's owners must account for the 16 bytes.
"""
import argparse
import csv
import json
from pathlib import Path
import struct
import subprocess
import sys
import tempfile

import physical

ROOT = physical.ROOT
REC = ROOT / 'decomp/recovered'
RT_RCDATA = 10


def read(path):
    return (ROOT / path).read_bytes()


def sections(blob):
    pe = struct.unpack_from('<I', blob, 0x3c)[0]
    count = struct.unpack_from('<H', blob, pe + 6)[0]
    opt = struct.unpack_from('<H', blob, pe + 20)[0]
    out = []
    for i in range(count):
        at = pe + 24 + opt + 40 * i
        name = blob[at:at + 8].rstrip(b'\0').decode('latin-1')
        vsize, rva, rsize, raw = struct.unpack_from('<IIII', blob, at + 8)
        out.append((name, rva, vsize, raw, rsize))
    base = struct.unpack_from('<I', blob, pe + 24 + 28)[0]
    rsrc_rva = struct.unpack_from('<I', blob, pe + 24 + 96 + 2 * 8)[0]
    return base, rsrc_rva, out


def resource(blob):
    """(va, file offset, size) of the single RT_RCDATA/'DVCLAL' data entry of the native resource directory."""
    base, rsrc_rva, secs = sections(blob)
    sec = [s for s in secs if s[1] <= rsrc_rva < s[1] + s[2]]
    physical.require(len(sec) == 1 and sec[0][0] == '.rsrc', 'Resource directory outside .rsrc')
    name, rva0, vsize, raw0, rsize = sec[0]
    root = raw0 + rsrc_rva - rva0

    def entries(at):
        named, ids = struct.unpack_from('<HH', blob, at + 12)
        for i in range(named + ids):
            ident, target = struct.unpack_from('<II', blob, at + 16 + 8 * i)
            if ident & 0x80000000:
                p = root + (ident & 0x7fffffff)
                n = struct.unpack_from('<H', blob, p)[0]
                ident = blob[p + 2:p + 2 + 2 * n].decode('utf-16-le')
            yield ident, target

    types = [t for i, t in entries(root) if i == RT_RCDATA]
    physical.require(len(types) == 1 and types[0] & 0x80000000, 'One RT_RCDATA directory')
    names = [t for i, t in entries(root + (types[0] & 0x7fffffff)) if i == 'DVCLAL']
    physical.require(len(names) == 1 and names[0] & 0x80000000, 'One DVCLAL directory')
    langs = list(entries(root + (names[0] & 0x7fffffff)))
    physical.require(len(langs) == 1 and langs[0][0] == 0 and not langs[0][1] & 0x80000000, 'One DVCLAL language 0')
    data_rva, size = struct.unpack_from('<II', blob, root + langs[0][1])
    physical.require(rva0 <= data_rva and data_rva + size <= rva0 + min(vsize, rsize), 'DVCLAL data outside file-backed .rsrc')
    return base + data_rva, raw0 + data_rva - rva0, size


def ownership(manifest, row, inventory):
    a, b = row['file_offset'], row['file_offset'] + row['size']
    taken = [(c['file_offset'], c['file_offset'] + c['size']) for c in manifest['chunks']]
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        taken += [(f['file_offset'], f['file_offset'] + f['size']) for f in layer['functions']]
    physical.require(not any(x < b and a < y for x, y in taken), 'DVCLAL already produced')
    if inventory:
        free = set()
        for r in csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8-sig')):
            if r['source_availability'] == 'no_accepted_pascal':
                free.update(range(int(r['file_start'], 16), int(r['file_end'], 16)))
        physical.require(all(x in free for x in range(a, b)), 'DVCLAL bytes not free in the guarded inventory')
        for o in json.loads((Path(inventory) / 'owners.json').read_bytes()):
            if o.get('file_offset') is not None and o.get('size'):
                physical.require(not (o['file_offset'] < b and a < o['file_offset'] + o['size']),
                                 'DVCLAL bytes owned in the guarded inventory')


def main(install, inventory=None):
    physical.pins(read)
    current = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    physical.require(physical.digest(native) == current['original_sha256'], 'Wrong game image')
    installed = bool(physical.mine(current))
    prior = physical.prior_manifest(read, current) if installed else current
    physical.require(inventory or not install, '--install requires --inventory')
    desc, key = physical.dvclal.load(read)
    va, file_offset, size = resource(native)
    physical.require(size == len(key), 'DVCLAL size differs from the description')
    row, assembly, key = physical.row(read, va, file_offset)
    ownership(prior, row, inventory if not installed else None)
    physical.require(native[file_offset:file_offset + size] == key, 'Described DVCLAL key differs from native')
    with tempfile.TemporaryDirectory(prefix='dvclal-') as tmp:
        src = Path(tmp) / 'chunk.asm'
        src.write_bytes(assembly)
        subprocess.run([str(REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', str(src), '-o', str(Path(tmp) / 'chunk.bin')],
                       check=True, capture_output=True)
        out = (Path(tmp) / 'chunk.bin').read_bytes()
    damaged = bytearray(native)
    damaged[file_offset:file_offset + size] = bytes(x ^ 255 for x in native[file_offset:file_offset + size])
    physical.require(len(out) == size, 'Assembled size differs')
    damaged[file_offset:file_offset + size] = out
    physical.require(bytes(damaged) == native, 'Assembled DVCLAL does not restore the native image')
    report = dict(native_sha256=physical.digest(native), physical_bytes=size, edition=desc['edition'],
                  resource=dict(type=RT_RCDATA, name='DVCLAL', language=0, va=va, file_offset=file_offset, size=size),
                  intervals=[row])
    proof = ROOT / physical.EXP / 'proof.json'
    sys.path.insert(0, str(ROOT / 'tools'))
    from project_manifest import encode, pack
    if install:
        physical.require(not installed, 'dvclal-resource already installed')
        (REC / physical.PREFIX).mkdir(exist_ok=True)
        physical.require(not (REC / row['source']).exists(), 'Existing assembly ' + row['source'])
        (REC / row['source']).write_bytes(assembly)
        (REC / 'project.json').write_bytes(encode(dict(prior, chunks=prior['chunks'] + [row])))
        pack(REC)
        proof.write_bytes(encode(report))
    physical.require(json.loads(proof.read_bytes()) == json.loads(encode(report)), 'Different dvclal-resource proof')
    owned = physical.owners(read, json.loads(read('decomp/recovered/project.json')), native)
    physical.require(sum(r['size'] for r in owned) == size, 'Physical inventory total differs')
    print(json.dumps(dict(bytes=size, edition=desc['edition'], va='%08x' % va, file_offset='%x' % file_offset)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    a = parser.parse_args()
    main(a.install, a.inventory)
