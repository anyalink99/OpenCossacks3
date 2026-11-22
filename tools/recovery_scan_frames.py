"""Versioned scanner entry: frame-aware bounds, OSW binding evidence and wider carrier discovery.

The pinned scanner modules (recovery_scan_engine, recovery_scan_inputs) stay
byte-identical because historical proofs pin them. This entry applies the
additions by wrapping them at import time (also in spawned worker processes):

* carrier inventory: legacy layers without ``compiler_profile`` and nested
  ``source_directory`` paths (workspaces from tools/recovery_carriers.py);
* bounds: on an FS-segment refusal, fall back to d7_frames_bounds (paired
  try/finally frames, constructor frame removal, procedure-variable calls);
* bindings: rename-aware OSW names, VMT class headers and installed proved
  symbols (tools/recovery_osw_bindings.py); exact unique names still win.

Usage mirrors ``recovery.py scan``:
    python tools/recovery_scan_frames.py --carrier-root DIR --coordination SYNC.json --out SCAN.json [--claim ID]
Exception-frame refusals are then reviewed by tools/recovery_frame_review.py.
"""
from collections import defaultdict
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))

import recovery_scan_inputs as inputs
from recovery_scan_inputs import PROJECT, digest, fingerprint
import recovery_scan_engine as engine
import recovery_scan
import d7_frames_bounds
import recovery_osw_bindings as osw

LEGACY_PROFILE = 'legacy-fixed-image-compile-v0'
FRAME_FALLBACK = ('graph_segment_or_seh_reference', 'recovery_seh_')


def carrier_inventory(project, roots, units):
    """Index source files and carrier paths once, allowing distinct builds of one unit."""
    layers = defaultdict(list)
    for layer in (project['pascal'],*project['pascal_layers']):
        # Legacy layers without a profile build through the unchanged original
        # compiler; the marker only keeps their cache keys distinct.
        if layer.get('origin')=='stock_dcu' or layer.get('origin')!='recovered_pascal' and not layer.get('compiler_profile'):
            continue
        output = Path(layer.get('output_image',''))
        if output.suffix.casefold() != '.dll':
            continue
        sources = {s['path']:s['sha256'] for s in layer.get('sources',())}
        if not any(Path(s).suffix.casefold()=='.pas' and (not units or Path(s).stem.casefold() in units)
                   for s in sources):
            continue
        key = (layer['source_directory'].replace(chr(92),'/').strip('/').casefold(),output.stem.casefold())
        recipe = dict(module=layer.get('module'),sources=sources,profile=layer.get('compiler_profile') or LEGACY_PROFILE)
        if not any(item['sources']==sources and item['profile']==recipe['profile'] for item in layers[key]):
            layers[key].append(recipe)
    maps = sorted({p.resolve() for root in roots for p in (root.rglob('*.map') if root.is_dir() else (root,))})
    hashes = {}
    def file_digest(p):
        if p not in hashes:
            hashes[p] = digest(p.read_bytes()) if p.is_file() else None
        return hashes[p]
    seen = set()
    carriers = []
    skipped = []
    for mp in maps:
        dll = mp.with_suffix('.dll')
        if mp.parent.name.lower()!='build' or not dll.is_file() or not mp.is_file():
            continue
        # A source_directory may be nested (pascal-glscene-math/2003); match
        # the whole relative path and take the workspace above it.
        parts = [q.casefold() for q in mp.parent.parent.parts]
        found = [(directory,stem) for directory,stem in layers if stem==mp.stem.casefold()
                 and parts[-len(directory.split('/')):]==directory.split('/')]
        if len(found)!=1:
            continue
        directory,_ = found[0]
        recipes = layers[found[0]]
        folder = mp.parent.parent.parents[len(directory.split('/'))-1]
        matches = [r for r in recipes if all(
            h==file_digest(folder/path)==file_digest(PROJECT/path) for path,h in r['sources'].items())]
        if not matches:
            skipped.append(dict(path=str(mp),reason='source tree differs or is absent'))
            continue
        for recipe in matches:
            key = fingerprint((file_digest(mp),file_digest(dll),recipe['sources'],recipe['profile']))
            if key in seen:
                continue
            seen.add(key)
            paths = {Path(p).stem.lower():p for p in recipe['sources'] if p.lower().endswith('.pas')
                     and (not units or Path(p).stem.lower() in units)}
            carriers.append(dict(key=key,map=str(mp),map_hash=file_digest(mp),dll_hash=file_digest(dll),
                                 seed=recipe['module'],units=paths,source_hashes=recipe['sources']))
    return carriers,skipped


_graph_bounded_body = engine.bounded_body


def bounded_body(pe, address, upper, profile='recovery', finally_handlers=()):
    """Ordinary bounds first; Delphi frame shapes fall back to d7_frames_bounds."""
    try:
        return _graph_bounded_body(pe, address, upper, profile=profile, finally_handlers=finally_handlers)
    except engine.LinkFailure as exc:
        if profile != 'recovery' or not str(exc).startswith(FRAME_FALLBACK):
            raise
    code, fields, _ = d7_frames_bounds.bounded(pe, address, upper, finally_handlers)
    return code, fields


_read_carrier = engine.read_carrier
_unique_bindings = engine.unique_bindings
_current = {}
_project = {}


def read_carrier(item):
    image, text, entries = _read_carrier(item)
    _current['image'] = image
    return image, text, entries


def unique_bindings(entries, names):
    """Exact unique names, extended by the OSW evidence rules for the carrier just read."""
    known = _unique_bindings(entries, names)
    image = _current.get('image')
    if image is None:
        return known
    if 'value' not in _project:
        _project['value'] = json.loads((PROJECT / 'project.json').read_bytes())
    extra = dict(osw.renamed_name_bindings(entries, names))
    extra.update(osw.class_header_bindings(image, engine.NATIVE)[0])
    extra.update(osw.installed_symbol_bindings(entries, image, engine.NATIVE, _project['value'])[0])
    return {**extra, **known}


inputs.carrier_inventory = carrier_inventory
recovery_scan.carrier_inventory = carrier_inventory
engine.bounded_body = bounded_body
engine.read_carrier = read_carrier
engine.unique_bindings = unique_bindings


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    recovery_scan.arguments(parser)
    parser.add_argument('--remote', default='origin')
    parser.add_argument('--main', default='main')
    args = parser.parse_args()
    from recovery_coordination import Repository
    sys.exit(recovery_scan.scan(args, Repository(ROOT, args.remote, args.main)) or 0)
