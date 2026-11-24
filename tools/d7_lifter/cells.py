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
    records = {}
    while i < len(ins):
        a, mn, op = ins[i]
        m = re.fullmatch(r'(e[a-d]x|e[sd]i), dword ptr \[(0x[0-9a-f]+)\]', op) if mn == 'mov' else None
        v = target(int(m[2], 16)) if m and i + 1 < len(ins) else None
        if v is not None:
            a2, mn2, op2 = ins[i + 1]
            run_ = _record_run(ins, i + 1, m[1], targets) if RECORDS else None
            if not run_ and a2 not in targets and _uses_only_deref(m[1], op2):
                out.append((a, mn2, op2.replace(f'[{m[1]}]', f'[{v:#x}]')))
                imported.add(v)
                i += 2
                continue
            run = run_
            if run:
                # fields of an imported record variable read through one load of its cell
                for k in range(i + 1, run):
                    a3, mn3, op3 = ins[k]
                    op3 = re.sub(r'\[' + m[1] + r'(?: \+ (0x[0-9a-f]+|\d+))?\]',
                                 lambda mm: f'[{v + (int(mm[1], 0) if mm[1] else 0):#x}]', op3)
                    out.append((a3, mn3, op3))
                    for mm in re.finditer(r'\[(0x[0-9a-f]+)\]', op3):
                        if v <= int(mm[1], 16) < v + 0x1000:
                            records.setdefault(v, set()).add(int(mm[1], 16) - v)
                imported.add(v)
                i = run
                continue
        out.append((a, mn, op))
        i += 1
    fold.records = records
    return out, imported


RECORDS = __import__('os').environ.get('CELLREC', '1') == '1'


def _record_run(ins, j, r, targets):
    """End index of the straight-line run from j in which r is read only as a base [r + k] and at
    least one read has k > 0; r must be dead afterwards (overwritten, or the run ends in a call or
    ret). None when that does not hold."""
    names = (r,) + LOWS.get(r, ())
    seen_k, k = False, j
    while k < len(ins):
        a, mn, op = ins[k]
        if k > j and a in targets:
            return None
        if mn.startswith('j') or mn in ('ret', 'retn'):
            return k if seen_k and mn in ('ret', 'retn') else None
        mentions = [n for n in names if re.search(r'\b' + n + r'\b', op)]
        if mn == 'call':
            return k if seen_k and r in ('eax', 'ecx', 'edx') else None
        if not mentions:
            k += 1; continue
        stripped = re.sub(r'\[' + r + r'(?: \+ (0x[0-9a-f]+|\d+))?\]', '[]', op)
        if re.search(r'\[' + r + r' \+ ', op):
            seen_k = True
        dest = op.split(',')[0].strip()
        if dest in names and not re.search(r'\b(' + '|'.join(names) + r')\b', op.split(',', 1)[1] if ',' in op else ''):
            # r overwritten (its old value not read here): the run ends before this instruction
            if mn in ('mov', 'movzx', 'movsx', 'lea', 'xor') and seen_k:
                return k if mn != 'xor' else None
            return None
        if any(re.search(r'\b' + n + r'\b', stripped) for n in names):
            return None  # r used as a value
        k += 1
    return None


def prepare(src):
    """Fold the cells of every routine in place; returns src."""
    for x in src:
        ins = [(i.address, i.mnemonic, i.op_str) for i in MD.disasm(bytes.fromhex(x['hex']), x['va'])]
        folded, imported = fold(ins)
        if imported:
            x['ins'] = folded
            x['asm'] = [f'{mn} {op}'.strip() for _, mn, op in folded]
            x['imported'] = sorted(imported)
            if fold.records:
                x['imported_records'] = {str(v): sorted(ks) for v, ks in fold.records.items()}
    return src
