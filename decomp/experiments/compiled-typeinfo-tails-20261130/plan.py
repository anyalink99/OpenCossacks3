"""Pair native TypeInfo records with a fresh compile of an installed Pascal layer and derive their field models.

Layers are the installed manifest layers (settings without functions/module/claim/skipped), compiled by the
accepted carrier compiler of tools/recovery_carriers.py (profile absent or d7-save-closure-no-carrier-assert-literals-v1).
Placements:
  patch  a pinned link_proof patch of an installed function in that layer binds the compiled and native self cells;
  name   a named type (not '.NN') that is the only TypeInfo of its kind and name in the native CODE section and in
         the compiled image, and whose name is declared (`Name =`) in a Pascal source of the layer (pairing only).
"""
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

import describe as dsc

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
EXCLUDED = ('functions', 'module', 'claim', 'skipped')
PROFILES = (None, 'd7-save-closure-no-carrier-assert-literals-v1')
DECL = re.compile(rb'(?im)^\s*([A-Za-z_]\w*)\s*=\s*[^=]')


def layer_key(settings):
    return settings['source_directory'] + '#' + sha256(json.dumps(settings, sort_keys=True).encode()).hexdigest()[:12]


def layers(manifest):
    """{key: (settings, [installed functions])} for every compilable recovered layer."""
    out = {}
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal' or layer.get('compiler_profile') not in PROFILES:
            continue
        settings = {k: v for k, v in layer.items() if k not in EXCLUDED}
        key = layer_key(settings)
        out.setdefault(key, (settings, []))[1].extend(layer['functions'])
    return out


def patches(functions):
    """[(compiled target, native target, function name)] of the pinned link_proof patches."""
    out = []
    for f in functions:
        for p in (f.get('link_proof') or {}).get('patches', ()):
            if p.get('compiled_target') is not None and p.get('native_target') is not None:
                out.append((p['compiled_target'], p['native_target'], f['name']))
    return out


def entries(functions):
    """[(compiled entry, native entry, function name)] of the installed bodies (their link_proof compiled_va)."""
    out = []
    for f in functions:
        lp = f.get('link_proof') or {}
        if lp.get('compiled_va') is not None and f.get('va') is not None:
            out.append((lp['compiled_va'], f['va'], f['name']))
    return out


_decl = {}


_layer_decl = {}


def declared(settings):
    key = tuple(item['path'] for item in settings['sources'])
    if key not in _layer_decl:
        _layer_decl[key] = _declared(settings)
    return _layer_decl[key]


def _declared(settings):
    names = set()
    for item in settings['sources']:
        path = item['path']
        if not path.lower().endswith('.pas'):
            continue
        if path not in _decl:
            text = re.sub(rb"(?s)'(?:[^']|'')*'|\(\*.*?\*\)|\{.*?\}|//[^\r\n]*", b' ', (REC / path).read_bytes())
            _decl[path] = {m.decode('ascii').casefold() for m in DECL.findall(text)}
        names |= _decl[path]
    return names


def carriers():
    sys.path.insert(0, str(ROOT / 'tools'))
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    spec = importlib.util.spec_from_file_location('_data6_carriers', ROOT / 'tools/recovery_carriers.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def compile_layer(settings, scratch):
    """Fresh compile of one layer in a new short workspace; returns the image bytes (workspace removed)."""
    rc = carriers()
    home = Path(tempfile.mkdtemp(prefix='t', dir=scratch))
    try:
        work = home / 'w'
        compiled, _ = rc.compile_workspace(work, settings)
        image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
    finally:
        shutil.rmtree(home, ignore_errors=True)
    return image


def address_map(functions):
    """{compiled address: (native address, function name, 'patch'|'entry')} from the pinned patches and the
    installed body entries of one layer; an address bound to two native addresses is dropped."""
    addresses, conflicts = {}, set()
    for how, rows in (('patch', patches(functions)), ('entry', entries(functions))):
        for ct, nt, fname in rows:
            if addresses.get(ct, (nt,))[0] != nt:
                conflicts.add(ct)
            addresses.setdefault(ct, (nt, fname, how))
    for ct in conflicts:
        addresses.pop(ct)
    return addresses, conflicts


class Placements:
    """Native self cells of placement keys, with their provenance."""

    def __init__(self, native, nnamed):
        self.native, self.nnamed = native, nnamed
        self.cells, self.via = {}, {}

    def add(self, key, cell, via):
        dsc.require(self.cells.get(key, cell) == cell, 'Placement conflict ' + key)
        self.cells[key] = cell
        self.via.setdefault(key, via)
        return key


def resolver(place, native, nnamed, compiled, cnamed, binds):
    """Map a compiled reference (self cell) to a placement key, or None."""
    def resolve(ref):
        h = compiled.head(ref)
        if h is None:
            return None
        kind, name = h
        if ref in binds:
            ncell, fname, lkey = binds[ref]
            if native.head(ncell) is None or native.head(ncell)[0] != kind:
                return None
            if not name.startswith('.') and nnamed.get((kind, name.casefold())) == {ncell}:
                return place.add('%s:%s' % (kind, name), ncell, ['name'])
            return place.add('%s:%s@%08x' % (kind, name, ncell), ncell, ['patch', lkey, fname, ref])
        if name.startswith('.'):
            return None
        n = nnamed.get((kind, name.casefold()), set())
        c = cnamed.get((kind, name.casefold()), set())
        if len(n) == 1 and c == {ref}:
            return place.add('%s:%s' % (kind, name), next(iter(n)), ['name'])
        return None
    return resolve


def derive(native, nnamed, place, lkey, settings, functions, image, targets):
    """Models of the target native records paired in this compiled layer.

    targets: {native cell: (kind, name)}; returns {native cell: (kind, name, rows, refused, pairing)}.
    """
    compiled = dsc.Image(image)
    lo, hi = dsc.code_range(compiled)
    cnamed = dsc.named_cells(compiled, lo, hi)
    binds = {}
    bad = set()
    for ct, nt, fname in patches(functions):
        if compiled.head(ct) is None or native.head(nt) is None:
            continue
        if binds.get(ct, (nt,))[0] != nt:
            bad.add(ct)
        binds.setdefault(ct, (nt, fname, lkey))
    for ct in bad:
        binds.pop(ct)
    vbinds, bad = {}, set()
    for ct, nt, fname in patches(functions):
        if dsc.vmt_head(compiled, ct) is None or dsc.vmt_head(native, nt) is None:
            # code reads a class through its vmtSelfPtr cell (VMT - 76)
            if dsc.vmt_head(compiled, ct + 76) is None or dsc.vmt_head(native, nt + 76) is None:
                continue
            ct, nt = ct + 76, nt + 76
        if vbinds.get(ct, (nt,))[0] != nt:
            bad.add(ct)
        vbinds.setdefault(ct, (nt, fname, lkey))
    for ct in bad:
        vbinds.pop(ct)
    addresses, conflicts = address_map(functions)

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
    names = None
    resolve = resolver(place, native, nnamed, compiled, cnamed, binds)
    out = {}
    for ncell, (kind, name) in targets.items():
        pairs = (vreverse if kind == 'VMT' else reverse).get(ncell, [])
        if len(pairs) == 1:
            ccell = pairs[0][0]
        elif not pairs and not name.startswith('.'):
            if names is None:
                names = declared(settings)
            c = cnamed.get((kind, name.casefold()), set())
            if name.casefold() not in names or len(c) != 1 or nnamed.get((kind, name.casefold())) != {ncell}:
                continue
            ccell = next(iter(c))
        else:
            continue
        head = dsc.target_head(compiled, ccell, kind)
        if head is None or head[0] != kind or head[1].casefold() != name.casefold():
            # the compiled declaration must be the type itself, not a view under another name (TC<VA> stubs)
            continue
        self_key = vmt_key(ccell) if kind == 'VMT' else resolve(ccell)
        if self_key is None or place.cells[self_key] != ncell:
            continue
        try:
            got = dsc.model(compiled, ccell, native, ncell, resolve, self_key, resolve_address)
        except (ValueError, IndexError):
            continue
        out[ncell] = got + (dict(layer=lkey, kind=kind, compiled=ccell, via=place.via[self_key]),)
    return out


def replay(native, nnamed, installed, pairings, images):
    """Derive the paired records again, layer by layer in sorted key order (the order verify.py uses).

    pairings: {native cell hex: {'layer': key, ...}}; images: {key: compiled image bytes}.
    Returns (records, placements) with records as in derive.
    """
    place = Placements(native, nnamed)
    records = {}
    for key in sorted({q['layer'] for q in pairings.values()}):
        settings, functions = installed[key]
        targets = {int(c, 16): dsc.target_head(native, int(c, 16), q['kind']) for c, q in pairings.items() if q['layer'] == key}
        records.update(derive(native, nnamed, place, key, settings, functions, images[key], targets))
    return records, place
