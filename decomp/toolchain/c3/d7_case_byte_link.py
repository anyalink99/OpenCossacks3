"""Version 1 guarded two-level case tables (a byte index table, then the dword jump table): the accepted d7_case_link
profile with that one dispatch form admitted.

Delphi 7 compiles a dense `case` whose labels share a few targets as

    cmp r32, N ; ja default ; mov r8, byte ptr [r32 + B] ; jmp dword ptr [r32*4 + T]
    B: N+1 bytes (indices into T) ; T: M dword cells (HIGHLOW relocated code addresses)

where r8 is the low byte of r32, B starts right after the jmp and T right after B. `d7_case_link`
(d7-guarded-dense-case-v1) admits only the one-level form (`jmp [r32*4 + T]` with T right after the jmp) and refuses
this one with `case_table_location_or_relocation`. This module loads the SHA-pinned d7_case_link source, applies the
record-copy and `cmc` admissions of d7_case_cmc unchanged, and admits exactly the two-level form:

* the instruction right before the jmp is `mov r8, byte ptr [r32 + B]` with r8 the low byte of the dispatch index
  register r32, no index register, B = the jmp's end, and a HIGHLOW relocation on B's displacement field;
* the guard `cmp r32, N; ja` precedes the mov; the byte table holds N+1 bytes without relocations, every byte < M
  where M = max byte + 1 (2..256 bytes, 1..256 cells); T = B + N + 1 carries the relocation on the jmp's displacement;
* `bts`/`btr` (Include/Exclude on a set variable: bit operations without control flow, as d7_btr_bounds admits)
  are admitted beside the copies and `cmc`;
* a direct `jmp` right after a table that no path reaches (Delphi's jump past a case without `else`) is code of
  the body when its target is an instruction of the body;
* both tables are data in the coverage map (no instruction or edge may enter them), the mov is part of the guarded
  dispatch (no edge may enter it), and the mov's operand to B is an internal table address in the strict proof.

Tables, guards, coverage, relocations of every cell, the strict proof and the replay are otherwise the accepted code;
the shape records the byte table (offset, length) so a compiled and a native body must agree on both tables.
"""
import hashlib
import types

import d7_case_cmc as CMC

PROFILE = 'd7-guarded-two-level-case-v1'
SOURCE, SOURCE_SHA256 = CMC.SOURCE, CMC.SOURCE_SHA256
_DISPATCH_OLD = (
    "    table=op.mem.disp&0xffffffff\n"
    "    if table!=at+i.size or relocs.get(at+i.disp_offset)!=3:raise a.LinkFailure('case_table_location_or_relocation')\n"
    "    prev=[q for q in seen.values()if q.address+q.size==at]\n"
    "    if len(prev)!=1 or prev[0].mnemonic!='ja':raise a.LinkFailure('case_unsigned_guard_missing')\n")
_DISPATCH_NEW = (
    "    table=op.mem.disp&0xffffffff\n"
    "    prev=[q for q in seen.values()if q.address+q.size==at]\n"
    "    byte=None\n"
    "    if len(prev)==1 and prev[0].mnemonic=='mov' and len(prev[0].operands)==2:\n"
    "     d,s=prev[0].operands\n"
    "     if(d.type==X86_OP_REG and d.size==1 and s.type==X86_OP_MEM and s.size==1 and s.mem.base==op.mem.index and not s.mem.index\n"
    "        and not s.mem.segment and LOW8.get(op.mem.index)==d.reg and(s.mem.disp&0xffffffff)==at+i.size):\n"
    "      if relocs.get(prev[0].address+prev[0].disp_offset)!=3:raise a.LinkFailure('case_byte_table_relocation')\n"
    "      byte=prev[0];prev=[q for q in seen.values()if q.address+q.size==byte.address]\n"
    "    if byte is None and table!=at+i.size or relocs.get(at+i.disp_offset)!=3:raise a.LinkFailure('case_table_location_or_relocation')\n"
    "    if len(prev)!=1 or prev[0].mnemonic!='ja':raise a.LinkFailure('case_unsigned_guard_missing')\n")
_COUNT_OLD = (
    "    count=cmp.operands[1].imm+1\n"
    "    if not 2<=count<=256 or table+count*4>upper:raise a.LinkFailure('case_table_count')\n")
_COUNT_NEW = (
    "    count=cmp.operands[1].imm+1\n"
    "    nbytes=0\n"
    "    if byte is not None:\n"
    "     nbytes=count;bt=at+i.size\n"
    "     if not 2<=nbytes<=256 or table!=bt+nbytes or table>upper:raise a.LinkFailure('case_byte_table_count')\n"
    "     if any(q in relocs for q in range(bt-3,table)):raise a.LinkFailure('case_byte_table_relocated')\n"
    "     count=max(raw[bt-start:table-start])+1\n"
    "     if not 1<=count<=256:raise a.LinkFailure('case_byte_table_count')\n"
    "     byte_tables[bt]=(nbytes,byte.address)\n"
    "    elif not 2<=count<=256:raise a.LinkFailure('case_table_count')\n"
    "    if table+count*4>upper:raise a.LinkFailure('case_table_count')\n")
_TABLE_OLD = "    tables[table]={'dispatch':at,'compare':cmp.address,'guard':guard.address,'count':count,'targets':targets};continue\n"
_TABLE_NEW = ("    tables[table]={'dispatch':at,'compare':cmp.address,'guard':guard.address,'count':count,'targets':targets,"
              "'bytes':(at+i.size,nbytes,byte.address)if byte is not None else None};continue\n")
_INIT_OLD = " pending=deque([start]);seen={};tables={};edges=[];relocs=a.relocation_types(pe)\n"
_INIT_NEW = " pending=deque([start]);seen={};tables={};byte_tables={};edges=[];relocs=a.relocation_types(pe)\n"
_COVER_OLD = ("  if any(dst in (t['guard'],t['dispatch'])for src,dst in edges):raise a.LinkFailure('case_guard_bypassed')\n")
_COVER_NEW = ("  if t['bytes']:\n"
              "   for b in range(t['bytes'][0],t['bytes'][0]+t['bytes'][1]):\n"
              "    if b in covered:raise a.LinkFailure('case_code_data_overlap')\n"
              "    covered[b]='data'\n"
              "  if any(dst in (t['guard'],t['dispatch'])+((t['bytes'][2],)if t['bytes']else())for src,dst in edges):raise a.LinkFailure('case_guard_bypassed')\n")
_SHAPE_OLD = "'count':t['count'],'targets':[q-start for q in t['targets']]}for at,t in sorted(tables.items())]"
_SHAPE_NEW = ("'count':t['count'],'targets':[q-start for q in t['targets']],"
              "'bytes':[t['bytes'][0]-start,t['bytes'][1],t['bytes'][2]-start]if t['bytes']else None}for at,t in sorted(tables.items())]")
_OFFSETS_OLD = "    table_offsets = {t['offset'] for t in left_shape['tables']}\n"
_OFFSETS_NEW = ("    table_offsets = {t['offset'] for t in left_shape['tables']} | "
                "{t['bytes'][0] for t in left_shape['tables'] if t.get('bytes')}\n")
# Delphi 7 ends a case statement without `else` that is followed by more code with a direct `jmp` to the statement
# after the case, emitted right after the jump table although no path reaches it (the guard's `ja` goes there
# directly). Both images carry that jmp; it is admitted as code of the body only when it is a direct jmp right after a
# table whose target is an instruction of the body, so the coverage map and the strict proof own its bytes.
_DEAD_OLD = " if not tables:raise a.LinkFailure('case_table_required')\n"
_DEAD_NEW = (" if not tables:raise a.LinkFailure('case_table_required')\n"
             " for t0,t in sorted(tables.items()):\n"
             "  after=t0+4*t['count']\n"
             "  if after in seen or after>=upper:continue\n"
             "  j=next(md.disasm(raw[after-start:],after,count=1),None)\n"
             "  if j is None or j.mnemonic!='jmp' or j.operands[0].type!=X86_OP_IMM or after+j.size>upper:continue\n"
             "  dst=j.operands[0].imm&0xffffffff\n"
             "  if dst in seen:seen[after]=j;edges.append((after,dst))\n")
_LOW8_OLD = "PROFILE='d7-guarded-dense-case-v1'\n"
EDITS = ((CMC.EDITS[0][0], CMC.EDITS[0][1].replace(repr(CMC.PROFILE), repr(PROFILE)) +
          "from capstone.x86_const import X86_REG_EAX,X86_REG_ECX,X86_REG_EDX,X86_REG_EBX,X86_REG_AL,X86_REG_CL,X86_REG_DL,X86_REG_BL\n"
          "SETBITS=frozenset(['bts','btr'])\n"
          "LOW8={X86_REG_EAX:X86_REG_AL,X86_REG_ECX:X86_REG_CL,X86_REG_EDX:X86_REG_DL,X86_REG_EBX:X86_REG_BL}\n"),
         (CMC.EDITS[1][0], CMC.EDITS[1][1].replace("and not copy:raise a.LinkFailure('case_opcode'",
                                                  "and not copy and i.mnemonic not in SETBITS:raise a.LinkFailure('case_opcode'")),
         (_INIT_OLD, _INIT_NEW), (_DISPATCH_OLD, _DISPATCH_NEW), (_COUNT_OLD, _COUNT_NEW), (_TABLE_OLD, _TABLE_NEW),
         (_COVER_OLD, _COVER_NEW), (_SHAPE_OLD, _SHAPE_NEW), (_OFFSETS_OLD, _OFFSETS_NEW), (_DEAD_OLD, _DEAD_NEW))
assert CMC.EDITS[0][0] == _LOW8_OLD


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'd7_case_link source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_case_byte_impl')
    module.__file__ = str(SOURCE)
    exec(compile(text, str(SOURCE) + ' [two-level]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
bounded, prove, replay = _impl.bounded, _impl.prove, _impl.replay
