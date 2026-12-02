"""The base Pascal layer (manifest['pascal']) and its fresh compile (compiled-legacy-body-trailers-20261202).

compiled-typeinfo-tails-20261130's plan.layers lists only manifest['pascal_layers'] with origin recovered_pascal, so
the families built on it never read the base layer `pascal` (Cossacks.dpr, OSWGeometry, OSWCollection, OSWScene ...,
module legacy-layer-0). This module gives the same two things for that layer:

* layers(plan, manifest): {key: (settings, [installed functions])} with the base layer's settings (without
  functions/module/claim/skipped, as plan.layers) under the key 'pascal#<sha256(settings)[:12]>';
* compile_layer(plan, settings, functions, scratch): a fresh compile by the accepted carrier compiler of
  tools/recovery_carriers.py (compile_workspace, profile None = fixed_image.compile_pascal, the producer the build
  route uses for this layer) in a new workspace, with the producer defaults of fixed_image.compile_pascal made
  explicit (source_directory 'pascal', entry_point 'Cossacks.dpr', output_image 'Cossacks.exe'), accepted only when
  every installed body with a pinned link-proof identity (compiled_va, compiled_sha256) is reproduced (the identity
  compiled-typeinfo-tails-v2-20261201's layout.compile_layer requires). Returns the image bytes.
"""
from hashlib import sha256
import json
from pathlib import Path
import shutil
import tempfile

DEFAULTS = {'source_directory': 'pascal', 'entry_point': 'Cossacks.dpr', 'output_image': 'Cossacks.exe'}


def layers(plan, manifest):
    base = manifest.get('pascal')
    if not base:
        return {}
    settings = {k: v for k, v in base.items() if k not in plan.EXCLUDED}
    if settings.get('compiler_profile') is not None or any(k in settings for k in DEFAULTS):
        raise ValueError('Unexpected base Pascal layer settings')
    key = 'pascal#' + sha256(json.dumps(settings, sort_keys=True).encode()).hexdigest()[:12]
    return {key: (settings, list(base['functions']))}


def compile_layer(plan, settings, functions, scratch):
    rc = plan.carriers()
    build = dict(settings, **DEFAULTS)
    home = Path(tempfile.mkdtemp(prefix='l', dir=scratch))
    try:
        work = home / 'w'
        rc.compile_workspace(work, build)
        image = (work / build['source_directory'] / 'build' / build['output_image']).read_bytes()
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
        raise ValueError('Fresh base-layer compile differs from the pinned layout in %d bodies (first %s)' % (len(bad), bad[0]))
    return image
