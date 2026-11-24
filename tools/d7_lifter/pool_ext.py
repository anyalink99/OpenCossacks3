"""Pool of out-of-index entries without an extent: rows of the working index whose entry is named
(VMT slot or IDR) but whose decoder CFG did not close, mostly because of SEH (`fs:`) frames.

    python tools/d7_lifter/pool_ext.py OUT.json [--max-size 4096] [--no-sync]

The extent here is discovery only: a recursive decode from the entry that follows branches, the
address a `try` pushes for its handler (`push offset @1`) and stops at `ret`. It must cover every
byte from the entry to its end, stay clear of every other known entry and owned range, and contain
no indirect jump. A body that proves fixes the extent; the round's build checks it again.
"""
import argparse, bisect, json, re, sys
from pathlib import Path
import capstone

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from address_link import load_pe, image_bytes
from accepted import accepted_vas, taken_ranges
from pool import LIB


HANDLERS = {0x404D1C, 0x404A68, 0x404B94}  # System.@HandleFinally, @HandleAnyException, @HandleOnException


def extent(pe, md, va, limit, blocked):
    """(end, instructions) of the closed span from va, or None."""
    seen, todo, ins = set(), [va], {}
    while todo:
        a = todo.pop()
        while a not in seen:
            if not va <= a < va + limit or blocked(a):
                return None
            seen.add(a)
            try:
                i = next(md.disasm(image_bytes(pe, a, 16), a, 1))
            except StopIteration:
                return None
            ins[a] = i
            m, op = i.mnemonic, i.op_str
            nxt = a + i.size
            if m == 'push' and i.size == 5 and i.bytes[0] == 0x68:
                t = int(op, 16)
                if va < t < va + limit and not blocked(t):
                    todo.append(t)
                else:
                    # the handler an SEH frame installs belongs to the routine: if it lies outside the
                    # span or in another entry, the extent is not this routine's whole body
                    try:
                        sx = next(md.disasm(image_bytes(pe, nxt, 16), nxt, 1))
                    except StopIteration:
                        sx = None
                    if sx is not None and sx.mnemonic == 'push' and 'fs:[' in sx.op_str:
                        return None
            if m in ('ret', 'retn'):
                break
            if m == 'jmp':
                if not op.startswith('0x'):
                    return None
                t = int(op, 16)
                if va <= t < va + limit:
                    a = t
                    continue
                if t in HANDLERS:
                    # jmp @HandleFinally / @HandleAnyException: the runtime returns into the next
                    # instruction of the handler tail (jmp back into the finally block)
                    a = nxt
                    continue
                break  # tail jump out of the span
            if m.startswith('j') or m in ('loop', 'jecxz'):
                if not op.startswith('0x'):
                    return None
                todo.append(int(op, 16))
            if m == 'call' and not op.startswith('0x') and 'dword ptr [' not in op and op not in ('eax', 'ebx', 'ecx', 'edx', 'esi', 'edi'):
                return None
            a = nxt
    end = max(a + ins[a].size for a in ins)
    pos, out = va, []
    while pos < end:  # contiguous: every byte is a decoded instruction
        if pos not in ins:
            return None
        out.append(ins[pos]); pos += ins[pos].size
    return end, out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('out'); ap.add_argument('--max-size', type=int, default=4096); ap.add_argument('--no-sync', action='store_true')
    a = ap.parse_args()
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    pe = load_pe((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    idx = json.loads((ROOT / 'decomp/reference/native_ranges.json').read_bytes())['ranges']
    v2 = json.loads((ROOT / 'decomp/reference/native_index_v2.json').read_bytes())['rows']
    done = accepted_vas(); taken = taken_ranges(not a.no_sync)
    entries = set(int(k) for k in idx) | {x['va'] for x in v2}
    iv = sorted([(c['start'], c['end']) for r in idx.values() for c in r['chunks']] +
                [(q['start'], q['end']) for x in v2 for q in x.get('ranges') or []] +
                [tuple(q) for x in v2 for q in x.get('candidate_ranges') or []] + list(taken))
    st = [x for x, _ in iv]
    def owned(v):
        i = bisect.bisect_right(st, v)
        return any(x <= v < y for x, y in iv[max(0, i - 80):i])
    out = []
    for x in v2:
        va = x['va']
        if x.get('ownership_status') != 'deferred' or x.get('candidate_ranges') or x.get('ranges') or va in done:
            continue
        nm = (x.get('names') or [''])[0]
        if LIB.match(nm.split('.')[0]) or owned(va):
            continue
        r = extent(pe, md, va, a.max_size, lambda t: (t != va and t in entries) or owned(t))
        if not r:
            continue
        end, ins = r
        code = image_bytes(pe, va, end - va)
        # a readable IDR-style name: the unit routine when known, else the first class slot
        idr = next((n for n in x['names'] if '.vmt[' not in n and '.intf[' not in n), nm)
        out.append(dict(va=va, size=end - va, name=idr, asm=[f'{i.mnemonic} {i.op_str}' for i in ins], hex=code.hex(),
                        evidence=x['names'][:4]))
    Path(a.out).write_text(json.dumps(out))
    print(len(out), sum(o['size'] for o in out))


if __name__ == '__main__':
    main()
