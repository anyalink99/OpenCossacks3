"""index case-table gap v1 (wave 10 TOOLS, 2026-12-02): a fixed-index entry whose chunks are separated only by the
routine's own guarded case tables.

The fixed index cut some case bodies at their jump tables: the entry ends one chunk right after the dispatch `jmp`
and starts the next chunk right after the last table cell (or right after the compiler's dead `jmp` that follows the
table of a case without `else`), so the tables (data, not code) are left between the chunks. The round build's
ordinary multi-chunk path (`handler_gaps`) admits only HandleFinally handler pairs there and refuses such a row with
`incomplete_decode` (round 331, TDSManager.ParseStatement 00535774: byte table 00535871..005358A2 and jump table
005358A2..005358D6 between the chunks [00535774, 00535871) and [005358D6, 00535B11)).

A row of a guarded case link profile (`PROFILES`) whose own index entry has several chunks is admitted when, on the
native image and with the profile's own walk of the whole extent (the shape `bounded` returns; the strict proof and the
replay of the profile are unchanged and compare every byte):

* the walk closes exactly at the row's end, and every chunk of the entry lies inside the row, the first at its VA;
* every gap between consecutive chunks is exactly the data of one guarded dispatch of the walk: its byte index table
  (two-level form) followed by its jump table, contiguous, starting right at the end of the dispatch `jmp` (the end of
  the chunk before the gap); no other table touches the gap;
* the only walked instruction a gap may hold is the dead `jmp` that d7-guarded-two-level-case-v2 admits right after the
  jump table (the reason for v2 of that profile): it starts at the jump table's end, ends at the gap's end, is a direct
  `jmp` to a walked instruction inside the row, and no walked branch or table cell targets it (it follows data, so no
  fall-through reaches it either);
* every cell of the dispatch's table targets a walked instruction inside the row (the walk's own condition, re-checked);
* no chunk of any other fixed-index entry (merged entries included) touches a gap.

Anything else (a finally handler, alignment filler, code reached through the table left in the gap, a table split by a
chunk, a gap that is only part of a table) is refused with `CaseGapRefused`. Ownership credit is unchanged: the proof
row's `indexed_bytes` are the entry's chunks, the gap bytes are the row's outside-index bytes, claimed by finalize.sh
as the range between the chunks (`--range`), as finally handlers between chunks are.
"""

PROFILE = 'd7-case-table-gap-v1'
# guarded case link profiles whose rows may own case-table gaps (each walked by its own module's `bounded`)
PROFILES = ('d7-guarded-two-level-case-v2',)


class CaseGapRefused(AssertionError):
    pass


def _refuse(cond, reason):
    if not cond:
        raise CaseGapRefused('case_table_gap: ' + reason)


def gaps(chunks):
    """[(lo, hi)] between consecutive chunks (sorted, non-overlapping)."""
    out = []
    for a, b in zip(chunks, chunks[1:]):
        _refuse(a['end'] <= b['start'], 'chunk order')
        if a['end'] < b['start']:
            out.append((a['end'], b['start']))
    return out


def tables(shape, va):
    """Per dispatch of the walk: absolute byte-table and jump-table spans, dispatch address, targets."""
    out = []
    for t in shape['tables']:
        lo = va + t['offset']
        jump = (lo, lo + 4 * t['count'])
        byte = None
        if t.get('bytes'):
            byte = (va + t['bytes'][0], va + t['bytes'][0] + t['bytes'][1])
            _refuse(byte[1] == jump[0], 'byte table not right before the jump table')
        out.append(dict(dispatch=va + t['dispatch'], byte_table=byte, jump_table=jump,
                        targets=[va + x for x in t['targets']]))
    return out


def _direct_targets(raw, va, shape):
    """Direct jump/call targets of every walked instruction (decoded from the native body bytes)."""
    import capstone
    from capstone.x86_const import X86_OP_IMM
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    out = {}
    for o, s in shape['instructions']:
        i = next(md.disasm(raw[o:o + s], va + o, count=1), None)
        _refuse(i is not None and i.size == s, 'walked instruction does not decode')
        if (i.group(capstone.CS_GRP_JUMP) or i.group(capstone.CS_GRP_CALL)) and len(i.operands) == 1 \
                and i.operands[0].type == X86_OP_IMM:
            out[va + o] = (i.mnemonic, i.operands[0].imm & 0xffffffff)
        else:
            out[va + o] = (i.mnemonic, None)
    return out


def check(index, va, size, shape, profile, raw):
    """Admission of the row [va, va+size) of `profile` with the native walk's `shape` over the native body bytes `raw`;
    returns the evidence record (empty `gaps` for a single-chunk or unindexed row) or raises CaseGapRefused."""
    _refuse(profile in PROFILES, 'profile %s not a guarded case link profile of this rule' % profile)
    _refuse(shape.get('profile') == profile, 'walk shape of another profile')
    end = va + size
    _refuse(shape['size'] == size and len(raw) == size, 'walk does not close at the row end')
    entry = index['ranges'].get(str(va))
    if entry is None or len(entry['chunks']) < 2:
        return dict(va=va, gaps=[])
    chunks = sorted(entry['chunks'], key=lambda x: x['start'])
    _refuse(chunks[0]['start'] == va, 'entry does not start at the row')
    _refuse(all(va <= x['start'] < x['end'] <= end for x in chunks), 'chunk outside the row')
    starts = {va + o: s for o, s in shape['instructions']}
    found = tables(shape, va)
    jump_ends = {t['jump_table'][1] for t in found}
    others = [(x['start'], x['end']) for k, r in index['ranges'].items() if int(k) != va for x in r['chunks']]
    decoded = None
    record = []
    for lo, hi in gaps(chunks):
        _refuse(not any(x < hi and lo < y for x, y in others), 'gap %08X..%08X touches another index entry' % (lo, hi))
        inside = [a for a, s in starts.items() if a < hi and lo < a + s]
        # the only instruction a gap may hold is one starting at a jump table's end (checked below as the dead jmp)
        _refuse(len(inside) <= 1 and all(a in jump_ends and a + starts[a] == hi for a in inside),
                'walked instruction in gap %08X..%08X' % (lo, hi))
        data = [t for t in found if any(s[0] < hi and lo < s[1] for s in (t['byte_table'], t['jump_table']) if s)]
        _refuse(len(data) == 1, 'gap %08X..%08X is not the data of exactly one dispatch' % (lo, hi))
        t, = data
        first, last = (t['byte_table'] or t['jump_table'])[0], t['jump_table'][1]
        _refuse(first == lo and last <= hi, 'gap %08X..%08X is not exactly the tables %08X..%08X' % (lo, hi, first, last))
        dispatch = [a for a in starts if a == t['dispatch']]
        _refuse(len(dispatch) == 1 and dispatch[0] + starts[dispatch[0]] == lo,
                'gap %08X does not start at the dispatch end' % lo)
        _refuse(all(va <= x < end and x in starts for x in t['targets']), 'table target outside the walked row')
        dead = None
        if last < hi:
            # the compiler's dead jmp right after the table (d7-guarded-two-level-case-v2), and nothing else
            if decoded is None:
                decoded = _direct_targets(raw, va, shape)
            mnemonic, target = decoded.get(last, (None, None))
            _refuse(inside == [last] and mnemonic == 'jmp' and target is not None, 'gap %08X..%08X: only the dispatch\'s '
                    'dead jmp may follow its tables' % (lo, hi))
            _refuse(va <= target < end and target in starts, 'dead jmp at %08X leaves the walked row' % last)
            reached = {x for _, x in decoded.values() if x is not None} | {x for q in found for x in q['targets']}
            _refuse(last not in reached, 'jmp at %08X after the table is reached (not dead)' % last)
            dead = [last, hi]
        record.append(dict(start=lo, end=hi, dispatch=t['dispatch'],
                           byte_table=list(t['byte_table']) if t['byte_table'] else None, jump_table=list(t['jump_table']),
                           dead_jmp=dead))
    return dict(va=va, profile=PROFILE, link_profile=profile, gaps=record,
                indexed_bytes=sum(x['end'] - x['start'] for x in chunks), gap_bytes=sum(g['end'] - g['start'] for g in record))
