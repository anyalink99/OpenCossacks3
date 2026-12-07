"""Library-DCU name+unit pairing, version 2 of the library-DCU module (wave 14 THUNK14; coordinator decision
Q-THUNK14-1 option B, extension of owner decision B4 "anonymous records from stock DCUs").

Version 1 (compiled-typeinfo-library-elements-20261201) pairs an anonymous `.NN` record by a pinned link_proof patch
or through an element witness. When an installed layer redeclares a stock library unit under another name (for example
pascal-fast-script-98af: the stock Variants.pas with the unit renamed VariantView98af), the patch of its body names the
layer's own copy of the record, whose unit-name field differs from the native one, so the whole-record rule refuses
it, although the layer's image also links the stock DCU and holds the native record exactly.

Rule (rebind): for a pinned patch (compiled cell C, native cell N) of a layer, where
  * C and N are anonymous records of the same kind (tkDynArray or tkEnumeration: kinds with a unit-name field) and the
    same name `.NN`;
  * C's unit is a unit compiled from a Pascal source of the layer, N's unit U is not, and U is a pinned library DCU
    of the layer (`library_directory`);
  * the compiled image holds exactly one record L of that kind and name whose unit field is U;
the patch is read as (L, N). Each type-reference field of L whose target T is a named record that the compiled image
holds more than once (the stock copy and the layer's redeclared copy) is bound to the native record of the same role
when both have the same kind, name and unit field and that (kind, name, unit) is unique in both images; this binding
is added as a patch of the same function (`<name>#unit`). Nothing else changes: elements.derive, the whole-record rule
(elements.unfaithful) and the native comparison of version 2 apply unchanged, so L must reproduce N in every field.
"""
import copy
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.append(str(HERE.parent / 'compiled-typeinfo-tails-2-20261201'))  # after this directory: elements.py only
import elements  # noqa: E402

dsc, plan = elements.dsc, elements.plan
KINDS = ('tkDynArray', 'tkEnumeration')


def unit_field(img, cell):
    try:
        for role, rel, enc, value, width in dsc.layout(img, cell)[2]:
            if role == 'unit':
                return value
    except (ValueError, IndexError):
        return None
    return None


def library_units(settings):
    lib = ROOT / 'decomp/recovered' / settings['library_directory']
    return {p.stem.casefold() for p in lib.iterdir() if p.suffix.lower() == '.dcu'} if lib.is_dir() else set()


def candidate(native, settings, functions):
    """True when some pinned patch names a native anonymous record whose unit is a library DCU, not a layer source
    (decided without compiling the layer)."""
    units, lib = elements.source_units(settings), None
    for ct, nt, fname in plan.patches(functions):
        h = native.head(nt)
        if h is None or h[0] not in KINDS or not h[1].startswith('.'):
            continue
        u = unit_field(native, nt)
        if u is None or u.casefold() in units:
            continue
        lib = library_units(settings) if lib is None else lib
        if u.casefold() in lib:
            return True
    return False


def rebind(native, nnamed, settings, functions, image):
    """(functions with rebound patches, [(function, compiled C, library L, native N)])."""
    compiled = dsc.Image(image)
    lo, hi = dsc.code_range(compiled)
    cnamed = dsc.named_cells(compiled, lo, hi)
    units, lib = elements.source_units(settings), library_units(settings)
    out = copy.deepcopy(functions)
    done = []
    for f in out:
        lp = f.get('link_proof') or {}
        extra = []
        for p in lp.get('patches', ()):
            ct, nt = p.get('compiled_target'), p.get('native_target')
            if ct is None or nt is None:
                continue
            ch, nh = compiled.head(ct), native.head(nt)
            if ch is None or ch != nh or ch[0] not in KINDS or not ch[1].startswith('.'):
                continue
            cu, nu = unit_field(compiled, ct), unit_field(native, nt)
            if cu is None or nu is None or cu.casefold() not in units or nu.casefold() in units or nu.casefold() not in lib:
                continue
            same = [c for c in cnamed.get((ch[0], ch[1].casefold()), ()) if unit_field(compiled, c) == nu]
            if len(same) != 1:
                continue
            lc = same[0]
            nrefs = {role: value for role, rel, enc, value, width in dsc.layout(native, nt)[2] if enc == 'ref'}
            for role, rel, enc, value, width in dsc.layout(compiled, lc)[2]:
                if enc != 'ref' or not value or role not in nrefs or not nrefs[role]:
                    continue
                th, tn = compiled.head(value), native.head(nrefs[role])
                if th is None or th != tn or th[1].startswith('.'):
                    continue
                if len(cnamed.get((th[0], th[1].casefold()), ())) < 2:
                    continue   # unique in the compile: version 1's name rule places it
                tu = unit_field(compiled, value)
                if tu is None or tu != unit_field(native, nrefs[role]):
                    continue
                if [c for c in cnamed[(th[0], th[1].casefold())] if unit_field(compiled, c) == tu] != [value]:
                    continue
                if [c for c in nnamed.get((th[0], th[1].casefold()), ()) if unit_field(native, c) == tu] != [nrefs[role]]:
                    continue
                extra.append(dict(compiled_target=value, native_target=nrefs[role], rule='library-unit-reference'))
            p['compiled_target'] = lc
            p['rule'] = 'library-unit'
            done.append((f['name'], ct, lc, nt))
        if extra:
            out.append(dict(name=f['name'] + '#unit', link_proof=dict(patches=extra)))
    return out, done


def derive(native, nnamed, place, lkey, settings, functions, image, targets, witnesses=()):
    functions, _ = rebind(native, nnamed, settings, functions, image)
    return elements.derive(native, nnamed, place, lkey, settings, functions, image, targets, witnesses, library=True)


def replay(native, nnamed, installed, pairings, images):
    """elements.replay with rebound patches (layer by layer in sorted key order, verify.py's order)."""
    place = plan.Placements(native, nnamed)
    records = {}
    for key in sorted({q['layer'] for q in pairings.values()}):
        settings, functions = installed[key]
        targets = {int(c, 16): dsc.target_head(native, int(c, 16), q['kind']) for c, q in pairings.items()
                   if q['layer'] == key and q['via'][0] != 'element'}
        records.update(derive(native, nnamed, place, key, settings, functions, images[key], targets))
    return records, place
