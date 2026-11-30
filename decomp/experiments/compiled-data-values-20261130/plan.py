"""Pair unowned native DATA objects with the compiled objects of installed layers and derive their fields.

Reuses the layer list, patch list and carrier compiler of compiled-typeinfo-tails-20261130 (SHA-pinned), and
adds the layer's detailed MAP, which fixes each compiled object's extent (data.symbols).
"""
import importlib.util
from pathlib import Path
import shutil
import sys
import tempfile

import data as dt

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
TAILS = HERE.parent / 'compiled-typeinfo-tails-20261130'


sys.path.insert(0, str(TAILS))
import describe as dsc  # noqa: E402
_spec = importlib.util.spec_from_file_location('_compiled_typeinfo_tails_plan', TAILS / 'plan.py')
tails = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(tails)
layers = tails.layers
patches = tails.patches
Placements = tails.Placements


def compile_layer(settings, scratch):
    """Fresh compile of one layer; returns (image bytes, detailed MAP text); the workspace is removed."""
    rc = tails.carriers()
    home = Path(tempfile.mkdtemp(prefix='d', dir=scratch))
    try:
        work = home / 'w'
        compiled, mp = rc.compile_workspace(work, settings)
        image = (work / settings['source_directory'] / 'build' / settings['output_image']).read_bytes()
        text = Path(mp).read_text(encoding='latin-1')
    finally:
        shutil.rmtree(home, ignore_errors=True)
    return image, text


def derive(native, place, lkey, functions, image, map_text, targets):
    """{native object start: [(name, extent, rows, refused, pairing)]} for the targets read by this layer.

    targets: set of native DATA addresses that may start an object. rows: (relative offset, width, model).
    """
    compiled = dsc.Image(image)
    start, size, raw, _ = dt.data_section(compiled)
    syms = dt.symbols(map_text)
    relocs = dt.relocations(compiled)
    addresses, conflicts = tails.address_map(functions)

    def resolve_address(value):
        if value not in addresses:
            return None
        nt, fname, how = addresses[value]
        return place.add('addr@%08x' % nt, nt, [how, lkey, fname, value])
    out = {}
    for ct, (nt, fname, how) in sorted(addresses.items()):
        if how != 'patch':
            continue
        if nt not in targets or not start <= ct < start + size:
            continue
        off = ct - start
        if off not in syms:
            continue
        name, extent = syms[off]
        if off + extent > size:
            continue
        key = place.add('data:%s@%08x' % (name, nt), nt, ['patch', lkey, fname, ct])
        try:
            rows, refused = dt.model(compiled, ct, extent, name, relocs, resolve_address, key)
        except ValueError:
            continue
        out[nt] = (name, extent, rows, refused, dict(layer=lkey, compiled=ct, symbol=name, via=place.via[key]))
    return out


def replay(native, installed, pairings, images):
    """Derive the paired objects again, layer by layer in sorted key order (the order verify.py uses)."""
    place = Placements(native, {})
    records = {}
    for key in sorted({q['layer'] for q in pairings.values()}):
        targets = {int(c, 16) for c, q in pairings.items() if q['layer'] == key}
        image, map_text = images[key]
        got = derive(native, place, key, installed[key][1], image, map_text, targets)
        for c in targets:
            if c in got and got[c][4] == pairings['%08x' % c]:
                records[c] = got[c]
    return records, place


def fields(native, records, place, usable, exe):
    """Selected fields [file offset, symbol, role, width, model, layer] and mismatches.

    A plain byte run is cut to its maximal sub-runs whose bytes are all usable (unowned, outside reservations,
    not yet selected); a pointer cell is kept whole or not at all. Each kept field must equal the native bytes.
    """
    selected, mismatch, taken = [], [], set()
    for nt in sorted(records):
        name, extent, rows, refused, pairing = records[nt]
        for rel, width, m in rows:
            va = nt + rel
            off = native.off(va, width)
            if m[0] == 'bytes':
                raw = bytes.fromhex(m[1])
                k = 0
                while k < width:
                    if not usable(off + k, 1) or off + k in taken:
                        k += 1
                        continue
                    j = k
                    while j < width and usable(off + j, 1) and off + j not in taken:
                        j += 1
                    piece = ['bytes', raw[k:j].hex()]
                    row = [off + k, 'data.%s@%08x+%d' % (name, nt, rel + k), 'bytes', j - k, piece, pairing['layer']]
                    (selected if exe[off + k:off + j] == raw[k:j] else mismatch).append(row)
                    if exe[off + k:off + j] == raw[k:j]:
                        taken.update(range(off + k, off + j))
                    k = j
            else:
                if not usable(off, width) or any(x in taken for x in range(off, off + width)):
                    continue
                data, _ = dt.encode(m, place.cells, width)
                row = [off, 'data.%s@%08x+%d' % (name, nt, rel), 'pointer', width, m, pairing['layer']]
                (selected if exe[off:off + width] == data else mismatch).append(row)
                if exe[off:off + width] == data:
                    taken.update(range(off, off + width))
    return sorted(selected), mismatch
