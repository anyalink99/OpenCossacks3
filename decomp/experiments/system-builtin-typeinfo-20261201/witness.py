"""Witness compile and record models of the System unit's built-in TypeInfo (system-builtin-typeinfo-20261201).

The accepted System layer (`pascal-system-source`, profile d7-system-unit-source-v1) compiles System.pas from source
but its probe DPR links none of the TypeInfo records of the compiler's built-in types. The witness compiles the same
pinned System.pas, SysInit.pas and getmem.inc with the same compiler and the same two commands as
decomp/toolchain/c3/d7_system_compile.py, and links them through witness/SystemTypeInfoWitness.dpr, which only takes
`TypeInfo(...)` of each built-in type. Every value then comes from that compile.

Pairing: by kind and name, which must be unique in the native CODE section and in the witness image, for the names
the witness DPR lists. Layouts are compiled-typeinfo-tails-20261130's describe.layout, plus two that it does not
parse: the head-only kinds (String, WideString, Variant, OleVariant: self cell, kind, name) and Boolean, whose
enumeration data ends after the value names (the compiler writes no unit name for it). A field is modelled only when
it has the same role, distance and width in both images; a type reference becomes the native cell of the record of
that name. The code fill between two paired records is modelled as compiled bytes when both images have the same two
records next to each other with a gap of the same length.
"""
from hashlib import sha256
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
V1 = HERE.parent / 'compiled-typeinfo-tails-20261130'
SYSTEM = 'pascal-system-source'
DPR = 'SystemTypeInfoWitness.dpr'
SOURCES = ('System.pas', 'SysInit.pas', 'getmem.inc')


def _load(name):
    if name in sys.modules:
        return sys.modules[name]
    spec = spec_from_file_location(name, V1 / (name + '.py'))
    module = module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


dsc = _load('describe')


def require(test, message):
    if not test:
        raise ValueError(message)


def names():
    """[(the built-in type names of the witness DPR)] in their order."""
    text = (HERE / 'witness' / DPR).read_text(encoding='ascii')
    return re.findall(r'TypeInfo\(([A-Za-z_]\w*)\)', text)


def system_layer(manifest):
    """Settings of the installed System source layer (the System.pas the witness compiles)."""
    found = [l for l in manifest['pascal_layers'] if l.get('source_directory') == SYSTEM and l.get('origin') == 'recovered_pascal']
    require(found, 'The System source layer is not installed')
    settings = {k: v for k, v in found[0].items() if k not in ('functions', 'module', 'claim', 'skipped')}
    for layer in found[1:]:
        other = {k: v for k, v in layer.items() if k not in ('functions', 'module', 'claim', 'skipped')}
        require(other == settings, 'The System source layers differ')
    require(settings.get('compiler_profile') == 'd7-system-unit-source-v1', 'Unexpected System compiler profile')
    return settings


def compile_witness(settings):
    """Fresh witness image (bytes): pinned System sources and compiler, d7_system_compile's two commands."""
    def pinned(path, expected):
        target = REC / path
        require(sha256(target.read_bytes()).hexdigest() == expected, 'Changed System witness input: ' + path)
        return target
    compiler = pinned(settings['compiler'], settings['compiler_sha256'])
    files = {Path(item['path']).name: item for item in settings['sources']}
    require(set(SOURCES) <= set(files), 'System sources missing')
    home = Path(tempfile.mkdtemp(prefix='sysw', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    try:
        for name in SOURCES:
            shutil.copyfile(pinned(files[name]['path'], files[name]['sha256']), home / name)
        shutil.copyfile(HERE / 'witness' / DPR, home / DPR)
        (home / 'build').mkdir()
        commands = [
            ['-Q', 'System.pas', '-M', '-Y', '-Z', '-$D+', '-$L+', '-Nbuild'],
            ['-Q', '-GD', '-Ebuild', '-Nbuild', '-Ubuild', '-$O+', '-$D+', '-$L+', DPR],
        ]
        for flags in commands:
            process = subprocess.run([str(compiler), *flags], cwd=home, capture_output=True, text=True, errors='replace')
            require(process.returncode == 0, 'System witness compile failed:\n' + process.stdout + process.stderr)
        return (home / 'build' / DPR.replace('.dpr', '.dll')).read_bytes()
    finally:
        shutil.rmtree(home, ignore_errors=True)


HEAD_ONLY = ('tkLString', 'tkWString', 'tkVariant')


def layout(img, cell):
    """describe.layout, plus head-only records and an enumeration without a unit name (Boolean)."""
    kind, name = img.head(cell)
    if kind in HEAD_ONLY:
        return kind, name, [('self', 0, 'self', None, 4), ('kind', 4, 'u1', dsc.KINDS.index(kind), 1),
                            ('name', 5, 'ss', name, 1 + len(name))]
    try:
        return dsc.layout(img, cell)
    except ValueError:
        if kind != 'tkEnumeration':
            raise
    rec = cell + 4
    out = [('self', 0, 'self', None, 4), ('kind', 4, 'u1', dsc.KINDS.index(kind), 1), ('name', 5, 'ss', name, 1 + len(name))]
    p = rec + 2 + len(name)
    out.append(('ordinal_type', p - cell, 'u1', img.u(p, 1), 1)); p += 1
    low, high = img.u(p, 4, True), img.u(p + 4, 4, True)
    out.append(('minimum', p - cell, 'i4', low, 4)); out.append(('maximum', p + 4 - cell, 'i4', high, 4)); p += 8
    base = img.u(p)
    require(base == cell and 0 <= low <= high < 4096, 'Not a base enumeration')
    out.append(('base_type', p - cell, 'ref', base, 4)); p += 4
    for i in range(low, high + 1):
        value = img.short(p)
        require(dsc.NAME.match(value), 'Bad enumeration name')
        out.append(('name_%d' % i, p - cell, 'ss', value, 1 + len(value)))
        p += 1 + len(value)
    return kind, name, out


def derive(native, compiled):
    """(rows, placements, pairings, refused): the models of the witness records placed at the native records."""
    lo, hi = dsc.code_range(native)
    nn = dsc.named_cells(native, lo, hi)
    clo, chi = dsc.code_range(compiled)
    cn = dsc.named_cells(compiled, clo, chi)
    pairs = {}
    for name in names():
        hits = [(k, n) for (k, n) in cn if n == name.casefold() and k != 'VMT']
        require(len(hits) == 1, 'Witness record not unique: ' + name)
        key = hits[0]
        require(len(cn[key]) == 1 and len(nn.get(key, ())) == 1, 'Record not unique in both images: ' + name)
        pairs[next(iter(nn[key]))] = (next(iter(cn[key])), '%s:%s' % (key[0], compiled.head(next(iter(cn[key])))[1]))
    place = {key: ncell for ncell, (ccell, key) in pairs.items()}
    by_compiled = {ccell: key for ncell, (ccell, key) in pairs.items()}
    rows, refused, spans = [], [], []
    for ncell in sorted(pairs):
        ccell, key = pairs[ncell]
        kind, name, left = layout(compiled, ccell)
        nkind, nname, right = layout(native, ncell)
        require(kind == nkind and name == nname, 'Different record ' + key)
        shape = {role: (rel, width) for role, rel, _, _, width in right}
        for role, rel, enc, value, width in left:
            if shape.get(role) != (rel, width):
                refused.append((key, role, 'layout'))
                continue
            if enc == 'self':
                m = ['self', key]
            elif enc == 'ref':
                if value == 0:
                    m = ['nil']
                elif value in by_compiled:
                    m = ['ref', by_compiled[value]]
                else:
                    refused.append((key, role, 'unresolved reference'))
                    continue
            else:
                m = [enc, value]
            rows.append([ncell + rel, '%s.%s.%s' % (kind, name, role), role, width, m])
        cend = ccell + sum(w for _, _, _, _, w in left)
        nend = ncell + sum(w for _, _, _, _, w in right)
        spans.append((ncell, nend, ccell, cend))
    # code fill between neighbouring records, equal in both images
    for (n1, ne1, c1, ce1), (n2, ne2, c2, ce2) in zip(spans, spans[1:]):
        if n2 - ne1 == c2 - ce1 and 0 < n2 - ne1 < 4 and c1 < c2:
            if not any(c1 < ccell < c2 for ccell, _ in pairs.values()):
                fill = compiled.bytes(ce1, c2 - ce1)
                rows.append([ne1, 'fill.after.%s' % pairs[n1][1], 'code_fill', len(fill), ['raw', fill.hex()]])
    placements = {key: dict(cell=ncell, via=['name', DPR]) for key, ncell in place.items()}
    pairings = {'%08x' % ncell: dict(compiled=ccell, key=key) for ncell, (ccell, key) in sorted(pairs.items())}
    return sorted(rows), placements, pairings, refused
