"""The DRM-free executable is the Steam reference without its SteamStub wrapper, and the build reproduces it.

    python decomp/experiments/drm-free-reference-20261127/verify.py [--image BUILT.exe]

Checks, from target.json:
  1. both references have their pinned SHA-256 and size;
  2. every section of the DRM-free file is byte-identical to the same section of the Steam file, at the same
     file offset and VA, and the Steam file has exactly one extra section, `.bind`, as its last raw data;
  3. the DRM-free header equals the Steam header with exactly these edits: NumberOfSections - 1, the `.bind` section
     record replaced by the dead record described in target.json, SizeOfImage ending at the last remaining section, AddressOfEntryPoint = the Delphi program entry
     (target.json), whose code is the program block (`push ebp; mov ebp,esp`) calling System.@InitExe;
  4. the same transformation applied to a whole-image build (default decomp/recovered/build/cossacks.exe, which must be
     the byte-exact Steam image) gives the DRM-free file byte for byte;
  5. the primary metric: physically owned bytes inside the DRM-free file (from a physical inventory directory, when
     given with --inventory) over its size.

The wrapper is removed by dropping its section; nothing inside `.bind` is read, decrypted or executed.
"""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TARGET = json.loads((HERE / 'target.json').read_bytes())


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def headers(data):
    pe = struct.unpack_from('<I', data, 0x3C)[0]
    require(data[pe:pe + 4] == b'PE\0\0', 'Not a PE image')
    count = struct.unpack_from('<H', data, pe + 6)[0]
    optional = struct.unpack_from('<H', data, pe + 20)[0]
    opt = pe + 24
    table = opt + optional
    sections = []
    for k in range(count):
        at = table + 40 * k
        name = data[at:at + 8].rstrip(b'\0').decode('ascii')
        vsize, va, rsize, raw = struct.unpack_from('<IIII', data, at + 8)
        sections.append(dict(name=name, record=at, vsize=vsize, va=va, rsize=rsize, raw=raw))
    alignment = struct.unpack_from('<I', data, opt + 32)[0]
    return dict(pe=pe, opt=opt, count=count, sections=sections, alignment=alignment)


def strip_wrapper(data):
    """The Steam image without its wrapper section, with the header edits listed in the module docstring."""
    h = headers(data)
    last = h['sections'][-1]
    require(last['name'] == TARGET['wrapper_section'], 'Wrapper section is not the last section')
    require(last['raw'] + last['rsize'] == len(data), 'Data after the wrapper section')
    out = bytearray(data[:last['raw']])
    struct.pack_into('<H', out, h['pe'] + 6, h['count'] - 1)
    # the release's header keeps a dead record past NumberOfSections: zeroed name and sizes, the wrapper's VA and raw
    # offset, and other characteristics (target.json); loaders ignore records past NumberOfSections
    record = bytearray(40)
    residue = TARGET['residual_section_record']
    struct.pack_into('<I', record, 12, int(residue['virtual_address'], 16))
    struct.pack_into('<I', record, 20, int(residue['pointer_to_raw_data'], 16))
    struct.pack_into('<I', record, 36, int(residue['characteristics'], 16))
    out[last['record']:last['record'] + 40] = record
    remaining = h['sections'][-2]
    end = remaining['va'] + remaining['vsize']
    size = (end + h['alignment'] - 1) // h['alignment'] * h['alignment']
    struct.pack_into('<I', out, h['opt'] + 56, size)
    entry = int(TARGET['delphi_entry_rva'], 16)
    struct.pack_into('<I', out, h['opt'] + 16, entry)
    return bytes(out), entry


def entry_is_program_block(data, entry):
    h = headers(data)
    code = next(s for s in h['sections'] if s['va'] <= entry < s['va'] + s['vsize'])
    require(code['name'] == 'CODE', 'Delphi entry outside CODE')
    at = code['raw'] + entry - code['va']
    require(data[at:at + 3] == b'\x55\x8b\xec', 'Delphi entry is not a program block prologue')


def metric(inventory, size):
    owned = 0
    for row in csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8')):
        lo, hi = int(row['file_start'], 16), int(row['file_end'], 16)
        if row['source_availability'] != 'no_accepted_pascal' and lo < size:
            owned += min(hi, size) - lo
    return owned


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--image', default='decomp/recovered/build/cossacks.exe')
    parser.add_argument('--inventory')
    args = parser.parse_args()
    steam = (ROOT / TARGET['historical']['path']).read_bytes()
    free = (ROOT / TARGET['primary']['path']).read_bytes()
    require(sha(steam) == TARGET['historical']['sha256'] and len(steam) == TARGET['historical']['size'], 'Steam reference differs')
    require(sha(free) == TARGET['primary']['sha256'] and len(free) == TARGET['primary']['size'], 'DRM-free reference differs')
    hs, hf = headers(steam), headers(free)
    require([s['name'] for s in hs['sections']] == [s['name'] for s in hf['sections']] + [TARGET['wrapper_section']],
            'Section lists differ beyond the wrapper')
    for a, b in zip(hs['sections'], hf['sections']):
        require((a['va'], a['vsize'], a['raw'], a['rsize']) == (b['va'], b['vsize'], b['raw'], b['rsize']), 'Section layout differs: ' + a['name'])
        require(steam[a['raw']:a['raw'] + a['rsize']] == free[b['raw']:b['raw'] + b['rsize']], 'Section bytes differ: ' + a['name'])
    derived, entry = strip_wrapper(steam)
    require(derived == free, 'DRM-free file is not the Steam image without its wrapper')
    entry_is_program_block(free, entry)
    image = (ROOT / args.image).read_bytes()
    require(sha(image) == TARGET['historical']['sha256'], 'Whole-image build is not the byte-exact Steam image')
    built, _ = strip_wrapper(image)
    require(sha(built) == TARGET['primary']['sha256'], 'Build does not reproduce the DRM-free image')
    header_edits = sum(x != y for x, y in zip(steam[:0x400], free[:0x400]))
    report = dict(passed=True, primary_sha256=TARGET['primary']['sha256'], primary_size=len(free),
                  identical_sections=len(hf['sections']), wrapper_bytes=len(steam) - len(free),
                  header_bytes_edited=header_edits, entry_rva=hex(entry), build_reproduces_primary=True)
    if args.inventory:
        owned = metric(args.inventory, len(free))
        report.update(primary_numerator=owned, primary_percent=round(100 * owned / len(free), 9))
    print(json.dumps(report))


if __name__ == '__main__':
    main()
