"""Pair an overloaded stock routine of a round's DLL with its native routine by body.

A unit that uses a stock Delphi unit (SysUtils, Classes, Windows, Math) links that unit's precompiled DCU code into the
round's DLL. Overloaded routines (SysUtils.Format, IntToStr, Trim, ...) then appear several times in the round's MAP
under one name, and the round build drops such names as ambiguous: a call to one of them cannot be bound. The DLL and
the game link the same Delphi 7 DCU code, so the overload the native routine is compiles to the same instruction
stream up to its address operands. `same_body` compares the two streams instruction by instruction (mnemonic, size and
operand text with image addresses masked); a binding is made only when exactly one compiled overload matches.
"""
import re

import capstone

from address_link import image_bytes

_MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)

_ADDR = re.compile(r'0x[0-9a-f]{6,8}')


def _norm(ins):
    return [(i.mnemonic, i.size, _ADDR.sub('A', i.op_str)) for i in ins]


def body_size(entries, address):
    """Bytes from `address` to the next MAP entry of the code segment."""
    later = sorted(q['address'] for q in entries if q['segment'] == 1 and q['address'] > address)
    return later[0] - address if later else None


def same_body(compiled, address, native, target, size):
    if not size or size > 65536:
        return False
    try:
        a = list(_MD.disasm(image_bytes(compiled, address, size), address))
        b = list(_MD.disasm(image_bytes(native, target, size), target))
    except Exception:
        return False
    # the routine's code up to its last ret (literals placed after the code are compared by the caller's own proof)
    end = max((k for k, i in enumerate(a) if i.mnemonic == 'ret'), default=None)
    if end is None or len(b) <= end:
        return False
    return _norm(a[:end + 1]) == _norm(b[:end + 1])


def pick(compiled, native, entries, addresses, target):
    """The single compiled overload among `addresses` whose body matches the native routine at `target`, or None."""
    hits = [a for a in addresses if same_body(compiled, a, native, target, body_size(entries, a))]
    return hits[0] if len(hits) == 1 else None
