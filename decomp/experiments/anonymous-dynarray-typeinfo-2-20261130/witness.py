"""Compiler witness for local anonymous dynamic-array TypeInfo records (tkDynArray, name `.NN`), v2.

v2 (anonymous-dynarray-typeinfo-2-20261130): the v1 witness unchanged, plus element records. A field
`array of array of T` makes the compiler emit two anonymous records: the inner `array of T` and the outer
record whose elType points to the inner one. No routine reads the inner record; its witness is the outer
record that a reader reads: the compiled inner record is the one the compiled outer record's elType names,
the native inner record the one the native outer record's elType names, and both must be equal under the same
rules (recursively, element pointers bound the same way). The code fill between an inner record and its outer
record is included when it is identical in both images.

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


def bind_anonymous(c, native, ccell, ncell):
    """An element TypeInfo pointer of a compiled record that names an anonymous dynamic-array record: bound to the
    native element pointer of the same field when both records are equal (name, elSize, varType, DynUnitName,
    their own element pointers bound recursively). Returns (native cell, 'kind:name')."""
    cf, csize = parse(c, ccell)
    nf, nsize = parse(native, ncell)
    for k in ('eltype', 'eltype2'):
        cf[k], _ = bind_element(c, native, cf[k], nf[k])
    require(csize == nsize and cf == nf, 'compiled element record differs: %#x %r %r' % (ncell, cf, nf))
    return ncell, '17:' + cf['name']


def bind_element(c, native, ccell, ncell):
    """v1 binding by unique name for named records; v2 binding by field for anonymous dynamic-array records."""
    if ccell:
        value, kind, n = struct.unpack('<IBB', c.read(ccell, 6))
        if value == ccell + 4 and kind == 17 and c.read(ccell + 6, 1) == b'.':
            require(ncell != 0, 'native element pointer is nil')
            return bind_anonymous(c, native, ccell, ncell)
    return bind_typeinfo(c, native, ccell)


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
        out = tmp / layer['source_directory'] / 'build' / layer['output_image']
        return Image(out.read_bytes())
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
        outer = rec.get('outer')
        read_cell = outer if outer else rec['cell']
        targets = {p['compiled_target'] for p in lp['patches'] if p['native_target'] == read_cell and p['kind'] == 'image_memory'}
        require(len(targets) == 1, 'reader does not read the record cell exactly once: %#x' % read_cell)
        ct = targets.pop()
        if outer:  # v2: an element record, named by the elType of the outer record that the reader reads
            cof, _ = parse(c, ct)
            nof, _ = parse(native, outer)
            require(nof['eltype'] == rec['cell'] and cof['eltype'] != 0, 'not the element record of %#x' % outer)
            outer_ct, ct = ct, cof['eltype']
        cf, csize = parse(c, ct)
        nf, nsize = parse(native, rec['cell'])
        # element types: nil, or a TypeInfo cell bound by its record (bind_typeinfo)
        names = {}
        for k in ('eltype', 'eltype2'):
            cf[k], names[k] = bind_element(c, native, cf[k], nf[k])
        require(csize == nsize and cf == nf, 'compiled record differs: %#x %r %r' % (rec['cell'], cf, nf))
        n = len(cf['name'])
        same = lambda img, at: img.read(at + 4, 2 + n + 4) + img.read(at + 14 + n, 4) + img.read(at + 22 + n, nsize - 22 - n)
        require(same(c, ct) == same(native, rec['cell']), 'record bytes differ')
        # code fill after the record when its reader follows it, and before it after the preceding row of the layer
        tail = f['va'] - (rec['cell'] + nsize)
        if outer:  # v2: the fill between the element record and its outer record
            tail = outer - (rec['cell'] + nsize)
            require(0 <= tail < 4 and outer_ct - (ct + csize) == tail, 'element record is not right before its outer record')
            require(c.read(ct + csize, tail) == native.read(rec['cell'] + nsize, tail), 'element fill differs')
        elif 0 <= tail < 4:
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
        out.append(dict(cell=rec['cell'], layer=rec['layer'], reader=rec['reader'], previous=rec.get('previous'), **({'outer': outer} if outer else {}),
                        head=head, tail=tail, size=nsize, **cf, eltype_name=names['eltype'], eltype2_name=names['eltype2'],
                        head_bytes=c.read(ct - head, head).hex(), tail_bytes=c.read(ct + csize, tail).hex()))
    return out
