"""code-pointer-cells-1-20261205: unit-layout binding of compiled code pointers, NASM replay, install.

python verify.py [--install] [--inventory INV]
1. Pins (inputs-sha256.json): this batch, the pairing/placement records and proof of compiled-data-values-20261130,
   the carrier compiler, the native relocation catalog code and NASM.
2. Fresh compile of the reader layer (selection.layer, installed settings). The typed constant's compiled public
   (selection.object.symbol) must be the compiled object of the pinned pairing (compiled address equal).
3. Anchor: the cell at anchor.offset holds a compiled pointer to the public CODE symbol anchor.symbol; the installed
   body of a layer with the same source directory/image whose link_proof compiled_va is that address gives A_n, which must equal the native target that
   compiled-data-values-20261130 recorded for that cell (placement anchor.placement).
4. Each selected cell: relocated compiled dword -> exactly the start of the public CODE symbol S (same MAP unit as the
   anchor); native target N = A_n + (S_c - A_c) must equal the selection value. Layout witness: every public CODE
   symbol T of the unit from min(S, A) to max(S, A) has an accepted ledger body starting at A_n + (T_c - A_c) whose
   single range [n, n + L] is covered by T's compiled extent; capstone decodes T's compiled bytes into instructions
   ending exactly at L, and compiled == native on every byte except relocated dwords (relocated in both images) and
   rel32 operands of call/jmp/jcc; the compiled bytes after L up to the next symbol are DCC32 code fill.
5. The cells lie in file-backed DATA outside every chunk row and installed body; with --inventory (required for
   --install) they are unowned (installed: owned by this batch) and the anchor cell is owned by compiled-data-values.
6. The generated row is assembled by NASM and must restore the inverted native bytes.
"""
import argparse
import bisect
import csv
import json
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import importlib.util

import physical

ROOT = physical.ROOT
REC = ROOT / 'decomp/recovered'
CDV = 'decomp/experiments/compiled-data-values-20261130/'
NO_WINDOW = 0x08000000
FILL = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')
sys.path[:0] = [str(ROOT / 'tools'), str(ROOT / 'decomp/toolchain/c3')]
require = physical.require


def read(path):
    return (ROOT / path).read_bytes()


def native_relocations(native):
    spec = importlib.util.spec_from_file_location('_cpc01_ops', ROOT / 'decomp/experiments/pascal-operand-relocations-20261124/operands.py')
    ops = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(ops)
    base = json.loads(read('decomp/recovered/project-manifest/base.json'))
    reloc, = [s for s in base['sections'] if s['name'] == '.reloc']
    return ops.catalog(native, reloc, base['image_base']), base


def masked_equal(compiled_bytes, native_bytes, start, crel, nrel_rel, length):
    """capstone walk of the compiled body; returns the masked offsets or raises."""
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    masked = set()
    end = 0
    for ins in md.disasm(compiled_bytes[:length], start):
        off = ins.address - start
        if ins.mnemonic == 'call' or ins.mnemonic.startswith('j'):
            if ins.size >= 5 and ins.bytes[0] in (0xE8, 0xE9) or (ins.size == 6 and ins.bytes[0] == 0x0F):
                masked.update(range(off + ins.size - 4, off + ins.size))
        end = off + ins.size
    require(end == length, 'Compiled instructions do not end at the accepted body end')
    for r in crel:
        require(r in nrel_rel, 'Relocation layout differs')
        masked.update(range(r, r + 4))
    require(set(nrel_rel) == set(crel), 'Relocation layout differs')
    for i in range(length):
        if i not in masked:
            require(compiled_bytes[i] == native_bytes[i], 'Compiled body differs at +%d' % i)
    return sorted(masked)


def evidence(native, manifest):
    from recovery_carriers import EXCLUDED, compile_workspace
    from recovery_scan_engine import map_entries
    from address_link import relocation_types, image_bytes
    sel = json.loads(read(physical.EXP + 'selection.json'))
    layer, = [l for l in manifest['pascal_layers'] if l.get('module') == sel['layer']]
    pairing = json.loads(read(CDV + 'pairings.json'))[sel['object']['key']]
    placement = json.loads(read(CDV + 'placements.json'))[sel['anchor']['placement']]
    nrel, _ = native_relocations(native)
    ledger = {r['va']: r for r in json.loads(read('recovery/accepted.json'))['functions']}
    with tempfile.TemporaryDirectory(prefix='cpc01-', dir=ROOT / '.local') as tmp:
        pe, mp = compile_workspace(Path(tmp) / 'w', {k: v for k, v in layer.items() if k not in EXCLUDED})
        entries = list(map_entries(mp.read_text(encoding='latin1'), pe))
        crel = relocation_types(pe)
        obj, = [e['address'] for e in entries if e['symbol'] == sel['object']['symbol'] and e['segment'] == 2]
        require(obj == pairing['compiled'] and pairing['symbol'] == sel['object']['symbol'].split('.')[-1]
                and pairing['layer'].split('#')[0] == 'pascal-' + sel['layer'], 'Typed constant is not the pinned pairing')
        code = sorted((e['address'], e['symbol']) for e in entries if e['segment'] == 1)
        addrs = [a for a, _ in code]
        by_name = {s: a for a, s in code}
        unit = sel['anchor']['symbol'].split('.')[0]

        def pointee(offset):
            require(obj + offset in crel and crel[obj + offset] == 3, 'Compiled cell is not relocated')
            value = struct.unpack('<I', image_bytes(pe, obj + offset, 4))[0]
            i = bisect.bisect_right(addrs, value) - 1
            require(i >= 0 and addrs[i] == value, 'Compiled pointer is not a public CODE symbol start')
            return code[i][1], value
        a_sym, a_c = pointee(sel['anchor']['offset'])
        require(a_sym == sel['anchor']['symbol'], 'Anchor cell points elsewhere')
        # The installed entry of the anchor: a body of any installed layer built from the same source directory and
        # image (the compiled-typeinfo-tails `entries` binding: link_proof compiled_va -> installed va).
        entry, = [f for l in manifest['pascal_layers']
                  if l.get('source_directory') == layer['source_directory'] and l.get('output_image') == layer['output_image']
                  for f in l['functions'] if (f.get('link_proof') or {}).get('compiled_va') == a_c
                  and f.get('map_symbol', '').lower() == a_sym.lower()]
        a_n = entry['va']
        require(placement['cell'] == a_n and placement['via'][2] == a_sym.split('.')[-1] and placement['via'][3] == a_c,
                'Anchor differs from the pinned compiled-data-values placement')

        import pefile
        npe = pefile.PE(data=native, fast_load=True)

        def image_bytes_native(va, n):
            off = npe.get_offset_from_rva(va - npe.OPTIONAL_HEADER.ImageBase)
            return native[off:off + n]

        witnessed = []
        cells = []
        for c in sel['cells']:
            s_sym, s_c = pointee(c['offset'])
            require(s_sym == c['symbol'] and s_sym.split('.')[0] == unit, 'Cell symbol differs')
            n = a_n + (s_c - a_c)
            require(n == c['value'], 'Layout target differs from the selection')
            lo, hi = sorted((s_c, a_c))
            for t_c, t_sym in code[addrs.index(lo):addrs.index(hi) + 1]:
                require(t_sym.split('.')[0] == unit, 'Foreign symbol inside the unit span')
                t_n = a_n + (t_c - a_c)
                body = ledger.get(t_n)
                require(body is not None and len(body['ranges']) == 1 and body['ranges'][0][0] == t_n,
                        'No accepted body at the layout address of ' + t_sym)
                length = body['ranges'][0][1] - t_n
                nxt = addrs[addrs.index(t_c) + 1]
                require(length <= nxt - t_c, 'Accepted body longer than the compiled symbol ' + t_sym)
                cb = image_bytes(pe, t_c, nxt - t_c)
                require(cb[length:] in FILL, 'Compiled tail of %s is not code fill' % t_sym)
                masked = masked_equal(cb, image_bytes_native(t_n, length), t_c,
                                      [r - t_c for r in crel if t_c <= r < t_c + length],
                                      [r - t_n for r in nrel if t_n <= r < t_n + length], length)
                if t_sym not in [w['symbol'] for w in witnessed]:
                    witnessed.append(dict(symbol=t_sym, compiled=t_c, native=t_n, size=length, masked=len(masked),
                                          accepted_proof=body['proof_sources'][0]))
            cells.append(dict(offset=c['offset'], symbol=s_sym, compiled=s_c, native=n))
    return dict(layer=sel['layer'], object=dict(symbol=sel['object']['symbol'], compiled=obj),
                anchor=dict(symbol=a_sym, compiled=a_c, native=a_n), cells=cells, layout_witness=witnessed)


def check_inventory(directory, fields, installed, anchor_va):
    ranges = list(csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    ranges = [r for r in ranges if r['file_start']]
    owners = json.loads((Path(directory) / 'owners.json').read_bytes())
    starts = [int(r['file_start'], 16) for r in ranges]
    for off, symbol, word in fields:
        r = ranges[bisect.bisect_right(starts, off) - 1]
        require(int(r['file_end'], 16) >= off + 4 or installed, 'Cell split across rows: ' + symbol)
        if installed:
            require(owners[int(r['owner_id'])].get('evidence') == physical.EXP + 'proof.json', 'Not owned by this batch: ' + symbol)
        else:
            require(r['source_availability'] == 'no_accepted_pascal', 'Cell already owned: ' + symbol)
    vas = [int(r['va_start'], 16) if r['va_start'] else -1 for r in ranges]
    r = ranges[vas.index(anchor_va)]
    require(owners[int(r['owner_id'])].get('evidence', '').startswith(CDV), 'Anchor cell not owned by compiled-data-values')


def main(install, inventory):
    physical.pins(read)
    current = json.loads(read('decomp/recovered/project.json'))
    native = read('decomp/game/cossacks.exe')
    require(physical.digest(native) == current['original_sha256'], 'Wrong game image')
    installed = any(c['source'].startswith(physical.PREFIX) for c in current['chunks'])
    prior = physical.prior_manifest(read, current) if installed else current
    require(inventory or not install, '--install requires --inventory')
    witness = evidence(native, prior)
    generated = physical.chunks(read, prior)
    sel = json.loads(read(physical.EXP + 'selection.json'))
    if inventory:
        check_inventory(inventory, [f for _, _, fs in generated for f in fs], installed,
                        sel['object']['va'] + sel['anchor']['offset'])
    section = [s for s in prior['sections'] if s['name'] == 'DATA'][0]
    lo, hi = section['raw_offset'], section['raw_offset'] + min(section['raw_size'], section['virtual_size'])
    taken = [(c['file_offset'], c['file_offset'] + c['size']) for c in prior['chunks']]
    for layer in [prior['pascal'], *prior['pascal_layers']]:
        taken += [(f['file_offset'], f['file_offset'] + f['size']) for f in layer['functions']]
    damaged = bytearray(native)
    with tempfile.TemporaryDirectory(prefix='cpc01-') as tmp:
        for row, assembly, fields in generated:
            a, b = row['file_offset'], row['file_offset'] + row['size']
            require(lo <= a and b <= hi, 'Outside file-backed DATA')
            require(not any(x < b and a < y for x, y in taken), 'Already produced')
            for off, symbol, word in fields:
                require(native[off:off + 4] == word, 'Layout-bound pointer differs from native: ' + symbol)
            src = Path(tmp) / 'chunk.asm'
            src.write_bytes(assembly)
            subprocess.run([str(REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', str(src), '-o', str(Path(tmp) / 'chunk.bin')],
                           check=True, capture_output=True, creationflags=NO_WINDOW)
            out = (Path(tmp) / 'chunk.bin').read_bytes()
            damaged[a:b] = bytes(x ^ 255 for x in native[a:b])
            require(len(out) == row['size'], 'Assembled size differs')
            damaged[a:b] = out
    require(bytes(damaged) == native, 'Assembled chunk does not restore the native image')
    report = dict(native_sha256=physical.digest(native), physical_bytes=sum(r['size'] for r, _, _ in generated),
                  intervals=[r for r, _, _ in generated], evidence=witness)
    proof = ROOT / physical.EXP / 'proof.json'
    from project_manifest import encode, pack
    if install:
        require(not installed, 'code-pointer cells already installed')
        (REC / physical.PREFIX).mkdir(exist_ok=True)
        for row, assembly, _ in generated:
            require(not (REC / row['source']).exists(), 'Existing assembly ' + row['source'])
            (REC / row['source']).write_bytes(assembly)
        current = dict(prior, chunks=prior['chunks'] + [r for r, _, _ in generated])
        (REC / 'project.json').write_bytes(encode(current))
        pack(REC)
        proof.write_bytes(encode(report))
    require(json.loads(proof.read_bytes()) == json.loads(encode(report)), 'Different code-pointer cell proof')
    owned = physical.owners(read, json.loads(read('decomp/recovered/project.json')), native)
    require(sum(r['size'] for r in owned) == report['physical_bytes'], 'Physical inventory total differs')
    print(json.dumps(dict(bytes=report['physical_bytes'], cells=len(witness['cells']),
                          layout_witness=[(w['symbol'], w['size'], w['masked']) for w in witness['layout_witness']])))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--inventory')
    a = parser.parse_args()
    main(a.install, a.inventory)
