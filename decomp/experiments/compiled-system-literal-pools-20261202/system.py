"""The installed System source layers and their fresh compile (compiled-system-literal-pools-20261202).

compiled-literal-pools-20261201 reads the layers of compiled-typeinfo-tails-20261130's plan (profiles None and
d7-save-closure-no-carrier-assert-literals-v1), which recovery_carriers.compile_workspace compiles. The editable
System unit (pascal-system-source, profile d7-system-unit-source-v1) is compiled by its own accepted producer,
decomp/toolchain/c3/d7_system_compile.py, which the build route uses for that profile. This module gives the same
two things for those layers:

* layers(manifest): {key: (settings, [installed functions])} of the installed recovered_pascal layers with profile
  d7-system-unit-source-v1, keyed by compiled-typeinfo-tails' layer_key (equal settings share one key);
* compile_layer(plan, settings, functions, scratch): a fresh compile by d7_system_compile.compile_pascal in a new
  workspace (pinned sources copied and hash-checked by the producer, compiler/support/DCUs pinned in place),
  accepted only when every installed body of the layer with a pinned link-proof identity (compiled_va,
  compiled_sha256) is reproduced, as compiled-typeinfo-tails-v2-20261201's layout.compile_layer requires (one
  compile; the System producer has a single layout). Returns the D7SystemProbe.dll image bytes.
"""
from copy import deepcopy
from hashlib import sha256
import importlib.util
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROFILE = 'd7-system-unit-source-v1'


def layers(plan, manifest):
    out = {}
    for layer in manifest['pascal_layers']:
        if layer.get('origin') != 'recovered_pascal' or layer.get('compiler_profile') != PROFILE:
            continue
        settings = {k: v for k, v in layer.items() if k not in plan.EXCLUDED}
        out.setdefault(plan.layer_key(settings), (settings, []))[1].extend(layer['functions'])
    return out


def producer(plan):
    plan.carriers()  # tools/ and decomp/toolchain/c3 on sys.path (address_link, fixed_image)
    spec = importlib.util.spec_from_file_location('_d7_system_compile', ROOT / 'decomp/toolchain/c3/d7_system_compile.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def compile_layer(plan, settings, functions, scratch):
    module = producer(plan)
    if settings.get('compiler_profile') != module.COMPILER_PROFILE:
        raise ValueError('Not a System source layer: ' + str(settings.get('source_directory')))
    rec = ROOT / 'decomp/recovered'
    home = Path(tempfile.mkdtemp(prefix='s', dir=scratch))
    try:
        work = home / 'w'
        build = deepcopy(settings)
        for item in build['sources']:
            target = work / item['path']
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(rec / item['path'], target)
        for key in ('compiler', 'library_directory'):
            build[key] = str((rec / build[key]).resolve())
        for key in ('libraries', 'compiler_support'):
            build[key] = [dict(q, path=str((rec / q['path']).resolve())) for q in build.get(key, [])]
        module.compile_pascal(work, build)
        image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
    finally:
        shutil.rmtree(home, ignore_errors=True)
    img = plan.dsc.Image(image)
    bad = []
    for f in functions:
        lp = f.get('link_proof') or {}
        if lp.get('compiled_va') is None or not lp.get('compiled_sha256'):
            continue
        try:
            got = sha256(img.bytes(lp['compiled_va'], f['size'])).hexdigest()
        except ValueError:
            got = None
        if got != lp['compiled_sha256']:
            bad.append('%s@%08x' % (f['name'], lp['compiled_va']))
    if bad:
        raise ValueError('Fresh System compile differs from the pinned layout in %d bodies (first %s)' % (len(bad), bad[0]))
    return image
