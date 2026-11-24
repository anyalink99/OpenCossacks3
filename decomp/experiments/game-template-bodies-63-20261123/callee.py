"""Register arguments a native callee can read.

`regargs(va)` walks the callee's paths from its entry (both sides of every conditional branch,
following direct jumps and the register arguments of direct calls) and records which of eax, edx
and ecx are read before they are written. Delphi's register convention passes the first three
ordinal arguments in eax, edx, ecx, so a routine that never reads ecx before writing it takes at
most two register arguments. The answer is an upper bound used to drop register values that are
merely left over from earlier code; when the walk cannot finish (indirect jumps, a long or
unknown body) it returns 3, which restricts nothing.
"""
import functools
import capstone
from capstone import x86
from image import IMG, B, CLO, CHI

_md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
_md.detail = True
ARGS = ('eax', 'edx', 'ecx')
FAM = {r: a for a in ARGS for r in {'eax': ('eax', 'ax', 'al', 'ah'), 'edx': ('edx', 'dx', 'dl', 'dh'),
                                       'ecx': ('ecx', 'cx', 'cl', 'ch')}[a]}
LIMIT = 400


def _insn(va):
    off = va - B
    return next(_md.disasm(bytes(IMG[off:off + 16]), va, 1), None)


def _rw(i):
    """Argument registers read and fully written by one instruction."""
    regs_read, regs_write = i.regs_access()
    rd = {FAM[i.reg_name(r)] for r in regs_read if i.reg_name(r) in FAM}
    wr = {FAM[i.reg_name(r)] for r in regs_write if i.reg_name(r) in FAM}  # a byte argument is written as dl/cl
    if i.mnemonic in ('xor', 'sub') and len(i.operands) == 2 and i.operands[0].type == x86.X86_OP_REG \
            and i.operands[1].type == x86.X86_OP_REG and i.operands[0].reg == i.operands[1].reg:
        rd.discard(FAM.get(i.reg_name(i.operands[0].reg)))
    return rd, wr


@functools.lru_cache(maxsize=None)
def stack_bytes(va):
    """Bytes of stack arguments the routine at va pops (`ret N`), or None when its rets disagree
    or cannot be found within the walk limit."""
    if not (CLO <= va < CHI):
        return None
    seen, stack, rets = set(), [va], set()
    while stack and len(seen) < LIMIT:
        a = stack.pop()
        while a not in seen and len(seen) < LIMIT:
            seen.add(a)
            i = _insn(a)
            if i is None:
                return None
            if i.mnemonic == 'ret':
                rets.add(i.operands[0].imm if i.operands else 0); break
            if i.mnemonic == 'jmp':
                if i.operands[0].type != x86.X86_OP_IMM:
                    return None
                t = i.operands[0].imm
                if t < va or t > va + 0x10000:
                    return None
                a = t; continue
            if (i.mnemonic.startswith('j') or i.mnemonic.startswith('loop')) and i.operands[0].type == x86.X86_OP_IMM:
                stack.append(i.operands[0].imm)
            a += i.size
    return rets.pop() if len(rets) == 1 else None


@functools.lru_cache(maxsize=None)
def regargs(va, depth=0):
    """Upper bound (0..3) on the number of register arguments read by the routine at va."""
    if not (CLO <= va < CHI) or depth > 3:
        return 3
    read = set()
    seen = {}
    stack = [(va, frozenset())]
    steps = 0
    while stack:
        a, written = stack.pop()
        while True:
            steps += 1
            if steps > LIMIT:
                return 3
            if seen.get(a, None) is not None and seen[a] <= written:
                break
            seen[a] = written
            i = _insn(a)
            if i is None:
                return 3
            m = i.mnemonic
            if m == 'call':
                if i.operands[0].type == x86.X86_OP_IMM:
                    n = regargs(i.operands[0].imm, depth + 1)
                else:
                    n = 3
                read |= {r for r in ARGS[:n] if r not in written}
                written = written | set(ARGS)  # the callee's results and scratch registers
                a += i.size
                continue
            rd, wr = _rw(i)
            read |= {r for r in rd if r not in written}
            written = written | wr
            if m == 'ret':
                break
            if m == 'jmp':
                if i.operands[0].type != x86.X86_OP_IMM:
                    return 3
                t = i.operands[0].imm
                if not (CLO <= t < CHI):
                    return 3
                if t < va or t > va + 0x10000:
                    # a tail jump into another routine passes the registers on
                    n = regargs(t, depth + 1)
                    read |= {r for r in ARGS[:n] if r not in written}
                    break
                a = t
                continue
            if m.startswith('j') or m.startswith('loop'):
                if i.operands[0].type != x86.X86_OP_IMM:
                    return 3
                stack.append((i.operands[0].imm, written))
            a += i.size
    return max([ARGS.index(r) + 1 for r in read], default=0)
