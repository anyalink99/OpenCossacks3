"""Version 1 profile of hand-written BASM bodies with indirect control flow: the accepted guarded dense-case profile
(d7_case_link, SHA-pinned) with the BASM instruction set of d7-basm-bounds-v1, asm jump tables and computed jumps
that leave the routine admitted.

Hand-written Delphi assembler (System, SysUtils, ComObj, FastMove/FastCode) uses two indirect transfers that the
compiler's own code shapes never produce, so every bounds walk refuses them (`regex62_indirect_jump_or_call`,
`graph_indirect_control_flow`) although every byte compiles identically:

(a) jump tables written in asm: `JMP @Table.Pointer[REG*4]` / `jmp dword ptr [table + reg*4]` with `DD @label` cells
    inside or next to the body (ComObj.DispCallByID, SysUtils.FormatBuf, FastMove SmallForwardMove). The table extent
    is fixed either by the compiler's guard (`cmp reg, imm; ja` right before the dispatch: imm+1 cells, as
    d7_case_link) or, for an unguarded asm dispatch, by its exact native extent: starting at the dispatch base
    (the grid points `base + 4k` that lie in reached instructions of the body are skipped), the maximal run of dwords
    that each carry exactly one HIGHLOW relocation at the cell start, overlap no reached instruction and hold an
    address inside the body. Every cell becomes a CFG successor of the dispatch, must be a reached instruction and is
    a `d7_case_target` field of the strict proof, bound to the same internal instruction offset in both images. The
    run is computed when the walk has drained and recomputed from the final code at the end; a run that changes
    (code grown into it) refuses. The dispatch displacement must be relocated and is bound to the same internal
    offset. Single-byte `nop` alignment (1..3 bytes of 0x90, no relocation) right after an unconditional transfer
    and right before a table or a reached instruction is admitted only in a body with such a table (FastMove's
    `nop {Align Jump Table}` and its target alignment).

(b) computed jumps and calls that leave the routine: `jmp reg`, `jmp [reg+N]`, `jmp [abs]`, `call [abs]`
    (System InvokeImplGetter `jmp [ecx]`/`jmp ecx`, _CallDynaInst `jmp esi`, _LStrCatN/_WStrCatN `jmp eax`,
    _RaiseExcept `jmp [RaiseExceptionProc]`). An indirect `jmp` is a terminal edge (no successor in the body), an
    indirect `call` returns to its fall-through as in d7_case_link. A relocated absolute operand must point outside
    the body and is an ordinary image field the strict proof binds to the same native object (pinned symbol, typed
    span); an unrelocated absolute operand refuses. Because such an edge's target is not walked, the body may hold no
    relocated address operand into itself other than a table base (and the finally frame's handler/continuation):
    a computed jump can only leave the routine.

Everything else is d7_case_link itself: closed walk from the entry (and the finally frame), code/table/padding
coverage of every byte of the extent, no conditional jump out of the body (`case_external_condition`; d7-basm-bounds-v1
admits only the unconditional tail jump as well), relocated image immediates, the strict field-by-field proof with
`non_address_bytes_differ` over the whole extent and the shape-checked replay. The BASM opcode set and the string
instruction segment rule are d7_basm_bounds' (imported, SHA-pinned). The profile is `d7-basm-indirect-v1`; rows
carry the case-style receipt (compiled_case_shape) and replay through this module's `replay`.
"""
import hashlib
from pathlib import Path
import types

import d7_basm_bounds as BASM_BOUNDS

PROFILE = 'd7-basm-indirect-v1'
SOURCE = Path(__file__).resolve().parent / 'd7_case_link.py'
SOURCE_SHA256 = '10db449806cff31d7dd39e8120058beaade08d73fb747ce577f7d7927df13a58'
BASM_FILE = Path(BASM_BOUNDS.__file__).resolve()
BASM_SHA256 = '91b07cf215c8d939dd58116a16a55a1a8f54d39143e64401123b0ef8453363dc'
# the opcode set of d7-basm-bounds-v1: the regex-62 EXTRA set with cmc/btr and the BASM set
OPCODES = frozenset({'bt', 'bts', 'cmc', 'btr'}) | BASM_BOUNDS.BASM
STRING = frozenset(BASM_BOUNDS._STRING)

EDITS = (
    ("PROFILE='d7-guarded-dense-case-v1'\n", f"PROFILE='{PROFILE}'\n"),
    (" pending=deque([start]);seen={};tables={};edges=[];relocs=a.relocation_types(pe)\n",
     " pending=deque([start]);seen={};tables={};edges=[];relocs=a.relocation_types(pe);unguarded=[];opaque=[]\n"),
    (" while pending:\n",
     " while pending or _resolve(start,upper,raw,relocs,seen,unguarded,tables,edges,pending):\n"),
    # the BASM opcode set and string-instruction rule of d7-basm-bounds-v1 (implicit es:[edi]; never FS/GS)
    ("  if i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS:raise a.LinkFailure('case_opcode',i.mnemonic)\n"
     "  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands):\n",
     "  string=i.mnemonic.split()[-1] in BASM_STRING and not set(bytes(i.bytes)[:4])&{0x64,0x65}\n"
     "  if i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS|BASM_OPCODES:raise a.LinkFailure('case_opcode',i.mnemonic)\n"
     "  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands) and not string:\n"),
    # indirect jumps: an in-body relocated base is a jump table (guarded as d7_case_link, else exact native extent);
    # every other indirect jmp leaves the routine (terminal); indirect calls also through a relocated absolute cell
    ("   elif jump:\n"
     "    if op.type!=X86_OP_MEM or op.size!=4 or op.mem.base or not op.mem.index or op.mem.scale!=4 or op.mem.segment:raise a.LinkFailure('case_dispatch_encoding')\n"
     "    table=op.mem.disp&0xffffffff\n"
     "    if table!=at+i.size or relocs.get(at+i.disp_offset)!=3:raise a.LinkFailure('case_table_location_or_relocation')\n"
     "    prev=[q for q in seen.values()if q.address+q.size==at]\n"
     "    if len(prev)!=1 or prev[0].mnemonic!='ja':raise a.LinkFailure('case_unsigned_guard_missing')\n"
     "    guard=prev[0];cmp=[q for q in seen.values()if q.address+q.size==guard.address]\n"
     "    if len(cmp)!=1:raise a.LinkFailure('case_compare_missing')\n"
     "    cmp=cmp[0]\n"
     "    if cmp.mnemonic!='cmp'or len(cmp.operands)!=2 or cmp.operands[0].type!=X86_OP_REG or cmp.operands[0].size!=4 or cmp.operands[0].reg!=op.mem.index or cmp.operands[1].type!=X86_OP_IMM:raise a.LinkFailure('case_guard_register')\n",
     "   elif jump:\n"
     "    if op.size!=4 or op.type not in (X86_OP_REG,X86_OP_MEM) or op.type==X86_OP_MEM and op.mem.segment:raise a.LinkFailure('basm_indirect_encoding')\n"
     "    reloc=op.type==X86_OP_MEM and i.disp_size==4 and relocs.get(at+i.disp_offset)==3\n"
     "    table=op.mem.disp&0xffffffff if op.type==X86_OP_MEM else None\n"
     "    if not reloc:\n"
     "     if op.type==X86_OP_MEM and not op.mem.base and not op.mem.index:raise a.LinkFailure('basm_indirect_unrelocated_absolute')\n"
     "     opaque.append(at);continue\n"
     "    if not start<=table<upper:opaque.append(at);continue\n"
     "    if op.mem.base or not op.mem.index or op.mem.scale!=4:raise a.LinkFailure('case_dispatch_encoding')\n"
     "    prev=[q for q in seen.values()if q.address+q.size==at]\n"
     "    guard=prev[0] if len(prev)==1 and prev[0].mnemonic=='ja' else None\n"
     "    cmp=[q for q in seen.values()if guard is not None and q.address+q.size==guard.address]\n"
     "    cmp=cmp[0] if len(cmp)==1 else None\n"
     "    if cmp is None or cmp.mnemonic!='cmp'or len(cmp.operands)!=2 or cmp.operands[0].type!=X86_OP_REG or cmp.operands[0].size!=4 or cmp.operands[0].reg!=op.mem.index or cmp.operands[1].type!=X86_OP_IMM:\n"
     "     unguarded.append((at,table));continue\n"),
    ("    tables[table]={'dispatch':at,'compare':cmp.address,'guard':guard.address,'count':count,'targets':targets};continue\n"
     "   else:\n"
     "    dynamic=op.size==4 and(op.type==X86_OP_REG or(op.type==X86_OP_MEM and(op.mem.base or op.mem.index)))\n",
     "    tables[at]={'dispatch':at,'base':table,'table':table,'compare':cmp.address,'guard':guard.address,'count':count,'targets':targets};continue\n"
     "   else:\n"
     "    reloc=op.type==X86_OP_MEM and i.disp_size==4 and relocs.get(at+i.disp_offset)==3\n"
     "    dynamic=op.size==4 and(op.type==X86_OP_REG or(op.type==X86_OP_MEM and not op.mem.segment and(op.mem.base or op.mem.index or reloc)))\n"
     "    if reloc and start<=(op.mem.disp&0xffffffff)<upper:raise a.LinkFailure('basm_indirect_call_into_body')\n"),
    (" if not tables:raise a.LinkFailure('case_table_required')\n"
     " end=max(i.address+i.size for i in seen.values());covered={}\n",
     " if not tables and not opaque:raise a.LinkFailure('basm_indirect_required')\n"
     " _stable(start,upper,raw,relocs,seen,unguarded,tables)\n"
     " end=max([i.address+i.size for i in seen.values()]+[t['table']+4*t['count'] for t in tables.values()]);covered={}\n"),
    (" for at,t in tables.items():\n"
     "  for b in range(at,at+4*t['count']):\n"
     "   if b in covered:raise a.LinkFailure('case_code_data_overlap')\n"
     "   covered[b]='data'\n"
     "  if any(dst in (t['guard'],t['dispatch'])for src,dst in edges):raise a.LinkFailure('case_guard_bypassed')\n"
     "  if any(dst not in seen for dst in t['targets']):raise a.LinkFailure('case_cell_not_instruction')\n"
     " if set(covered)!=set(range(start,end)):raise a.LinkFailure('case_unowned_gap')\n",
     " for at,t in tables.items():\n"
     "  for b in range(t['table'],t['table']+4*t['count']):\n"
     "   if covered.get(b,'data')!='data':raise a.LinkFailure('case_code_data_overlap')\n"
     "   covered[b]='data'\n"
     "  if t['guard'] is not None and any(dst in (t['guard'],t['dispatch'])for src,dst in edges):raise a.LinkFailure('case_guard_bypassed')\n"
     "  if any(dst not in seen for dst in t['targets']):raise a.LinkFailure('case_cell_not_instruction')\n"
     " padding=_padding(start,end,raw,relocs,seen,covered,tables)\n"
     " if set(covered)!=set(range(start,end)):raise a.LinkFailure('case_unowned_gap')\n"),
    (" for at,t in tables.items():\n"
     "  for k,target in enumerate(t['targets']):fields.append(a.Field(at-start+4*k,4,'d7_case_target',target,False))\n",
     " internal={t['base'] for t in tables.values()}|({seh['handler'],seh['continuation']} if seh else set())\n"
     " if any(not f.relative and start<=f.target<end and f.target not in internal for f in fields):raise a.LinkFailure('basm_internal_address_operand')\n"
     " cells={t['table']+4*k:target for t in tables.values() for k,target in enumerate(t['targets'])}\n"
     " for cell,target in sorted(cells.items()):fields.append(a.Field(cell-start,4,'d7_case_target',target,False))\n"),
    (" shape={'profile':PROFILE,'instructions':[[i.address-start,i.size]for i in ins],'tables':[{'offset':at-start,'dispatch':t['dispatch']-start,'compare':t['compare']-start,'guard':t['guard']-start,'count':t['count'],'targets':[q-start for q in t['targets']]}for at,t in sorted(tables.items())],'seh':seh,'size':end-start}\n",
     " rel=lambda x:None if x is None else x-start\n"
     " shape={'profile':PROFILE,'instructions':[[i.address-start,i.size]for i in ins],'tables':[{'offset':t['table']-start,'base':t['base']-start,'dispatch':t['dispatch']-start,'compare':rel(t['compare']),'guard':rel(t['guard']),'count':t['count'],'targets':[q-start for q in t['targets']]}for at,t in sorted(tables.items())],'opaque':[x-start for x in sorted(opaque)],'padding':padding,'seh':seh,'size':end-start}\n"),
    # the strict proof: the whole shape must agree; a dispatch base is an internal offset like a table start
    ("    if left_shape['instructions'] != right_shape['instructions'] or left_shape['tables'] != right_shape['tables']:raise LinkFailure('case_layout_differs')\n",
     "    if any(left_shape[k] != right_shape[k] for k in ('instructions','tables','opaque','padding','size')):raise LinkFailure('case_layout_differs')\n"),
    ("    table_offsets = {t['offset'] for t in left_shape['tables']}\n",
     "    table_offsets = {t['offset'] for t in left_shape['tables']} | {t['base'] for t in left_shape['tables']}\n"),
)

_HELPER = '''

MAX_SKIP, MAX_CELLS = 64, 1024


def _code(seen):
    return {b for at, q in seen.items() for b in range(at, at + q.size)}


def _run(start, upper, raw, relocs, code, base):
    """d7-basm-indirect-v1: the exact native extent of an unguarded asm jump table read by `jmp [base + reg*4]`."""
    p, skipped = base, 0
    while p + 4 <= upper and any(b in code for b in range(p, p + 4)):
        p += 4; skipped += 1
        if skipped > MAX_SKIP:
            raise a.LinkFailure('basm_table_base_skip')
    cells = []
    while (p + 4 <= upper and relocs.get(p) == 3 and not any(r in relocs for r in range(p + 1, p + 4))
           and not any(b in code for b in range(p, p + 4))):
        target = struct.unpack_from('<I', raw, p - start)[0]
        if not start <= target < upper:
            raise a.LinkFailure('case_cell_outside_body')
        cells.append((p, target)); p += 4
        if len(cells) > MAX_CELLS:
            raise a.LinkFailure('basm_table_count')
    if not cells:
        raise a.LinkFailure('basm_table_extent')
    return cells


def _resolve(start, upper, raw, relocs, seen, unguarded, tables, edges, pending):
    """When the walk has drained: fix the extent of every unresolved unguarded dispatch and walk its cells."""
    open_ = [(at, base) for at, base in unguarded if at not in tables]
    if not open_:
        return False
    code = _code(seen)
    for at, base in open_:
        cells = _run(start, upper, raw, relocs, code, base)
        tables[at] = {'dispatch': at, 'base': base, 'table': cells[0][0], 'compare': None, 'guard': None,
                      'count': len(cells), 'targets': [t for _, t in cells]}
        for _, target in cells:
            edges.append((at, target)); pending.append(target)
    return True


def _stable(start, upper, raw, relocs, seen, unguarded, tables):
    """Every unguarded extent recomputed from the final code is the one walked."""
    code = _code(seen)
    for at, base in unguarded:
        cells = _run(start, upper, raw, relocs, code, base)
        t = tables[at]
        if t['table'] != cells[0][0] or t['targets'] != [target for _, target in cells]:
            raise a.LinkFailure('basm_table_extent_unstable')


def _padding(start, end, raw, relocs, seen, covered, tables):
    """1..3 single-byte nops (0x90, no relocation) right after an unconditional transfer and right before a table or
    a reached instruction, in a body with a jump table: the source's alignment `nop`s. Other gaps stay unowned."""
    rows, at = [], start
    starts = {t['table'] for t in tables.values()}
    while at < end:
        if at in covered:
            at += 1; continue
        hi = at
        while hi < end and hi not in covered:
            hi += 1
        prev = next((q for q in seen.values() if q.address + q.size == at), None)
        if (tables and hi - at <= 3 and raw[at - start:hi - start] == b'\\x90' * (hi - at)
                and not any(r in relocs for r in range(at, hi)) and prev is not None
                and (prev.group(capstone.CS_GRP_RET) or prev.mnemonic == 'jmp') and (hi in seen or hi in starts)):
            for b in range(at, hi):
                covered[b] = 'padding'
            rows.append([at - start, hi - at])
        at = hi
    return rows
'''


def _load():
    assert hashlib.sha256(BASM_FILE.read_bytes()).hexdigest() == BASM_SHA256, 'pinned d7_basm_bounds changed'
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_indirect_impl')
    module.__file__ = str(SOURCE)
    module.BASM_OPCODES, module.BASM_STRING = OPCODES, STRING
    exec(compile(text + _HELPER, str(SOURCE) + ' [basm indirect]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
