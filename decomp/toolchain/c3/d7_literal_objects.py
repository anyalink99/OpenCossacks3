"""Version 1 identities for read-only literal objects addressed by a relocated operand.

The AnsiString literal rule (refcount -1, length, characters, #0) binds the usual Delphi string
constants. Three other compiler-emitted read-only objects are addressed the same way and were left
unbound (`unresolved_address_identity ... image_immediate`):

* PChar literals: the characters and their terminating #0 (no header);
* WideString literals: a four-byte byte length L before the address, L bytes and the two-byte #0;
* typed and set constants copied by `rep movsd`: 4*N bytes, N from the `mov ecx, N` of the copy.

A compiled operand is bound to the native operand at the same body offset only when both fields
are relocated, both targets lie in a code section of their image, the object kind is decided by the
native bytes, and the whole object is byte-identical in both images. No other operand is bound, and
the full body proof (address_link.prove_body) still checks every instruction and relocation.
"""
from address_link import decode, image_bytes, relocation_types

PROFILE = 'd7-literal-objects-v1'
CODE = 0x20000000


def _code_section(pe, target):
    section = pe.get_section_by_rva(target - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & CODE)


def _bytes(pe, target, size):
    try:
        return image_bytes(pe, target, size)
    except Exception:
        return None


def _pchar(pe, target):
    data = _bytes(pe, target, 4096)
    if data is None:
        return None
    end = data.find(b'\0')
    if end <= 0:
        return None
    text = data[:end]
    if any(c < 0x20 and c not in (9, 10, 13) for c in text):
        return None
    return end + 1


def _widestring(pe, target):
    head = _bytes(pe, target - 4, 4)
    if head is None:
        return None
    length = int.from_bytes(head, 'little')
    if not 0 < length < 8192 or length % 2:
        return None
    body = _bytes(pe, target, length + 2)
    if body is None or body[-2:] != b'\0\0':
        return None
    return length


def _movsd_sizes(code, address):
    """Operand field offset -> copied byte count, for `mov R, imm32` that feeds a `rep movsd`
    (R = esi) after a `mov ecx, N` within the next five instructions."""
    out = {}
    try:
        ins = decode(code, address)
    except Exception:
        return out
    for i, a in enumerate(ins):
        if a.mnemonic != 'mov' or not a.op_str.startswith('esi, 0x'):
            continue
        count = None
        for b in ins[i + 1:i + 6]:
            if b.mnemonic == 'mov' and b.op_str.startswith('ecx, '):
                try:
                    count = int(b.op_str[5:], 0)
                except ValueError:
                    count = None
            if b.mnemonic in ('rep movsd', 'movsd') and bytes(b.bytes) == bytes([0xF3, 0xA5]) and count:
                out[a.address + a.size - 4 - address] = 4 * count
                break
    return out


def bindings(compiled_pe, at, code, native_pe, va, raw, bind, native_relocations=None):
    """Add compiled->native identities of literal objects to `bind`; returns the added pairs."""
    nrel = native_relocations if native_relocations is not None else set(relocation_types(native_pe))
    crel = set(relocation_types(compiled_pe))
    sizes = _movsd_sizes(raw, va)
    added = {}
    for off in range(len(raw) - 3):
        if va + off not in nrel or at + off not in crel:
            continue
        nt = int.from_bytes(raw[off:off + 4], 'little')
        ct = int.from_bytes(code[off:off + 4], 'little')
        if ct in bind or not (_code_section(native_pe, nt) and _code_section(compiled_pe, ct)):
            continue
        lo = hi = None
        if off in sizes:
            lo, hi = 0, sizes[off]
        else:
            wide = _widestring(native_pe, nt)
            if wide is not None:
                lo, hi = -4, wide + 2
            else:
                plain = _pchar(native_pe, nt)
                if plain is not None:
                    lo, hi = 0, plain
        if lo is None:
            continue
        a, b = _bytes(native_pe, nt + lo, hi - lo), _bytes(compiled_pe, ct + lo, hi - lo)
        if a is None or a != b:
            continue
        bind[ct] = nt
        added[ct] = (nt, hi - lo)
    return added
