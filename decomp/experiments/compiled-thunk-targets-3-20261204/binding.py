"""Binding rule v2: binding rule v1 with the installing layer L2 allowed to be an editable Delphi System layer.

Binding rule v1 (compiled-thunk-targets-20261130/binding.py, SHA-pinned below and executed unchanged) binds an
interface adjustor thunk jump to the unique installed function F at the native target when two fresh compiles agree
on its MAP symbol: the paired layer L names the compiled target s, and the fresh compile of the installing layer L2
names F's compiled_va s too. v1 looks for F only in the layers plan.layers() compiles (ordinary Delphi profiles), so a
thunk jumping into a System body installed by a `d7-system-unit-source-v1` layer (e.g. the TInterfacedObject
QueryInterface/_AddRef/_Release bodies of delphi-system-interfaced-object-20261204, coordinator decision Q-REVS-1) is
refused as 'no unique installed function at the native target'.

Version 2 (coordinator rule extension of v1 and Q-REVS-1, wave 13 2026-12-04) adds exactly this: the recovered_pascal
layers of profile d7-system-unit-source-v1 are candidates for F as well, and such an L2 is compiled afresh with its
own pinned producer (decomp/toolchain/c3/d7_system_compile.py, as the System builders do), keeping its detailed MAP.
Steps 1-4 of v1 (unique public symbol at the compiled target of L; unique installed function at the native target;
the same unique symbol at F's compiled_va in the fresh compile of L2) are unchanged; v1's bind() runs as is.
"""
import hashlib
import shutil
import sys
import tempfile
import types
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V1_PATH = HERE.parent / 'compiled-thunk-targets-20261130' / 'binding.py'
V1_SHA256 = '86b4f4b6692f079fadd9bcef46150a9f9c3854cb531eb93548869f49db01e606'


def _load_v1():
    data = V1_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V1_SHA256:
        raise ValueError('Pinned binding rule v1 changed: ' + str(V1_PATH))
    module = types.ModuleType('_thunk_binding_v1_pinned')
    module.__file__ = str(V1_PATH)
    exec(compile(data, str(V1_PATH), 'exec'), module.__dict__)
    return module


v1 = _load_v1()
MAPS, CONTEXT, parse_map, bind, sha256, _images = v1.MAPS, v1.CONTEXT, v1.parse_map, v1.bind, v1.sha256, v1._images
SYSTEM_PROFILE = 'd7-system-unit-source-v1'
_system_images = {}
EXCLUDED = ('module', 'functions', 'claim', 'source_revision', 'origin')


def system_key(settings):
    return 'system:' + v1.CONTEXT['plan'].layer_key(settings)


def system_layers(manifest):
    """{key: (settings, [installed functions])} of the recovered_pascal editable System layers."""
    out = {}
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal' or layer.get('compiler_profile') != SYSTEM_PROFILE:
            continue
        settings = {k: v for k, v in layer.items() if k not in EXCLUDED}
        out.setdefault(system_key(settings), (settings, []))[1].extend(layer['functions'])
    return out


def compile_system(settings):
    """Fresh compile of an editable System layer with its pinned producer; records the detailed MAP."""
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import d7_system_compile
    rec = ROOT / 'decomp/recovered'
    home = Path(tempfile.mkdtemp(prefix='s', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    try:
        work = home / 'w'
        build = dict(settings)
        for k in ('compiler', 'library_directory'):
            build[k] = str((rec / settings[k]).resolve())
        for k in ('compiler_support', 'libraries'):
            build[k] = [dict(r, path=str((rec / r['path']).resolve())) for r in settings.get(k, [])]
        for item in settings['sources']:
            dest = work / item['path']
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(rec / item['path'], dest)
        d7_system_compile.compile_pascal(work, build)
        out = work / settings['source_directory'] / 'build' / settings['output_image']
        image = out.read_bytes()
        MAPS[hashlib.sha256(image).hexdigest()] = parse_map(out.with_suffix('.map').read_text(encoding='latin1'), image)
    finally:
        shutil.rmtree(home, ignore_errors=True)
    return image


def functions_at(va):
    out = v1_functions_at(va)
    for key, (settings, functions) in CONTEXT.get('system', {}).items():
        for f in functions:
            if f.get('va') == va and (f.get('link_proof') or {}).get('compiled_va') is not None:
                out.append((key, f))
    return out


def layer_image(key):
    if key in CONTEXT.get('system', {}):
        if key not in _system_images:
            _system_images[key] = compile_system(CONTEXT['system'][key][0])
        return _system_images[key]
    return v1_layer_image(key)


v1_functions_at, v1_layer_image = v1.functions_at, v1.layer_image
v1.functions_at, v1.layer_image = functions_at, layer_image   # bind() resolves both as v1 module globals


def install(dsc_module, plan):
    v1.install(dsc_module, plan)
    layers = plan.layers

    def all_layers(manifest):
        out = layers(manifest)
        CONTEXT['system'] = system_layers(manifest)
        return out
    plan.layers = all_layers
