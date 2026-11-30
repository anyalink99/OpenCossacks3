"""Version 1 rule for instructions the bounds profiles do not model yet (owner-approved 2026-11-30).

Delphi 7 emits, or readable BASM in a Pascal routine contains, a few instructions that the frozen walks (regex-62
bitset_finally and its bounds versions, d7_frames_bounds_v2/v3, d7_except_cfg_v2) refuse although both images carry the
same bytes:

* bit tests `bt`/`bts`/`btr` with a register or an immediate bit index (Include/Exclude/`in` on a set), also inside
  except, finally and case bodies;
* `fnclex` (SafeLoadLibrary's FPU reset), `int3` (`asm int 3 end`);
* the string moves `movsb`, `movsw`, `movsd`, `rep movsb`, `rep movsd` (record copies of odd sizes);
* the SSE logic operations `andps`/`andnps`/`orps`/`xorps` and their `pd` forms (FastCode CPU probes).

`admit(ins, relocations)` accepts an instruction only when it is exactly one of these encodings:

* it neither branches, calls nor returns (none of these opcodes can; the group test is asserted anyway);
* its prefix bytes are exactly the ones its encoding needs (66 for movsw and the pd forms, F3 for rep); every other
  prefix, in particular a segment override (26/2E/36/3E/64/65), the address-size 67, lock F0 and F2, is refused, so a
  string move uses only its implicit es:[edi]/ds:[esi] and an explicit segment form stays refused;
* `int3` is the one-byte CC (not CD 03), `fnclex` is exactly DB E2 (not the waiting 9B DB E2);
* a memory operand carries no segment override; an absolute one (no base, no index) has a HIGHLOW relocation on its
  displacement, so the strict proof (address_link.prove_body: the field layouts must agree in both images and every
  field must be bound to the same native object) binds it like any global operand.

`admit` returns the class name or None; it never widens anything else. The walks that use it keep every other check:
closed CFG, frame shapes, owned bytes and the byte-for-byte proof. `STRING` lists the exact string-move encodings whose
implicit es: operand is the flat data segment.
"""
import capstone
from capstone.x86_const import X86_OP_MEM

VERSION = 'd7-opcodes-v1'
_SEGMENT_PREFIXES = frozenset({0x26, 0x2E, 0x36, 0x3E, 0x64, 0x65})
_ALL_PREFIXES = _SEGMENT_PREFIXES | {0x66, 0x67, 0xF0, 0xF2, 0xF3}
STRING = {
    bytes.fromhex('a4'): 'movsb', bytes.fromhex('a5'): 'movsd', bytes.fromhex('66a5'): 'movsw',
    bytes.fromhex('f3a4'): 'rep movsb', bytes.fromhex('f3a5'): 'rep movsd',
}
EXACT = {bytes.fromhex('cc'): 'int3', bytes.fromhex('dbe2'): 'fnclex'}
# bit tests: 0F <op> /r with a register bit index, or 0F BA /<digit> ib with an immediate one
BIT = {'bt': 0xA3, 'bts': 0xAB, 'btr': 0xB3}
BIT_IMM = {'bt': 4, 'bts': 5, 'btr': 6}
SSE = {'andps': (0x54, b''), 'andnps': (0x55, b''), 'orps': (0x56, b''), 'xorps': (0x57, b''),
       'andpd': (0x54, b'\x66'), 'andnpd': (0x55, b'\x66'), 'orpd': (0x56, b'\x66'), 'xorpd': (0x57, b'\x66')}
MNEMONICS = frozenset(set(STRING.values()) | set(EXACT.values()) | set(BIT) | set(SSE))


def _split(data):
    k = 0
    while k < len(data) and data[k] in _ALL_PREFIXES:
        k += 1
    return data[:k], data[k:]


def _memory_ok(ins, relocations):
    for op in ins.operands:
        if op.type != X86_OP_MEM:
            continue
        if op.mem.segment:
            return False
        if not op.mem.base and not op.mem.index:
            if ins.disp_size != 4 or relocations.get(ins.address + ins.disp_offset) != 3:
                return False
    return True


def admit(ins, relocations):
    """The class of an admitted instruction (see the module text), else None."""
    data = bytes(ins.bytes)
    if ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_RET):
        return None
    if data in STRING:
        return 'string' if ins.mnemonic == STRING[data] else None
    if data in EXACT:
        return 'exact' if ins.mnemonic == EXACT[data] else None
    prefixes, body = _split(data)
    if ins.mnemonic in BIT:
        if prefixes or len(body) < 3 or body[0] != 0x0F:
            return None
        if not (body[1] == BIT[ins.mnemonic] or (body[1] == 0xBA and (body[2] >> 3) & 7 == BIT_IMM[ins.mnemonic])):
            return None
        return 'bit' if _memory_ok(ins, relocations) else None
    if ins.mnemonic in SSE:
        opcode, needed = SSE[ins.mnemonic]
        if prefixes != needed or len(body) < 3 or body[0] != 0x0F or body[1] != opcode:
            return None
        return 'sse_logic' if _memory_ok(ins, relocations) else None
    return None


def string_move(ins):
    """An exact, unprefixed (except rep / 66) string move whose es:/ds: operands are implicit."""
    return STRING.get(bytes(ins.bytes)) == ins.mnemonic
