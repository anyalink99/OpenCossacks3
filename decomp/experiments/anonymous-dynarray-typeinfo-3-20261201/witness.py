"""Compiler witness for local anonymous dynamic-array TypeInfo records whose reader row was kept by a source revision
(third version, keep-one rule, owner decision 2026-12-01).

A source revision must keep at least one row of each layer it revises (tools/recovery_source_revision.py). The
XDScriptSteamAPP revision (game-template-bodies-SteamAPP-20261130) compiles all 145 callback adapters in their
real unit, but two of them stay accepted rows of their old layers (OnCallback143 in SteamEventRecords,
OnCallback144 in SteamEvents). Their records (`.146`, `.147`) are read only by those kept rows, whose layers name
other units, so the first version cannot witness them. This version pairs the kept row with the revision compile:

* the kept row's own layer is compiled freshly (accepted carrier compile) and must be its round's compile
  (compiled_sha256 at compiled_va);
* the revision layer is compiled freshly and must be its round's compile (every row's compiled_sha256);
* the routine of the kept row's MAP symbol in the revision compile (detailed MAP, unique symbol) has the kept
  row's compiled bytes, every link-proof patch masked (relocated operands); the record the kept row reads
  (link-proof patch on the native self cell) is read at the same patch offsets in the revision routine;
* that compiled record must equal the native record exactly as in the first version (name `.NN`, elSize,
  varType, DynUnitName, element types nil or bound by unique name, the code fill to the reader, and the head fill
  after the preceding revision row).
Nothing is taken from the native image except for the comparison.

First version notes:
A local `array of T` makes Delphi 7 emit a TypeInfo record in front of the routine that declares it:

    PPTypeInfo self cell | kind 17 | name `.NN` | elSize | elType | varType | elType2 | DynUnitName

The name is the unit's running anonymous-type ordinal, so it is only reproducible from a source that declares
the unit's types in the original order. This witness compiles an accepted layer freshly with the accepted
carrier compile (save-replay-38/carrier_compile.py, the layer's own pinned compiler, libraries and flags) and
proves that it is the round's compile: every reader row's compiled body hashes to its link proof's
compiled_sha256 at its compiled_va. The reader's link-proof patch that reads the native record's self cell
gives the compiled record. The compiled record must equal the native record byte for byte, except the
self cell, which in each image holds its own record address. elType and elType2 must be nil in both images.
When the reader follows the record, the code fill between them must also be identical, and so must the fill
between the preceding row of the layer and the record. Nothing is taken from the native image except for the comparison.
"""
import copy, hashlib, importlib.util, json, shutil, struct, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
D = ROOT / 'decomp'
CARRIER = 'decomp/experiments/save-replay-38/carrier_compile.py'


def require(test, message):
    if not test:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def carrier():
    if str(D / 'toolchain/c3') not in sys.path:
        sys.path.insert(0, str(D / 'toolchain/c3'))  # fixed_image, as the round builders load it
    spec = importlib.util.spec_from_file_location('_anon_dynarray_carrier', ROOT / CARRIER)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class Image:
    """Bytes of a PE image by VA (file-backed sections only)."""
    def __init__(self, data):
        import pefile
        self.pe = pefile.PE(data=data, fast_load=True)
        self.data = data
        self.base = self.pe.OPTIONAL_HEADER.ImageBase

    def offset(self, va):
        try:
            return self.pe.get_offset_from_rva(va - self.base)
        except Exception:
            raise ValueError('address outside the image: %#x' % va)

    def read(self, va, size):
        k = self.offset(va)
        out = self.data[k:k + size]
        require(len(out) == size, 'read past the image')
        return out


def parse(img, cell):
    """The tkDynArray record at its self cell; returns (fields, size)."""
    self_ptr, kind, n = struct.unpack('<IBB', img.read(cell, 6))
    require(self_ptr == cell + 4 and kind == 17 and 1 < n < 8, 'not a dynamic-array TypeInfo record at %#x' % cell)
    name = img.read(cell + 6, n).decode('ascii')
    require(name[0] == '.' and name[1:].isdigit(), 'not an anonymous record name at %#x' % cell)
    p = cell + 6 + n
    elsize, eltype, vartype, eltype2, u = struct.unpack('<IIiIB', img.read(p, 17))
    unit = img.read(p + 17, u).decode('ascii')
    return dict(name=name, elsize=elsize, eltype=eltype, vartype=vartype, eltype2=eltype2, unit=unit), 23 + n + u


def typeinfo_at(img, cell):
    """(kind, name) of the TypeInfo record whose self cell is `cell`."""
    value, kind, n = struct.unpack('<IBB', img.read(cell, 6))
    require(value == cell + 4 and 0 < n < 64, 'not a TypeInfo self cell: %#x' % cell)
    name = img.read(cell + 6, n).decode('ascii')
    require(name.replace('_', 'a').isalnum(), 'not a named TypeInfo record: %#x' % cell)
    return kind, name


def bind_typeinfo(c, native, ccell):
    """An element TypeInfo pointer (PPTypeInfo) of the compiled record -> the native self cell of the same named
    TypeInfo record: the compiled cell must hold a named record, and the native image must hold exactly one
    record with that kind and name behind a self cell. Returns (native cell, 'kind:name') or (0, None)."""
    if ccell == 0:
        return 0, None
    kind, name = typeinfo_at(c, ccell)
    raw = bytes([kind, len(name)]) + name.encode('ascii')
    found, k = [], native.data.find(raw)
    while k >= 0:
        try:
            va = native.base + native.pe.get_rva_from_offset(k) - 4
            if struct.unpack_from('<I', native.data, k - 4)[0] == va + 4:
                found.append(va)
        except Exception:
            pass
        k = native.data.find(raw, k + 1)
    require(len(found) == 1, 'element TypeInfo %s not bound uniquely' % name)
    return found[0], '%d:%s' % (kind, name)


def compile_layer(layer):
    """Fresh accepted carrier compile of a recovered layer (copied to a temporary project)."""
    cc = carrier()
    cfg = copy.deepcopy(layer)
    for key in ('compiler', 'library_directory'):
        cfg[key] = str((D / 'recovered' / cfg[key]).resolve())
    for key in ('libraries', 'compiler_support'):
        for row in cfg.get(key, []):
            row['path'] = str((D / 'recovered' / row['path']).resolve())
    require(cfg.get('compiler_profile') == cc.PROFILE, 'layer compiled by another carrier profile')
    tmp = Path(tempfile.mkdtemp(prefix='anon-dynarray-'))
    try:
        src = D / 'recovered' / layer['source_directory']
        for row in layer['sources']:
            require(sha((D / 'recovered' / row['path']).read_bytes()) == row['sha256'], 'changed layer source ' + row['path'])
        shutil.copytree(src, tmp / layer['source_directory'], ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu'))
        for extra in layer.get('unit_directories', []):  # pinned library trees the layer searches (carrier_compile)
            if not (tmp / extra).exists():
                shutil.copytree(D / 'recovered' / extra, tmp / extra, ignore=shutil.ignore_patterns('build', '__pycache__', '*.dcu'))
        cc.compile_pascal(tmp, cfg)  # the accepted entry: profile check, AST check of the carrier, compile
        build = tmp / layer['source_directory'] / 'build'
        out = build / layer['output_image']
        maps = sorted(build.glob('*.map'))
        require(len(maps) == 1, 'detailed MAP missing')
        image = Image(out.read_bytes())
        image.map_text = maps[0].read_text(encoding='latin1')
        return image
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def describe(manifest, native, records):
    """records: [{cell, reader, layer}] -> verified descriptions, in the order given."""
    layers = {l.get('module'): l for l in manifest['pascal_layers'] if l.get('origin') == 'recovered_pascal'}
    out = []
    images = {}
    for rec in records:
        layer = layers[rec['layer']]
        if rec['layer'] not in images:
            images[rec['layer']] = compile_layer(layer)
        c = images[rec['layer']]
        rows = {f['va']: f for f in layer['functions']}
        f = rows[rec['reader']]
        lp = f['link_proof']
        require(sha(c.read(lp['compiled_va'], lp['size'])) == lp['compiled_sha256'], 'fresh compile is not the round compile: %#x' % f['va'])
        targets = {p['compiled_target'] for p in lp['patches'] if p['native_target'] == rec['cell'] and p['kind'] == 'image_memory'}
        require(len(targets) == 1, 'reader does not read the record cell exactly once: %#x' % rec['cell'])
        ct = targets.pop()
        cf, csize = parse(c, ct)
        nf, nsize = parse(native, rec['cell'])
        # element types: nil, or a TypeInfo cell bound by its record (bind_typeinfo)
        names = {}
        for k in ('eltype', 'eltype2'):
            cf[k], names[k] = bind_typeinfo(c, native, cf[k])
        require(csize == nsize and cf == nf, 'compiled record differs: %#x %r %r' % (rec['cell'], cf, nf))
        n = len(cf['name'])
        same = lambda img, at: img.read(at + 4, 2 + n + 4) + img.read(at + 14 + n, 4) + img.read(at + 22 + n, nsize - 22 - n)
        require(same(c, ct) == same(native, rec['cell']), 'record bytes differ')
        # code fill after the record when its reader follows it, and before it after the preceding row of the layer
        tail = f['va'] - (rec['cell'] + nsize)
        if 0 <= tail < 4:
            require(lp['compiled_va'] - (ct + csize) == tail, 'compiled record is not right before its reader')
            require(c.read(ct + csize, tail) == native.read(rec['cell'] + nsize, tail), 'tail fill differs')
        else:
            tail = 0  # the reader is not the routine right after the record: the record bytes only
        head = rec.get('head', 0)
        if head:
            prev = rows[rec['previous']]
            plp = prev['link_proof']
            require(prev['va'] + prev['size'] == rec['cell'] - head, 'head fill not after the previous row')
            require(plp['compiled_va'] + plp['size'] == ct - head, 'compiled head fill not after the previous row')
            require(c.read(ct - head, head) == native.read(rec['cell'] - head, head), 'head fill differs')
        out.append(dict(cell=rec['cell'], layer=rec['layer'], reader=rec['reader'], previous=rec.get('previous'),
                        head=head, tail=tail, size=nsize, **cf, eltype_name=names['eltype'], eltype2_name=names['eltype2'],
                        head_bytes=c.read(ct - head, head).hex(), tail_bytes=c.read(ct + csize, tail).hex()))
    return out


def map_symbol(image, name):
    """VA of `Unit.Name` in the detailed MAP, segment 0001 (CODE). Delphi lists a routine's public under its bare name;
    the address must then be unique and lie in a segment of module `Unit` (Detailed map of segments)."""
    import re
    code = image.pe.sections[0]
    base = image.base + code.VirtualAddress
    unit, _, bare = name.partition('.')
    found = {int(a, 16) for a in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+%s\s*$' % re.escape(name), image.map_text, re.M)}
    if not found:
        spans = [(int(s, 16), int(s, 16) + int(n, 16)) for s, n in
                 re.findall(r'^\s*0001:([0-9A-Fa-f]{8}) ([0-9A-Fa-f]{8}) C=CODE\s+S=\S+\s+G=\S+\s+M=%s\s' % re.escape(unit),
                            image.map_text, re.M | re.I)]
        found = {a for a in (int(x, 16) for x in re.findall(r'^\s*0001:([0-9A-Fa-f]{8})\s+%s\s*$' % re.escape(bare), image.map_text, re.M))
                 if any(lo <= a < hi for lo, hi in spans)}
    require(len(found) == 1, 'MAP symbol %s not unique: %d' % (name, len(found)))
    return found.pop() + base


def masked(raw, patches):
    out = bytearray(raw)
    for p in patches:
        out[p['offset']:p['offset'] + p['width']] = b'\0' * p['width']
    return bytes(out)


def describe_kept(manifest, native, records):
    """records: [{cell, layer (kept row's layer), reader (kept row VA), revision (compile layer), previous?, head?}]."""
    layers = {l.get('module'): l for l in manifest['pascal_layers'] if l.get('origin') == 'recovered_pascal'}
    images, out = {}, []

    def compiled(module):
        if module not in images:
            images[module] = compile_layer(layers[module])
        return images[module]
    for rec in records:
        old, rev = layers[rec['layer']], layers[rec['revision']]
        require(rec['layer'] != rec['revision'], 'kept row in the revision layer')
        f = {g['va']: g for g in old['functions']}[rec['reader']]
        lp = f['link_proof']
        o = compiled(rec['layer'])
        require(sha(o.read(lp['compiled_va'], lp['size'])) == lp['compiled_sha256'], 'fresh compile is not the round compile: %#x' % f['va'])
        c = compiled(rec['revision'])
        for g in rev['functions']:
            glp = g['link_proof']
            require(sha(c.read(glp['compiled_va'], glp['size'])) == glp['compiled_sha256'], 'revision compile is not the round compile: %#x' % g['va'])
        symbol = f.get('map_symbol') or f['unit'] + '.' + f['name']
        require(symbol.split('.')[0].lower() in {s['path'].rsplit('/', 1)[-1][:-4].lower() for s in rev['sources']},
                'symbol outside the revision units')
        at = map_symbol(c, symbol)
        require(masked(c.read(at, lp['size']), lp['patches']) == masked(o.read(lp['compiled_va'], lp['size']), lp['patches']),
                'revision routine differs from the kept row: ' + symbol)
        reads = [p for p in lp['patches'] if p['native_target'] == rec['cell'] and p['kind'] == 'image_memory']
        require(reads and all(p['width'] == 4 for p in reads), 'kept row does not read the record cell')
        targets = {struct.unpack('<I', c.read(at + p['offset'], 4))[0] for p in reads}
        require(len(targets) == 1, 'revision routine reads several cells')
        ct = targets.pop()
        cf, csize = parse(c, ct)
        nf, nsize = parse(native, rec['cell'])
        names = {}
        for k in ('eltype', 'eltype2'):
            cf[k], names[k] = bind_typeinfo(c, native, cf[k])
        require(csize == nsize and cf == nf, 'compiled record differs: %#x %r %r' % (rec['cell'], cf, nf))
        n = len(cf['name'])
        same = lambda img, a: img.read(a + 4, 2 + n + 4) + img.read(a + 14 + n, 4) + img.read(a + 22 + n, nsize - 22 - n)
        require(same(c, ct) == same(native, rec['cell']), 'record bytes differ')
        tail = f['va'] - (rec['cell'] + nsize)
        if 0 <= tail < 4:
            require(at - (ct + csize) == tail, 'compiled record is not right before its routine')
            require(c.read(ct + csize, tail) == native.read(rec['cell'] + nsize, tail), 'tail fill differs')
        else:
            tail = 0
        head = rec.get('head', 0)
        if head:
            prev = {g['va']: g for g in rev['functions']}[rec['previous']]
            plp = prev['link_proof']
            require(prev['va'] + prev['size'] == rec['cell'] - head, 'head fill not after the previous row')
            require(plp['compiled_va'] + plp['size'] == ct - head, 'compiled head fill not after the previous row')
            require(c.read(ct - head, head) == native.read(rec['cell'] - head, head), 'head fill differs')
        out.append(dict(cell=rec['cell'], layer=rec['layer'], reader=rec['reader'], revision=rec['revision'], symbol=symbol,
                        previous=rec.get('previous'), head=head, tail=tail, size=nsize, **cf, eltype_name=names['eltype'],
                        eltype2_name=names['eltype2'], head_bytes=c.read(ct - head, head).hex(),
                        tail_bytes=c.read(ct + csize, tail).hex()))
    return out
