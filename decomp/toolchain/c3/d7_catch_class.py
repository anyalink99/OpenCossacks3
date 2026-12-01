"""d7-catch-class-v1: bind the class cell of a typed exception handler (`on E: TFoo do`) (NEST, wave 8).

Delphi 7 puts the relocated VMT self-pointer cell of the caught class into the handler table that follows
`jmp @HandleOnException` (count, then per entry: class cell, handler address).  The accepted exception CFGs
(d7_except_cfg*) already walk these tables and report each class cell as a `d7_catch_class` address field, but no
binder of the probe or the round build paired the compiled cell with the native one, so every typed handler body
was refused as `d7_except_unbound_operand_<compiled>_<native>_<offset>` (the one accepted example, round
LwoSurface, carried a hand-written one-off binding in its own build.py).

The rule is the operand-position twin of the accepted VMT binders (build.py vmt_bindings, d7-vmt-anyreg-v1): a
compiled catch cell binds to the native catch cell at the same body offset only when
  * both bodies were walked by the same exception CFG over extents of equal length and that walk reports the
    catch-class fields at the same offsets in both bodies (pairs are made by offset, nothing else);
  * each cell lies in an executable section and holds its own address + 76 (a VMT self-pointer, the same test as
    vmt_bindings);
  * the compiled class is named TC<native cell, 8 hex digits> (ShortString at VMT - 44), the convention of the
    accepted class-reference binders;
  * the native VMT's class is an exception class: its parent chain (vmtParent at VMT - 36, one more indirection)
    reaches the native SysUtils.Exception VMT 0x0040AF60 within 32 steps;
  * a cell already bound elsewhere must agree (bindings.setdefault).
Nothing else is admitted: the strict proof (prove/replay of the exception profile) still compares every byte and
every other operand.  The binding only names which native address the compiled cell stands for.
"""
from struct import unpack_from

from address_link import image_bytes

PROFILE = 'd7-catch-class-v1'
NATIVE_EXCEPTION_VMT = 0x0040AF60  # SysUtils.Exception (decomp/reference/delphi_metadata.json)


class CatchClassRefusal(Exception):
    pass


def _dword(pe, address):
    return unpack_from('<I', image_bytes(pe, address, 4))[0]


def _executable(pe, address):
    section = pe.get_section_by_rva(address - pe.OPTIONAL_HEADER.ImageBase)
    return section is not None and bool(section.Characteristics & 0x20000000)


def _self_pointer_cell(pe, cell):
    return _executable(pe, cell) and _dword(pe, cell) == cell + 76


def class_name(pe, cell):
    vmt = _dword(pe, cell)
    name = _dword(pe, vmt - 44)
    return image_bytes(pe, name + 1, image_bytes(pe, name, 1)[0]).decode('latin-1')


def is_exception_class(pe, cell, root=NATIVE_EXCEPTION_VMT, depth=32):
    vmt = _dword(pe, cell)
    for _ in range(depth):
        if vmt == root:
            return True
        parent = _dword(pe, vmt - 36)  # vmtParent: pointer to the parent's self-pointer cell (0 for TObject)
        if parent == 0:
            return False
        vmt = _dword(pe, parent)
    return False


def catch_fields(fields):
    return [(f.offset, f.target) for f in fields if f.kind == 'd7_catch_class']


def pair(compiled, compiled_va, compiled_fields, native, native_va, native_fields):
    """The (compiled cell, native cell) pairs the rule admits; raises CatchClassRefusal otherwise.  A catch entry whose
    compiled class is not named TC<8 hex digits> (a stock class such as SysUtils.Exception, bound by the stock
    identity binders) is not this rule's and is skipped."""
    cf, nf = catch_fields(compiled_fields), catch_fields(native_fields)
    if [o for o, _ in cf] != [o for o, _ in nf]:
        raise CatchClassRefusal('catch_field_offsets_differ')
    pairs = []
    for (_, ct), (_, nt) in zip(cf, nf):
        if not _self_pointer_cell(compiled, ct):
            raise CatchClassRefusal('catch_cell_not_vmt_self_pointer')
        name = class_name(compiled, ct)
        if not (len(name) == 10 and name.startswith('TC') and all(ch in '0123456789ABCDEF' for ch in name[2:])):
            continue
        if not _self_pointer_cell(native, nt):
            raise CatchClassRefusal('catch_cell_not_vmt_self_pointer')
        if name != 'TC%08X' % nt:
            raise CatchClassRefusal('catch_class_name')
        if not is_exception_class(native, nt):
            raise CatchClassRefusal('catch_class_not_exception')
        pairs.append((ct, nt))
    return pairs


def bindings(compiled, compiled_va, compiled_size, native, native_va, native_size, bindings, walkers, runtimes):
    """Bind the catch-class cells of one paired extent.  `walkers` are exception CFG modules (bounded(pe, start,
    upper, runtimes) -> code, shape, instructions, fields), tried in order; the first that walks both sides over the
    given extents decides the fields.  `runtimes` = (compiled runtimes, native runtimes).  Returns {compiled cell:
    native cell} (empty when no walker applies or the bodies have no typed handler)."""
    if compiled_size != native_size:
        return {}
    for walker in walkers:
        try:
            ccode, _, _, cfields = walker.bounded(compiled, compiled_va, compiled_va + compiled_size, runtimes[0])
            ncode, _, _, nfields = walker.bounded(native, native_va, native_va + native_size, runtimes[1])
        except Exception:
            continue
        if len(ccode) != compiled_size or len(ncode) != native_size:
            continue
        try:
            pairs = pair(compiled, compiled_va, cfields, native, native_va, nfields)
        except CatchClassRefusal:
            return {}
        bound = {}
        for ct, nt in pairs:
            if bindings.setdefault(ct, nt) != nt:
                return {}
            bound[ct] = nt
        return bound
    return {}
