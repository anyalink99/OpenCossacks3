"""Version 1 class-reference binder for esi/edi/ebp destinations (d7-vmt-anyreg-v1).

The accepted VMT binder of the probe and of every round build (`vmt_bindings`, `X is T`) binds a compiled
`mov r32, [slot]` operand to the native operand of the same instruction only for eax/ebx/ecx/edx destinations: both
slots lie in an executable section, hold their own address + 76 (the vmtSelfPtr of a VMT) and the compiled class is
named TC<native slot> (its ShortString vmtClassName at VMT - 44). The register allocator also loads a class reference
that a body tests several times into a callee-saved register (frmConfig 008EA4C0: `mov edi, [0x8DA7E8]` before four
`is TTntComboBox` tests), which that binder never looks at, so the strict proof refuses the operand
(`unresolved_address_identity`) although every byte compiles identically.

This rule is the same binder for exactly the three registers the accepted one leaves out (esi, edi, ebp; never esp):
the same instruction (`mov`) at the same body offset with the same length in both images, the same destination
register, the displacement relocated (HIGHLOW) in both images, both slots executable and holding slot + 76, the
compiled class named TC<native slot>, the compiled slot not bound yet or bound to the same native slot. Nothing else
is bound; the body proof (instructions, operand layout, CFG, every other operand) runs unchanged afterwards and the row
keeps its ordinary link proof. `replay` re-derives the records from the images.
"""
import re

from address_link import decode, image_bytes, relocation_types, sha

PROFILE = 'd7-vmt-anyreg-v1'
REGISTERS = ('esi', 'edi', 'ebp')
_OPERAND = re.compile(r'(esi|edi|ebp), dword ptr \[(0x[0-9a-f]+)\]')
_CODE = 0x20000000


def _executable(pe, va):
    section = pe.get_section_by_rva(va - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & _CODE)


def _dword(pe, va):
    return int.from_bytes(image_bytes(pe, va, 4), 'little')


def _self_slot(pe, slot):
    try:
        return _executable(pe, slot) and _dword(pe, slot) == slot + 76
    except Exception:
        return False


def class_name(pe, slot):
    """The ShortString vmtClassName of the VMT whose self-pointer slot is `slot` (VMT - 44)."""
    at = _dword(pe, slot + 76 - 44)
    return image_bytes(pe, at + 1, image_bytes(pe, at, 1)[0])


def bindings(compiled_pe, at, code, native_pe, va, raw, bind):
    """Bind TC<slot> class references loaded into esi/edi/ebp; returns {compiled slot: (native slot, class name)}."""
    c, n = compiled_pe, native_pe
    if len(code) != len(raw):
        return {}
    try:
        pairs = list(zip(decode(code, at), decode(raw, va)))
    except Exception:
        return {}
    crel, nrel = relocation_types(c), relocation_types(n)
    found = {}
    for a, b in pairs:
        if a.mnemonic != 'mov' or b.mnemonic != 'mov' or a.address - at != b.address - va or a.size != b.size:
            continue
        ma, mb = _OPERAND.fullmatch(a.op_str), _OPERAND.fullmatch(b.op_str)
        if not ma or not mb or ma[1] != mb[1]:
            continue
        if crel.get(a.address + a.size - 4) != 3 or nrel.get(b.address + b.size - 4) != 3:
            continue
        ct, nt = int(ma[2], 16), int(mb[2], 16)
        if not (_self_slot(c, ct) and _self_slot(n, nt)):
            continue
        try:
            name = class_name(c, ct)
        except Exception:
            continue
        if name != b'TC%08X' % nt:
            continue
        if bind.get(ct, nt) != nt:
            raise AssertionError(('vmt slot bound twice', hex(ct)))
        bind[ct] = nt
        found[ct] = (nt, name.decode('latin-1'))
    return found


def records(found, native_pe):
    """Report records (as the round build's vmt_bindings list): native slot, class, native VMT head hash."""
    return [dict(compiled_va=k, native_va=v[0], compiled_class=v[1], binding_profile=PROFILE,
                 native_vmt_sha256=sha(image_bytes(native_pe, v[0], 76))) for k, v in sorted(found.items())]


def replay(compiled_pe, at, code, native_pe, va, raw, bind, found):
    """Re-derive the bindings from the images (without the recorded ones): every record must come back identically."""
    base = {k: v for k, v in bind.items() if k not in found}
    again = bindings(compiled_pe, at, code, native_pe, va, raw, base)
    for k, v in found.items():
        if tuple(again.get(k, ())) != tuple(v):
            raise AssertionError('d7_vmt_anyreg_replay_mismatch_%08x' % k)
    return again
