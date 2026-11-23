"""Imported-data cells ({$G+}): fold `mov r, [C]; op ..[r]..` into an access to the variable.

Under {$G+} (the Delphi 7 default) a unit reads another unit's variable V through a DATA cell C
that holds V's address. `prepare` rewrites each such pair into one instruction that names V
directly and records V in x['imported']; gen_meth.emit then declares V in a companion unit
GC<key>, so the compiler produces the cell again. The rewrite is a hypothesis about the source;
only the strict prover decides (a wrong fold fails to prove, it cannot pass).

A pair is folded when C is a relocated DATA dword whose value points into DATA or BSS, the next
instruction uses r only as `[r]` (or also as its destination), and no branch lands on it.
"""
import re
import struct

import capstone
import pefile

from image import B, IMG, pe

MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
_RELOC = None
LOWS = {'eax': ('al', 'ax'), 'ebx': ('bl', 'bx'), 'ecx': ('cl', 'cx'), 'edx': ('dl', 'dx'), 'esi': ('si',), 'edi': ('di',)}


def _sec(va):
    s = pe.get_section_by_rva(va - B)
    return s.Name.rstrip(b'\0').decode() if s else None


def _relocs():
    global _RELOC
    if _RELOC is None:
        pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
        _RELOC = {B + e.rva for blk in getattr(pe, 'DIRECTORY_ENTRY_BASERELOC', []) for e in blk.entries if e.type == 3}
    return _RELOC


def target(c):
    """The variable address held by cell c, or None when c is not an imported-data cell."""
    if _sec(c) != 'DATA' or c not in _relocs():
        return None
    v = struct.unpack_from('<I', IMG, c - B)[0]
    return v if _sec(v) in ('DATA', 'BSS') else None


def _uses_only_deref(r, op):
    """op mentions r only as `[r]`, optionally also as the destination (r or its low part)."""
    names = (r,) + LOWS.get(r, ())
    rest = op
    for n in names:
        if op.startswith(n + ', '):
            rest = op[len(n) + 2:]
            break
    if rest.count(f'[{r}]') != 1:
        return False
    stripped = rest.replace(f'[{r}]', '[]')
    return not any(re.search(r'\b' + n + r'\b', stripped) for n in names)


def fold(ins):
    """ins: [(address, mnemonic, op_str)] -> (folded ins, imported variable addresses)."""
    targets = set()
    for _, mn, op in ins:
        if (mn.startswith('j') or mn == 'call') and re.fullmatch(r'0x[0-9a-f]+', op):
            targets.add(int(op, 16))
    out, imported, i = [], set(), 0
    while i < len(ins):
        a, mn, op = ins[i]
        m = re.fullmatch(r'(e[a-d]x|e[sd]i), dword ptr \[(0x[0-9a-f]+)\]', op) if mn == 'mov' else None
        v = target(int(m[2], 16)) if m and i + 1 < len(ins) else None
        if v is not None:
            a2, mn2, op2 = ins[i + 1]
            if a2 not in targets and _uses_only_deref(m[1], op2):
                out.append((a, mn2, op2.replace(f'[{m[1]}]', f'[{v:#x}]')))
                imported.add(v)
                i += 2
                continue
        out.append((a, mn, op))
        i += 1
    return out, imported


def prepare(src):
    """Fold the cells of every routine in place; returns src."""
    for x in src:
        ins = [(i.address, i.mnemonic, i.op_str) for i in MD.disasm(bytes.fromhex(x['hex']), x['va'])]
        folded, imported = fold(ins)
        if imported:
            x['ins'] = folded
            x['asm'] = [f'{mn} {op}'.strip() for _, mn, op in folded]
            x['imported'] = sorted(imported)
    return src
