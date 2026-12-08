"""Unowned initialized DATA objects of the current tree and the facts their accepted readers fix.

Input: an inventory directory (`physical-ranges.csv`, `summary.json`) of the guarded whole-file inventory
(native-index-audit-20261116/physical/inventory.py), the committed manifest, ledger and pinned image.
Each unowned DATA run is split at every address that a relocated pointer or an accepted link proof names
(same rule as the D2 census). For every accepted reader patch the native instruction is decoded at the
boundary recorded in its link proof (`instruction_sizes`), so the access width, x87/integer class, sign
extension, base/index/scale and the use of an address constant are read from the instruction itself.
"""
import bisect
import collections
import csv
import hashlib
import json
import os
import struct
from pathlib import Path

import capstone
from capstone import x86 as X86
import pefile

HERE = Path(__file__).resolve().parent
ROOT = Path(os.environ.get('C3_ROOT') or HERE.parents[2])  # proposal copies set C3_ROOT to the checkout
REC = ROOT / 'decomp/recovered'
CS = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
CS.detail = True


def sha(data):
    return hashlib.sha256(data).hexdigest()


class Image:
    def __init__(self, path):
        self.blob = Path(path).read_bytes()
        self.pe = pefile.PE(data=self.blob, fast_load=False)
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        self.sections = []
        for s in self.pe.sections:
            self.sections.append(dict(name=s.Name.rstrip(b'\0').decode(), va=self.base + s.VirtualAddress,
                                      vsize=s.Misc_VirtualSize, raw=s.PointerToRawData, rsize=s.SizeOfRawData))
        self.relocs = {self.base + e.rva for d in self.pe.DIRECTORY_ENTRY_BASERELOC for e in d.entries if e.type == 3}

    def section(self, name):
        s, = [s for s in self.sections if s['name'] == name]
        return s

    def secname(self, va):
        for s in self.sections:
            if s['va'] <= va < s['va'] + max(s['vsize'], s['rsize']):
                return s['name']
        return None

    def foff(self, va):
        for s in self.sections:
            if s['rsize'] and s['va'] <= va < s['va'] + s['rsize']:
                return s['raw'] + va - s['va']
        return None

    def read(self, va, n):
        o = self.foff(va)
        return self.blob[o:o + n]

    def u32(self, va):
        return struct.unpack('<I', self.read(va, 4))[0]


X87_INT = {'fild', 'fist', 'fistp', 'fiadd', 'fisub', 'fisubr', 'fimul', 'fidiv', 'fidivr', 'ficom', 'ficomp', 'fisttp'}
X87_CTRL = {'fldcw', 'fnstcw', 'fstcw', 'fnstsw', 'fstsw'}
INT = {1: 'Byte', 2: 'Word', 4: 'Integer', 8: 'Int64'}
FLOAT = {4: 'Single', 8: 'Double', 10: 'Extended'}
XINT = {2: 'SmallInt', 4: 'Integer', 8: 'Int64'}


def element(ins, op):
    """Pascal scalar type fixed by one memory operand of one instruction (None: no type evidence)."""
    m = ins.mnemonic
    n = op.size
    if m == 'lea':
        return None
    if m.startswith('f'):
        if m in X87_CTRL:
            return 'Word' if n == 2 else None
        if m in X87_INT:
            return XINT.get(n)
        if m in ('fbld', 'fbstp', 'fldenv', 'fnstenv', 'fstenv', 'frstor', 'fnsave', 'fsave'):
            return None
        return FLOAT.get(n)
    if m == 'movsx':
        return {1: 'ShortInt', 2: 'SmallInt'}.get(n)
    if m == 'movzx':
        return {1: 'Byte', 2: 'Word'}.get(n)
    if m in ('call', 'jmp'):
        return 'CodePointer' if n == 4 else None
    if m.startswith('set'):
        return 'Boolean' if n == 1 else None
    return INT.get(n)


def decode_patch(img, body, patch):
    """The native instruction holding `patch` and the operand whose field the patch is."""
    proof = body['link_proof']
    start = proof.get('native_va', body['va'])
    sizes = proof.get('instruction_sizes')
    if sizes is None:  # older proof schema: linear decode of the proved body (boundaries re-checked below)
        sizes = [i.size for i in CS.disasm(img.read(start, body['size']), start)]
    at = 0
    for size in sizes:
        if at <= patch['offset'] < at + size:
            break
        at += size
    else:
        return None
    va = start + at
    raw = img.read(va, size)
    ins = next(CS.disasm(raw, va), None)
    if ins is None or ins.size != size:
        return None
    field = patch['offset'] - at
    for op in ins.operands:
        if op.type == X86.X86_OP_MEM and ins.disp_size and ins.disp_offset == field:
            base = ins.reg_name(op.mem.base) if op.mem.base else None
            index = ins.reg_name(op.mem.index) if op.mem.index else None
            return dict(ins=ins, op=op, form='mem', base=base, index=index, scale=op.mem.scale,
                        disp=op.mem.disp & 0xffffffff, size=op.size, type=element(ins, op),
                        write=bool(op.access & capstone.CS_AC_WRITE), text=f'{ins.mnemonic} {ins.op_str}', va=ins.address)
        if op.type == X86.X86_OP_IMM and ins.imm_offset == field:
            return dict(ins=ins, op=op, form='imm', value=op.imm & 0xffffffff, text=f'{ins.mnemonic} {ins.op_str}',
                        va=ins.address, size=0, type=None)
    return None


def load_inputs():
    # C3_MANIFEST / C3_LEDGER: a consistent snapshot when another process rewrites the working files
    manifest = json.loads(Path(os.environ.get('C3_MANIFEST') or REC / 'project.json').read_bytes())
    ledger = json.loads(Path(os.environ.get('C3_LEDGER') or ROOT / 'recovery/accepted.json').read_bytes())
    return manifest, ledger


def references(img, manifest, ledger, dlo, dhi):
    """Relocated pointers into [dlo, dhi) (target -> sites) and decoded accepted reader patches (target -> facts)."""
    acc = {r['va'] for r in ledger['functions']}
    refs = collections.defaultdict(list)
    for site in img.relocs:
        if img.foff(site) is None:
            continue
        t = img.u32(site)
        if dlo <= t < dhi:
            refs[t].append(site)
    readers = collections.defaultdict(list)
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('origin') != 'recovered_pascal':
            continue
        for f in layer['functions']:
            if f['va'] not in acc or not f.get('link_proof'):
                continue
            for p in f['link_proof'].get('patches', ()):
                t = p.get('native_target')
                if t is not None and dlo <= t < dhi and not p.get('relative'):
                    fact = decode_patch(img, f, p)
                    row = dict(body=f['va'], name=f.get('map_symbol') or f['name'], unit=f.get('unit'),
                               offset=p['offset'], kind=p['kind'], access_width=p.get('access_width'),
                               evidence=p.get('evidence'))
                    if fact:
                        row.update({k: v for k, v in fact.items() if k not in ('ins', 'op')})
                    readers[t].append(row)
    return refs, readers


def route_producers(manifest):
    """DATA bytes produced by mixed-build routes that are not chunk rows: (va, size, route).
    EPSILON2 (decomp/recovered/source-data.json) and ComCtrls.DownMessage, which the build takes from the
    vcl-setdown layer DLL (fixed-map-bindings-127/setdown_data.py) whenever that layer is installed."""
    import re
    out = []
    eps = json.loads((REC / 'source-data.json').read_bytes())
    out.append((eps['va'], eps['size'], 'source-data.json'))
    text = (ROOT / 'decomp/experiments/fixed-map-bindings-127/setdown_data.py').read_text(encoding='latin1')
    module, = re.findall(r"^MODULE = '([^']+)'", text, re.M)
    va, = re.findall(r'^VA = (0x[0-9A-Fa-f]+)', text, re.M)
    size, = re.findall(r'^SIZE = (\d+)', text, re.M)
    if any(l.get('module') == module for l in manifest['pascal_layers']):
        out.append((int(va, 16), int(size), 'setdown_data.py ' + module))
    return out


def objects(inventory, reservations=(), img=None, manifest=None, ledger=None):
    """Census objects with decoded reader facts."""
    if manifest is None:
        manifest, ledger = load_inputs()
    img = img or Image(ROOT / 'decomp/game/cossacks.exe')
    assert sha(img.blob) == manifest['original_sha256'], 'Different native image'
    data = img.section('DATA')
    dlo, dhi = data['va'], data['va'] + data['rsize']
    free = bytearray(len(img.blob))
    for r in csv.DictReader(open(Path(inventory) / 'physical-ranges.csv', encoding='utf-8')):
        if r['source_availability'] == 'no_accepted_pascal':
            a, b = int(r['file_start'], 16), int(r['file_end'], 16)
            free[a:b] = b'\1' * (b - a)
    # bytes already produced by an installed chunk are not available to a new chunk
    dfo = data['raw']
    for r in manifest['chunks']:
        a, b = max(r['file_offset'], dfo), min(r['file_offset'] + r['size'], dfo + data['rsize'])
        if a < b:
            free[a:b] = bytes(b - a)
    for a, b in reservations:
        for va in range(max(a, dlo), min(b, dhi)):
            free[img.foff(va)] = 0
    for va, size, route in route_producers(manifest):
        for x in range(va, va + size):
            free[img.foff(x)] = 0
    acc = {r['va'] for r in ledger['functions']}
    refs, readers = references(img, manifest, ledger, dlo, dhi)
    runs = []
    v = dlo
    while v < dhi:
        if free[img.foff(v)]:
            s = v
            while v < dhi and free[img.foff(v)]:
                v += 1
            runs.append((s, v))
        else:
            v += 1
    owned = lambda t: img.foff(t) is not None and not free[img.foff(t)]
    cuts = set(refs) | set(readers)
    result = []
    for s, e in runs:
        bounds = sorted({s, e} | {c for c in cuts if s < c < e})
        for a, b in zip(bounds, bounds[1:]):
            raw = img.read(a, b - a)
            cells = []
            for c in range(a, b - 3):
                if c in img.relocs:
                    t = img.u32(c)
                    st = ('accepted_entry' if t in acc else 'owned' if owned(t) else 'unowned') + ':' + str(img.secname(t))
                    cells.append(dict(at=c, target=t, state=st))
            rd = readers.get(a, [])
            ow = 'accepted_reader' if rd else ('native_reader_only' if refs.get(a) else 'unreferenced')
            result.append(dict(va=a, end=b, size=b - a, owner=ow, raw=raw, cells=cells, readers=rd,
                               native_refs=refs.get(a, []), run=(s, e)))
    return result, img, runs
