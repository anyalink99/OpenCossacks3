"""Placement rule v1: VMT sub-tables placed by the native header pointer, content from the fresh compile.

The accepted compiled-typeinfo-tails-20261130 models a field of a class only when it lies at the same distance from
the VMT in the native and in the compiled image (describe.model). A Delphi 7 compile of the same declaration may lay
out the class data blocks in another order or with another method table length, so some sub-tables sit at another
distance from the VMT although their content is the same. This rule places three position-independent sub-tables by
the VMT header pointer that names them:

  sub-table      header slot        roles
  ClassName      vmtClassName -44   class_name (ShortString)
  InitTable      vmtInitTable -64   init_kind, init_name, init_size, init_count, init_N_type, init_N_offset
  DynamicTable   vmtDynamicTable -48 dynamic_count, dynamic_N_index

model() returns only the rows that describe.model refuses for layout and that this rule places:
  * the record is paired exactly as in compiled-typeinfo-tails (plan.derive: same name, patch or name placement);
  * both images have the header pointer (non-nil) and the sub-table holds the same roles with the same widths at the
    same offsets from the sub-table start (compiled: compiled header pointer; native: native header pointer);
  * the field value is the compiled value (u1/u2/i2/u4/ShortString), or for init_N_type a TypeInfo reference resolved
    by the same placement keys as the accepted family (never a native value).
Fields at the same distance stay with compiled-typeinfo-tails; FieldTable, IntfTable, IMT and thunks hold
VMT-relative pointers and are out of scope of v1.

Soundness. The only native fact used for placement is the header pointer cell (VMT-44/-64/-48), whose bytes are
already source-owned (discover.py requires the cell to be owned in the inventory: source-vmt-header-fields and
successors describe it as the address of that sub-table). Given that address, the content is fixed by the compiled
declaration: none of the three sub-tables contains a pointer relative to the VMT or to code, so its bytes do not
depend on where it lies. The verifier recompiles every layer, re-derives every row with this rule, and replays every
chunk byte-exactly.
"""
import describe as dsc

SLOTS = (('class_name', -44), ('init_', -64), ('dynamic_', -48))
VALUE = {'u1', 'u2', 'i2', 'u4', 'ss', 'ref'}


def slot(role):
    for prefix, header in SLOTS:
        if role == prefix or (prefix.endswith('_') and role.startswith(prefix)):
            return header
    return None


def subtable_shape(img, vmt, rows, header):
    """{role: (offset from the sub-table start, width, encoding)} of one sub-table, or None without a header."""
    base = img.u(vmt + header)
    if not base:
        return None
    return {role: (vmt + rel - base, width, enc) for role, rel, enc, _, width in rows if slot(role) == header}


def model(compiled, ccell, native, ncell, resolve, self_key, resolve_address=lambda value: None):
    """Rows of the moved sub-tables of the paired VMT (role, native va, width, model) and the refused roles."""
    if not self_key.startswith('VMT:'):
        return 'none', '', [], []
    kind, name, left = dsc.vmt_layout(compiled, ccell)
    nkind, nname, right = dsc.vmt_layout(native, ncell)
    dsc.require(kind == nkind, 'Different kind')
    same = {role: (rel, width) for role, rel, _, _, width in right}
    rows, refused = [], []
    for _, header in SLOTS:
        cshape = subtable_shape(compiled, ccell, left, header)
        nshape = subtable_shape(native, ncell, right, header)
        if not cshape or not nshape:
            continue
        moved = [r for r in left if slot(r[0]) == header and same.get(r[0]) != (r[1], r[4])]
        if not moved:
            continue  # placed by compiled-typeinfo-tails (same distance)
        if {k: v[:2] for k, v in cshape.items()} != {k: v[:2] for k, v in nshape.items()}:
            refused += [(r[0], 'sub-table shape') for r in moved]
            continue
        nbase = native.u(ncell + header)
        for role, rel, encoding, value, width in moved:
            if encoding not in VALUE:
                refused.append((role, 'encoding'))
                continue
            if encoding == 'ref':
                if value == 0:
                    m = ['nil']
                else:
                    key = resolve(value)
                    if key is None:
                        refused.append((role, 'unresolved reference'))
                        continue
                    m = ['ref', key]
            else:
                m = [encoding, value]
            rows.append((role, nbase + cshape[role][0], width, m))
    return kind, name, rows, refused
