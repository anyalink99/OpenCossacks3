"""Source-built zlib 1.0.4 with the Borland 5.0 OMF ABI and virtual BSS."""
from pathlib import Path
import os
import shutil
import subprocess
import sys
import tempfile

import combined_source_install as prior
from operand_storage_install import specialize

PROFILE = 'bcc50-zlib104-omf-replay-v1'


def compiler_root(project, settings):
    explicit = os.environ.get('COSSACKS_BC50_ROOT')
    project = Path(project).resolve()
    roots = [Path(explicit)] if explicit else [p / '.local/tools/bc50' for p in (project, *project.parents)]
    for root in roots:
        if (root / settings['compiler']['path']).is_file():
            for item in settings['compiler_inputs']:
                prior._pinned(root / item['path'], item['sha256'], 'Borland 5.0 compiler input')
            return root
    raise ValueError('Set COSSACKS_BC50_ROOT to the pinned Borland C++ 5.0 installation')


def compile_layer(project, settings, allow_changes=False, details=None):
    if settings['compiler_profile'] != PROFILE or settings['origin'] != prior.C_ORIGIN:
        raise ValueError('Unexpected zlib compiler profile')
    project = Path(project)
    root = compiler_root(project, settings)
    inventory = settings['sources']
    buffers = {k: bytearray(v) for k, v in settings['sizes'].items()}
    ends = dict.fromkeys(buffers, 0)
    symbols = dict(settings['bridges'])
    positions, components = {}, []
    with tempfile.TemporaryDirectory(prefix='zlib104-') as directory:
        work = Path(directory)
        for item in inventory:
            source = project / item['path']
            if source.resolve().parent != (project / settings['source_directory']).resolve():
                raise ValueError('Invalid zlib source path')
            if not allow_changes:
                prior._pinned(source, item['sha256'], 'zlib source')
            shutil.copyfile(source, work / source.name)
        for unit in settings['objects']:
            command = [str(root / settings['compiler']['path']), *settings['flags'],
                       '-I' + str(root / settings['include_directory']), '-c', unit + '.c']
            subprocess.run(command, cwd=work, capture_output=True, check=True, timeout=60)
            obj = prior.OmfObject((work / (unit + '.obj')).read_bytes())
            for index, seg in enumerate(obj.segments[1:], 1):
                kind, size = seg['name'], seg['size']
                if seg['attributes'] != 0xa9 or set(seg['data']) != set(range(size)):
                    raise ValueError('Invalid OMF segment')
                begin = prior._align4(ends[kind])
                if kind == '_TEXT':
                    buffers[kind][ends[kind]:begin] = prior.CODE_PADDING[begin - ends[kind]]
                positions[unit, index] = settings['bases'][kind] + begin
                components.append((unit, kind, begin, obj, seg))
                ends[kind] = begin + size
            for name, (index, offset) in obj.symbols.items():
                if name in symbols:
                    raise ValueError('Duplicate OMF symbol ' + name)
                symbols[name] = positions[unit, index] + offset
    if {k: prior._align4(n) for k, n in ends.items()} != settings['sizes']:
        raise ValueError('Different zlib segment extent')
    buffers['_TEXT'][ends['_TEXT']:] = prior.CODE_PADDING[len(buffers['_TEXT']) - ends['_TEXT']]
    absolute, relative, spans = [], [], []
    for unit, kind, begin, obj, seg in components:
        base = settings['bases'][kind] + begin
        data = bytearray(seg['data'][i] for i in range(seg['size']))
        for field, fix in seg['fixups'].items():
            index, addend = fix['target_index'], fix['addend']
            if fix['target'] == 0:
                if not 0 <= addend < obj.segments[index]['size']:
                    raise ValueError('OMF target outside its segment')
                target = positions[unit, index] + addend
            else:
                target = symbols[obj.external[index]] + addend
            address = base + field
            if fix['segment_relative']:
                absolute.append(address)
            elif kind == '_TEXT' and fix['target'] == 2 and field and data[field-1] == 0xe8:
                relative.append(address)
                target = (target - address - 4) & 0xffffffff
            else:
                raise ValueError('Unsupported relative OMF fixup')
            data[field:field+4] = target.to_bytes(4, 'little')
        buffers[kind][begin:begin+len(data)] = data
        spans.append(dict(unit=unit, section=kind, va=base, size=len(data)))
    if any(buffers['_BSS']):
        raise ValueError('Initialized zlib BSS')
    if details is not None:
        details.update(absolute=sorted(absolute), relative=sorted(relative), publics=symbols, spans=spans)
    return {k: bytes(v) for k, v in buffers.items()}


def _layers(manifest):
    return [layer for layer in prior._c_layers(manifest) if layer.get('compiler_profile') == PROFILE]


def extend_builder(builder, compile_fn):
    wrap = specialize(prior._wrap_c_layers, compile_c_layer=compile_layer, _c_layers=_layers)
    return wrap(prior.extend_builder(builder, compile_fn))


mixed_main = specialize(prior.mixed_main, extend_builder=extend_builder)
source_data_backend = specialize(prior.source_data_backend, extend_builder=extend_builder)


def _register_inventory():
    module = sys.modules.get('compiler_inventory')
    if module is None or getattr(module.compiler, 'bcc50_zlib_inventory', False):
        return
    earlier = module.compiler
    inventory = specialize(prior.c_layer_inventory, C_PROFILE=PROFILE, bcb6_root=compiler_root)

    def compiler(inputs, project, settings, tool_scan):
        if settings.get('compiler_profile') == PROFILE:
            return inventory(project, settings)
        return earlier(inputs, project, settings, tool_scan)
    compiler.bcc50_zlib_inventory = True
    module.compiler = compiler


_register_inventory()
