"""Pairing of compiled TypeInfo records with the native image, version 2: anonymous element records.

Builds on the pinned plan.py and describe.py of compiled-typeinfo-tails-20261130 (imported from that directory,
unchanged). Version 1 pairs a native record with the compiled record of an installed layer by a pinned link_proof
patch or by a unique declared name, and leaves local anonymous `.NN` records alone. This version adds one
placement, the element witness of the approved v2 rule (anonymous-dynarray-typeinfo-2, owner decision 2026-12-01):

  element  a record paired in the same layer (by patch, name or element) has a type-reference field (set element
           type, record field type, array or dynamic-array element type) whose compiled value is the self cell
           of an anonymous `.NN` record. The native field of the same role, at the same distance and width, names
           the native record. Both records must have the same kind and name (`.NN` is the unit's running
           anonymous ordinal, so equal names mean that the layer's unit numbers its anonymous types as the native
           unit does). The anonymous record is then modelled from the compiled one like any other record.
           The anonymous record must be the layer's own compile of its unit, not a library DCU's: when its kind
           carries a unit name (enumeration, dynamic array), that unit is compiled from a Pascal source of the
           layer; otherwise (static array, record) the outer record is a named type declared in a Pascal source
           of the layer, or an anonymous record that passed this rule.

discover.py and verify.py add the whole-record rule of the anonymous families: an anonymous record counts only
when every one of its fields is modelled and encodes to the native bytes (name, unit, sizes, element types), and a
reference placed through an element counts only when the anonymous record it names does.

The same element witness places a named record whose name is not unique in the native image (two units declare
it, for example Controls.TCanResizeEvent and ExtCtrls.TCanResizeEvent), which version 1's name rule cannot place;
such a record is held to the whole-record rule too.

A compiled anonymous record bound to two native records, or a native one bound to two compiled ones, is dropped.
Everything else (layouts, models, encoding, address placements) is version 1's code.
"""
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V1 = HERE.parent / 'compiled-typeinfo-tails-20261130'


def _load(name):
    if name in sys.modules:
        return sys.modules[name]
    # registered under its own name, so plan.py's `import describe` finds it; V1 is not put on sys.path, so this
    # directory's physical.py stays the one that `import physical` loads
    spec = spec_from_file_location(name, V1 / (name + '.py'))
    module = module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


dsc = _load('describe')
plan = _load('plan')


def source_units(settings):
    """Casefolded names of the units compiled from a Pascal source of the layer."""
    return {Path(item['path']).stem.casefold() for item in settings['sources'] if item['path'].lower().endswith('.pas')}


def unit_of(img, cell):
    """Unit name field of an enumeration or dynamic-array record, or None."""
    for role, rel, enc, value, width in dsc.layout(img, cell)[2]:
        if role == 'unit':
            return value
    return None


def derive(native, nnamed, place, lkey, settings, functions, image, targets, witnesses=(), library=False):
    """plan.derive plus element placements.

    targets: {native cell: (kind, name)} to model. witnesses: native cells of records paired only so that their
    reference fields can witness anonymous records (modelled too; the caller keeps what it needs).
    Returns {native cell: (kind, name, rows, refused, pairing)}; anonymous records reached through an element
    are added under their native cell.
    library: the optional library-DCU module (compiled-typeinfo-library-elements-20261201): the unit of an
    anonymous record may also be a pinned library DCU of the layer, and a static array or record may also be
    reached from an outer record paired by a patch.
    """
    compiled = dsc.Image(image)
    lo, hi = dsc.code_range(compiled)
    cnamed = dsc.named_cells(compiled, lo, hi)
    binds, bad = {}, set()
    for ct, nt, fname in plan.patches(functions):
        if compiled.head(ct) is None or native.head(nt) is None:
            continue
        if binds.get(ct, (nt,))[0] != nt:
            bad.add(ct)
        binds.setdefault(ct, (nt, fname, lkey))
    for ct in bad:
        binds.pop(ct)
    vbinds, bad = {}, set()
    for ct, nt, fname in plan.patches(functions):
        if dsc.vmt_head(compiled, ct) is None or dsc.vmt_head(native, nt) is None:
            if dsc.vmt_head(compiled, ct + 76) is None or dsc.vmt_head(native, nt + 76) is None:
                continue
            ct, nt = ct + 76, nt + 76
        if vbinds.get(ct, (nt,))[0] != nt:
            bad.add(ct)
        vbinds.setdefault(ct, (nt, fname, lkey))
    for ct in bad:
        vbinds.pop(ct)
    addresses, conflicts = plan.address_map(functions)

    def resolve_address(value):
        if value not in addresses:
            return None
        nt, fname, how = addresses[value]
        return place.add('addr@%08x' % nt, nt, [how, lkey, fname, value])
    reverse = {}
    for ct, (nt, fname, _) in binds.items():
        reverse.setdefault(nt, []).append((ct, fname))
    vreverse = {}
    for ct, (nt, fname, _) in vbinds.items():
        vreverse.setdefault(nt, []).append((ct, fname))

    def vmt_key(cv):
        name = dsc.vmt_head(compiled, cv)
        if cv in vbinds:
            nv, fname, _ = vbinds[cv]
            if nnamed.get(('VMT', name.casefold())) == {nv}:
                return place.add('VMT:' + name, nv, ['name'])
            return place.add('VMT:%s@%08x' % (name, nv), nv, ['patch', lkey, fname, cv])
        n = nnamed.get(('VMT', name.casefold()), set())
        if len(n) == 1 and cnamed.get(('VMT', name.casefold())) == {cv}:
            return place.add('VMT:' + name, next(iter(n)), ['name'])
        return None
    base = plan.resolver(place, native, nnamed, compiled, cnamed, binds)
    elements = {}      # compiled anonymous cell -> (native cell, outer key, role)
    taken = {}         # native anonymous cell -> compiled cell
    dropped = set()
    units = source_units(settings)
    if library:
        lib = ROOT / 'decomp/recovered' / settings['library_directory']
        units |= {p.stem.casefold() for p in lib.iterdir() if p.suffix.lower() == '.dcu'} if lib.is_dir() else set()

    def resolve(ref):
        key = base(ref)
        if key is not None or ref not in elements or ref in dropped:
            return key
        ncell, outer, role = elements[ref]
        kind, name = compiled.head(ref)
        return place.add('%s:%s@%08x' % (kind, name, ncell), ncell, ['element', outer, role])
    names = None
    want = dict(targets)
    for cell in witnesses:
        if cell not in want:
            want[cell] = dsc.target_head(native, cell, 'VMT') or native.head(cell)
    pending = {}
    for ncell, head in want.items():
        if head is None:
            continue
        kind, name = head
        pairs = (vreverse if kind == 'VMT' else reverse).get(ncell, [])
        if len(pairs) == 1:
            pending[ncell] = pairs[0][0]
        elif not pairs and not name.startswith('.'):
            if names is None:
                names = plan.declared(settings)
            c = cnamed.get((kind, name.casefold()), set())
            if name.casefold() not in names or len(c) != 1 or nnamed.get((kind, name.casefold())) != {ncell}:
                continue
            pending[ncell] = next(iter(c))
    out, seen = {}, set()
    while pending:
        ncell = min(pending)
        ccell = pending.pop(ncell)
        seen.add(ncell)
        kind, name = want[ncell]
        head = dsc.target_head(compiled, ccell, kind)
        if head is None or head[0] != kind or head[1].casefold() != name.casefold():
            continue
        self_key = vmt_key(ccell) if kind == 'VMT' else resolve(ccell)
        if self_key is None or place.cells[self_key] != ncell:
            continue
        try:
            shape = dsc.vmt_layout if kind == 'VMT' else dsc.layout
            cl = shape(compiled, ccell)[2]
            nl = shape(native, ncell)[2]
        except (ValueError, IndexError):
            continue
        nrole = {role: (rel, value, width) for role, rel, enc, value, width in nl if enc == 'ref'}
        for role, rel, enc, value, width in cl:
            if enc != 'ref' or not value or value in binds or value in dropped:
                continue
            ch = compiled.head(value)
            if ch is None or nrole.get(role, (None,))[0] != rel:
                continue
            if not ch[1].startswith('.') and len(nnamed.get((ch[0], ch[1].casefold()), ())) < 2:
                continue    # a unique name is placed by version 1's name rule

            target = nrole[role][1]
            if native.head(target) != ch:
                continue
            if ch[0] in ('tkEnumeration', 'tkDynArray'):
                try:
                    unit = unit_of(compiled, value)
                except (ValueError, IndexError):
                    continue
                if unit is None or unit.casefold() not in units:
                    continue
            elif not (name.startswith('.') or name.casefold() in (names if names is not None else plan.declared(settings))
                      or library and place.via[self_key][0] in ('patch', 'name')):
                # no unit field (tkArray, tkRecord): the outer record must be declared in a source of the layer
                continue
            if elements.get(value, (target,))[0] != target or taken.get(target, value) != value:
                dropped.add(value)
                dropped.add(taken.get(target, value))
                continue
            elements.setdefault(value, (target, self_key, role))
            taken[target] = value
            if target not in want:
                want[target] = ch
            if target not in seen and target not in pending:
                pending[target] = value
        try:
            got = dsc.model(compiled, ccell, native, ncell, resolve, self_key, resolve_address)
        except (ValueError, IndexError):
            continue
        out[ncell] = got + (dict(layer=lkey, kind=kind, compiled=ccell, via=place.via[self_key]),)
    for value in dropped:
        n = elements.get(value)
        if n:
            out.pop(n[0], None)
    return out


def unfaithful(native, records, place):
    """Native cells of anonymous (or element-placed) records that do not reproduce the native record whole.

    Such a record counts only when every field of its native layout is modelled (nothing refused, same layout)
    and encodes to the native bytes; a record reached through an element of such a failed record fails too. The
    native bytes are only compared, as in discover.py and verify.py.
    """
    bad = set()
    for cell, (kind, name, rows, why, pairing) in records.items():
        if not name.startswith('.') and pairing['via'][0] != 'element':
            continue
        try:
            whole = len(dsc.layout(native, cell)[2])
        except (ValueError, IndexError):
            bad.add(cell)
            continue
        if why or len(rows) != whole:
            bad.add(cell)
            continue
        for role, va, width, m in rows:
            try:
                data = dsc.encode(m, place.cells, width)[0]
            except KeyError:
                data = None
            if data != native.bytes(va, width):
                bad.add(cell)
                break
    changed = True
    while changed:
        changed = False
        for cell, rec in records.items():
            via = rec[4]['via']
            if cell not in bad and via[0] == 'element' and place.cells.get(via[1]) in bad:
                bad.add(cell)
                changed = True
    return bad


def replay(native, nnamed, installed, pairings, images, library=False):
    """Derive the paired records again, layer by layer in sorted key order (verify.py's order).

    pairings: {native cell hex: {'layer', 'kind', 'compiled', 'via'}}; records whose via is ['element', ...] are
    reached through their outer record, which pairings.json lists too (as a witness when none of its own fields
    is selected).
    """
    place = plan.Placements(native, nnamed)
    records = {}
    for key in sorted({q['layer'] for q in pairings.values()}):
        settings, functions = installed[key]
        targets = {int(c, 16): dsc.target_head(native, int(c, 16), q['kind']) for c, q in pairings.items()
                   if q['layer'] == key and q['via'][0] != 'element'}
        records.update(derive(native, nnamed, place, key, settings, functions, images[key], targets, library=library))
    return records, place
