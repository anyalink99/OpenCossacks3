"""Compose the checked RegExpr and Pascal operand installers and the sparse-case exception profile.

Layers with origin ``recovered_c`` (profile ``bcc56-omf-replay-v1``) are compiled from
their C sources with the pinned Borland C++ 5.6 compiler and linked at their fixed
native addresses by replaying the OMF fixups; every other layer is delegated
unchanged to the existing chain underneath.
"""
from functools import partial
from hashlib import sha256
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

import d7_except_sparse_install as sparse
import operand_storage_install as operands
import typed_opaque_install as typed


C_PROFILE = 'bcc56-omf-replay-v1'
C_ORIGIN = 'recovered_c'
BCB6_DEFAULT = '.local/tools/bcb6/Install/program files/Borland/CBuilder6'
CODE_PADDING = (b'', b'\x90', b'\x8b\xc0', b'\x8d\x40\x00')


def _index(data, cursor):
    first = data[cursor]
    if first & 0x80:
        return ((first & 0x7f) << 8) | data[cursor + 1], cursor + 2
    return first, cursor + 1


def _records(content):
    offset = 0
    while offset < len(content):
        tag = content[offset]
        count = int.from_bytes(content[offset + 1:offset + 3], 'little')
        end = offset + 3 + count
        if not count or end > len(content):
            raise ValueError('Malformed OMF record')
        yield tag, content[offset + 3:end - 1]
        offset = end


def _iterated(data, width, limit):
    def block(cursor):
        count = int.from_bytes(data[cursor:cursor + width], 'little')
        children = int.from_bytes(data[cursor + width:cursor + width + 2], 'little')
        cursor += width + 2
        if children:
            result = bytearray()
            for _ in range(children):
                item, cursor = block(cursor)
                result.extend(item)
        else:
            end = cursor + 1 + data[cursor]
            result, cursor = bytearray(data[cursor + 1:end]), end
        if count * len(result) > limit:
            raise ValueError('OMF iterated data exceeds its segment')
        return result * count, cursor

    result, cursor = bytearray(), 0
    while cursor < len(data):
        item, cursor = block(cursor)
        result.extend(item)
    return result


class OmfObject:
    """The subset of 32-bit OMF that BCC32 5.6 emits for these sources: LNAMES, SEGDEF,
    PUBDEF, EXTDEF, LEDATA/LIDATA and explicit FIXUPP (no threads)."""

    def __init__(self, content):
        names, self.segments, self.external, self.symbols = [None], [None], [None], {}
        current = None
        for tag, data in _records(content):
            if tag == 0x96:
                cursor = 0
                while cursor < len(data):
                    end = cursor + 1 + data[cursor]
                    names.append(data[cursor + 1:end].decode('ascii'))
                    cursor = end
            elif tag in (0x98, 0x99):
                width = 4 if tag == 0x99 else 2
                size = int.from_bytes(data[1:1 + width], 'little')
                name, _ = _index(data, 1 + width)
                self.segments.append(dict(name=names[name], attributes=data[0], size=size, data={}, fixups={}))
            elif tag == 0x8c:
                cursor = 0
                while cursor < len(data):
                    end = cursor + 1 + data[cursor]
                    self.external.append(data[cursor + 1:end].decode('ascii'))
                    _, cursor = _index(data, end)
            elif tag in (0x90, 0x91):
                _, cursor = _index(data, 0)
                segment, cursor = _index(data, cursor)
                if segment == 0:
                    cursor += 2
                width = 4 if tag == 0x91 else 2
                while cursor < len(data):
                    end = cursor + 1 + data[cursor]
                    name = data[cursor + 1:end].decode('ascii')
                    offset = int.from_bytes(data[end:end + width], 'little')
                    _, cursor = _index(data, end + width)
                    if name in self.symbols:
                        raise ValueError('Duplicate OMF public ' + name)
                    self.symbols[name] = (segment, offset)
            elif tag in (0xa0, 0xa1, 0xa2, 0xa3):
                number, cursor = _index(data, 0)
                width = 4 if tag & 1 else 2
                offset = int.from_bytes(data[cursor:cursor + width], 'little')
                chunk = data[cursor + width:]
                segment = self.segments[number]
                if tag in (0xa2, 0xa3):
                    chunk = _iterated(chunk, width, segment['size'] - offset)
                    current = None
                else:
                    current = (segment, offset, chunk)
                if offset + len(chunk) > segment['size'] or any(i in segment['data'] for i in range(offset, offset + len(chunk))):
                    raise ValueError('Overlapping or oversized OMF data')
                segment['data'].update(enumerate(chunk, offset))
            elif tag in (0x9c, 0x9d):
                if current is None:
                    raise ValueError('FIXUPP without enumerated data')
                segment, base, chunk = current
                cursor = 0
                while cursor < len(data):
                    kind, low, fixdat = data[cursor:cursor + 3]
                    if not kind & 0x80 or fixdat & 0x88:
                        raise ValueError('Unsupported OMF fixup thread')
                    cursor += 3
                    frame = (fixdat >> 4) & 7
                    if frame < 3:
                        _, cursor = _index(data, cursor)
                    target = fixdat & 3
                    target_index, cursor = _index(data, cursor)
                    displacement = 0
                    if not fixdat & 4:
                        width = 4 if tag == 0x9d else 2
                        displacement = int.from_bytes(data[cursor:cursor + width], 'little', signed=True)
                        cursor += width
                    pos = ((kind & 3) << 8) | low
                    if (kind >> 2) & 15 != 9 or frame != 5 or displacement or target not in (0, 2) or pos + 4 > len(chunk):
                        raise ValueError('Unsupported OMF fixup form')
                    segment['fixups'][base + pos] = dict(
                        segment_relative=bool(kind & 0x40), target=target, target_index=target_index,
                        addend=int.from_bytes(chunk[pos:pos + 4], 'little', signed=True))
            elif tag in (0xc2, 0xc3):
                raise ValueError('Unsupported OMF communal data')


def _align4(size):
    return (size + 3) & ~3


def _pinned(path, expected, what):
    if sha256(Path(path).read_bytes()).hexdigest() != expected:
        raise ValueError(what + ' changed: ' + str(path))


def bcb6_root(project, settings):
    """Locate the pinned BCC32 tree: COSSACKS_BCB6_ROOT, else the nearest checkout's .local tools."""
    configured = os.environ.get('COSSACKS_BCB6_ROOT')
    candidates = [Path(configured)] if configured else [p / BCB6_DEFAULT for p in [Path(project).resolve(), *Path(project).resolve().parents]]
    for root in candidates:
        if (root / settings['compiler']['path']).is_file():
            return root
    raise ValueError('Borland C++ 5.6 not found: set COSSACKS_BCB6_ROOT (see the C layer README)')


def compile_c_layer(project, settings, allow_changes=False, details=None):
    """Compile every object of a recovered_c layer and replay its fixups at the native bases.

    Returns {'_TEXT': bytes, '_DATA': bytes} laid out exactly as the Delphi linker places
    the objects of the owning unit (link order, 4-byte alignment, Delphi code padding).
    """
    if settings.get('compiler_profile') != C_PROFILE or settings.get('origin') != C_ORIGIN:
        raise ValueError('Not a BCC32 OMF replay layer')
    root = bcb6_root(project, settings)
    compiler = root / settings['compiler']['path']
    _pinned(compiler, settings['compiler']['sha256'], 'Borland C++ compiler')
    include = root / settings['include_directory']
    for item in settings['headers']:
        _pinned(include / item['path'], item['sha256'], 'Borland C++ header')
    source_dir = Path(project) / settings['source_directory']
    files = {Path(item['path']).name: item for item in settings['sources']}
    for item in settings['sources']:
        if Path(item['path']).parent != Path(settings['source_directory']):
            raise ValueError('C source outside its layer directory')
        if not allow_changes:
            _pinned(Path(project) / item['path'], item['sha256'], 'C source')
    objects = {}
    with tempfile.TemporaryDirectory(prefix='c3-bcc56-') as directory:
        work = Path(directory)
        for name in files:
            shutil.copyfile(source_dir / name, work / name)
        for unit in settings['objects']:
            if unit + '.c' not in files:
                raise ValueError('Missing C source for ' + unit)
            result = subprocess.run([str(compiler), *settings['flags'], '-I' + str(include), '-c', unit + '.c'],
                                    cwd=work, capture_output=True, text=True, errors='replace', timeout=120)
            if result.returncode:
                raise RuntimeError('BCC32 failed for ' + unit + ':\n' + result.stdout + result.stderr)
            objects[unit] = OmfObject((work / (unit + '.obj')).read_bytes())
    sizes = settings['sizes']
    bases = {name: settings['bases'][name] for name in sizes}
    tails = dict.fromkeys(sizes, 0)
    positions, publics, contributions = {}, {}, []
    for unit in settings['objects']:
        obj = objects[unit]
        for number, segment in enumerate(obj.segments[1:], 1):
            if set(segment['data']) != set(range(segment['size'])):
                raise ValueError('Incomplete OMF segment data in ' + unit)
            if segment['name'] == '_BSS':
                if segment['size'] or segment['fixups']:
                    raise ValueError('C layer requires an empty _BSS')
                continue
            if segment['name'] not in sizes:
                raise ValueError('Unexpected C segment ' + segment['name'])
            at = _align4(tails[segment['name']])
            positions[unit, number] = (segment['name'], at)
            contributions.append((unit, number, at))
            tails[segment['name']] = at + segment['size']
        for name, (number, offset) in obj.symbols.items():
            if name in publics:
                raise ValueError('Duplicate C public ' + name)
            kind, at = positions[unit, number]
            publics[name] = bases[kind] + at + offset
    if {name: _align4(tail) for name, tail in tails.items()} != sizes:
        raise ValueError('Different C layer size')
    symbols = {**publics, **settings['bridges']}
    buffers = {name: bytearray(size) for name, size in sizes.items()}
    tails = dict.fromkeys(sizes, 0)
    absolute, relative, spans = [], [], []
    for unit, number, start in contributions:
        segment = objects[unit].segments[number]
        kind = segment['name']
        if kind == '_TEXT':
            buffers[kind][tails[kind]:start] = CODE_PADDING[start - tails[kind]]
        data = bytearray(segment['data'][i] for i in range(segment['size']))
        for field, fix in segment['fixups'].items():
            if fix['target'] == 0:
                target_kind, offset = positions[unit, fix['target_index']]
                target = bases[target_kind] + offset + fix['addend']
            else:
                target = symbols[objects[unit].external[fix['target_index']]] + fix['addend']
            address = bases[kind] + start + field
            if fix['segment_relative']:
                value = target
                absolute.append(address)
            elif kind == '_TEXT' and fix['target'] == 2 and data[field - 1] == 0xe8:
                value = (target - address - 4) & 0xffffffff
                relative.append(address)
            else:
                raise ValueError('Unsupported self-relative C fixup')
            data[field:field + 4] = value.to_bytes(4, 'little')
        buffers[kind][start:start + segment['size']] = data
        tails[kind] = start + segment['size']
        spans.append(dict(unit=unit, section=kind, va=bases[kind] + start, size=segment['size']))
    buffers['_TEXT'][tails['_TEXT']:] = CODE_PADDING[sizes['_TEXT'] - tails['_TEXT']]
    if details is not None:
        details.update(absolute=sorted(absolute), relative=sorted(relative), spans=spans, publics=publics)
    return {name: bytes(data) for name, data in buffers.items()}


def _c_layers(manifest):
    return [layer for layer in manifest.get('pascal_layers', []) if layer.get('origin') == C_ORIGIN]


def _wrap_c_layers(builder):
    previous = builder.keywords['apply_pascal']

    def apply(project, manifest, rebuilt, allow_changes):
        scopes = _c_layers(manifest)
        if not scopes:
            return previous(project, manifest, rebuilt, allow_changes)
        replacements, bodies, size = [], 0, 0
        for layer in scopes:
            image = compile_c_layer(project, layer, allow_changes)
            for row in layer['functions']:
                kind = row['section']
                start = row['va'] - layer['bases'][kind]
                code = image[kind][start:start + row['size']]
                if len(code) != row['size'] or (not allow_changes and sha256(code).hexdigest() != row['baseline_sha256']):
                    raise ValueError('Different C layer baseline at %08X' % row['va'])
                replacements.append((row['file_offset'], code))
                bodies += 1
                size += row['size']
        ordinary = {**manifest, 'pascal_layers': [layer for layer in manifest.get('pascal_layers', []) if layer not in scopes]}
        result = previous(project, ordinary, rebuilt, allow_changes)
        coverage = result[0] if isinstance(result, tuple) else result
        coverage['c_recompiled_bodies'] = coverage.get('c_recompiled_bodies', 0) + bodies
        coverage['c_recompiled_bytes'] = coverage.get('c_recompiled_bytes', 0) + size
        for offset, code in replacements:
            rebuilt[offset:offset + len(code)] = code
        return result

    return partial(builder.func, *builder.args, **{**builder.keywords, 'apply_pascal': apply})


def extend_builder(builder, compile_layer):
    # d7-except-sparse-case-v6 rows live in dedicated layers; every other row is
    # delegated unchanged to the existing chain underneath.
    chain = typed.extend_builder(builder, compile_layer)
    return _wrap_c_layers(operands.wrap_builder(sparse.extend_builder(chain, compile_layer, chained=True)))


mixed_main = operands.specialize(operands.mixed_main, extend_builder=extend_builder)
source_data_backend = operands.specialize(
    typed.source_data_backend, previous=operands, extend_builder=extend_builder,
)


def c_layer_inventory(project, settings):
    """Canonical-build cache inventory of a recovered_c layer: the pinned compiler and headers,
    every C source (checked against its pin), and the compile settings. It has no build outputs."""
    if settings.get('compiler_profile') != C_PROFILE or settings.get('origin') != C_ORIGIN:
        raise ValueError('Not a BCC32 OMF replay layer')
    project = Path(project).resolve()
    root = bcb6_root(project, settings)
    compiler = root / settings['compiler']['path']
    _pinned(compiler, settings['compiler']['sha256'], 'Borland C++ compiler')
    include = root / settings['include_directory']
    tools = {'compiler': settings['compiler']['sha256']}
    for item in settings['headers']:
        _pinned(include / item['path'], item['sha256'], 'Borland C++ header')
        tools['include/' + item['path']] = item['sha256']
    sources = {}
    for item in settings['sources']:
        path = project / item['path']
        if not path.resolve().is_relative_to(project):
            raise ValueError('C source outside the project')
        _pinned(path, item['sha256'], 'C source')
        sources[item['path']] = item['sha256']
    effective = {k: v for k, v in settings.items() if k not in ('functions', 'claim', 'sources', 'origin', 'module')}
    return dict(project=str(project), directory=str(project / settings['source_directory']), settings=effective,
                sources=sources, tools=tools, generated_outputs=[])


def _inventory_with_c_layers(original):
    def compiler(inputs, project, settings, tool_scan):
        if settings.get('origin') == C_ORIGIN:
            return c_layer_inventory(project, settings)
        return original(inputs, project, settings, tool_scan)
    compiler.recovered_c_inventory = True
    return compiler


def _register_c_inventory():
    """The canonical baseline inventories compiler inputs per layer with compiler_inventory, which
    knows Pascal layers only. Route recovered_c layers to c_layer_inventory; Pascal is unchanged."""
    import sys
    module = sys.modules.get('compiler_inventory')
    if module is not None and not getattr(module.compiler, 'recovered_c_inventory', False):
        module.compiler = _inventory_with_c_layers(module.compiler)


_register_c_inventory()
