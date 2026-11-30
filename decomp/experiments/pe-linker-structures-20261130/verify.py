"""Linker structures from the typed description: render, bind, replay into the whole image, edit.

    python decomp/experiments/pe-linker-structures-20261130/verify.py [--install]

1. Pins (inputs-sha256.json) and both references (DRM-free primary, Steam historical) by SHA-256.
2. Both variants of the description render every structure equal to its reference: PE headers, import, export
   and TLS directories, the TLS relocation block and the file-alignment padding of every section. The DRM-free
   header also equals the accepted Steam-to-DRM-free transformation (drm-free-reference-20261127/verify.py).
3. Layout facts are bound to independent evidence: section sizes to the build manifest, every symbol to native
   bytes and accepted Pascal declarations, the import directory to the accepted layout of pe-import-layout-20261124.
4. Fresh Delphi 7 link (oracle.py): the same rules reproduce a newly linked program's structures.
5. Replay: every selected byte is inverted in the opaque template, the new and composed chunks are assembled
   with NASM and must give the native bytes, so no selected byte comes from the template.
6. Edits: each one-line edit of the description changes exactly the expected bytes of the rendered image.
With --install, writes the chunk sources, adds the rows to the manifest (packed) and writes proof.json.
"""
import argparse
from collections import Counter
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import producer as p
from physical import owners

sys.path.insert(0, str(p.ROOT / 'tools'))
from project_manifest import pack, encode  # noqa: E402

# one-line edits of the description and the file offsets they must change, per variant
EDITS = [
    ('stack commit', 'stack_commit = 0xF00000', 'stack_commit = 0x4000', {'drm-free': [0x165, 0x166], 'steam': [0x165, 0x166]}),
    ('linker timestamp', 'timestamp = 0x2A425E19', 'timestamp = 0x2A425E1A', {'drm-free': [0x108], 'steam': [0x108]}),
    ('linker version', 'linker_version = "2.25"', 'linker_version = "2.26"', {'drm-free': [0x11B], 'steam': [0x11B]}),
    ('export name', '"AmdPowerXpressRequestHighPerformance", "SFEncodeDT"]',
     '"AmdPowerXpressRequestHighPerformance", { name = "SFEncodeDX", symbol = "SFEncodeDT" }]',
     {'drm-free': [0x500493], 'steam': [0x500493]}),
    ('TLS index symbol', '"SysInit.TlsIndex" = 0x8F20B4', '"SysInit.TlsIndex" = 0x8F20B8', {'drm-free': [0x500608], 'steam': [0x500608]}),
    ('.tls content size', '".tls" = 0x2C', '".tls" = 0x30', {'drm-free': [0x2C8, 0x500604], 'steam': [0x2C8, 0x500604]}),
    ('DLL spelling', 'dll = "PowrProf.dll"', 'dll = "POWRPROF.dll"',
     {'drm-free': [0x5002C9, 0x5002CA, 0x5002CB, 0x5002CD, 0x5002CE, 0x5002CF],
      'steam': [0x5002C9, 0x5002CA, 0x5002CB, 0x5002CD, 0x5002CE, 0x5002CF]}),
    ('.rdata attributes', 'name = ".rdata"\ncharacteristics = ["CNT_INITIALIZED_DATA", "MEM_SHARED", "MEM_READ"]',
     'name = ".rdata"\ncharacteristics = ["CNT_INITIALIZED_DATA", "MEM_SHARED", "MEM_READ", "MEM_WRITE"]',
     {'drm-free': [0x30F], 'steam': [0x30F]}),
    ('program entry', '"engine" = 0x8F1A08', '"engine" = 0x8F1A0C', {'drm-free': [0x128], 'steam': []}),
    ('reserved record', '[reserved_record]                        # the Delphi 7 linker writes one unnamed record after the last section:\ncharacteristics = ["CNT_INITIALIZED_DATA", "MEM_SHARED", "MEM_READ"]',
     '[reserved_record]                        # the Delphi 7 linker writes one unnamed record after the last section:\ncharacteristics = ["CNT_INITIALIZED_DATA", "MEM_SHARED", "MEM_READ", "MEM_WRITE"]',
     {'drm-free': [0x387], 'steam': []}),
    ('unused symbol', '\n[layout.symbols]\n', '\n[layout.symbols]\n"Unused.Symbol" = 0x401000\n', {'drm-free': [], 'steam': []}),
]


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, p.ROOT / path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def rendered(reader, variant, text=None):
    out = {}
    for region in p.image(reader, variant, text).regions():
        for k, b in enumerate(region.data):
            p.require(out.setdefault(region.file_offset + k, b) == b, 'Overlapping structures')
    return out


def check_references(reader):
    references = {'steam': (p.STEAM, p.STEAM_SHA), 'drm-free': (p.PRIMARY, p.PRIMARY_SHA)}
    images, covered = {}, {}
    for variant, (path, expected) in references.items():
        native = reader(path)
        p.require(p.digest(native) == expected, 'Reference differs: ' + path)
        images[variant] = native
        for region in p.image(reader, variant).regions():
            p.require(native[region.file_offset:region.end] == region.data, '%s differs in %s' % (region.name, variant))
            covered[variant] = covered.get(variant, 0) + len(region.data)
    drm = load('decomp/experiments/drm-free-reference-20261127/verify.py', 'drm_free_reference')
    stripped, _ = drm.strip_wrapper(images['steam'])
    free = p.image(reader, 'drm-free').headers().data
    p.require(stripped[:len(free)] == free, 'DRM-free header differs from the accepted transformation')
    steam = p.image(reader, 'steam').headers().data
    edited = sum(a != b for a, b in zip(free, steam))
    p.require(edited == 19, 'Header variants differ in other than the 19 wrapper bytes')
    return images, dict(covered_bytes=covered, header_bytes_steam_vs_primary=edited)


def check_layout(reader, images):
    img = p.image(reader, 'drm-free')
    native = images['drm-free']
    manifest = json.loads(reader(p.REC + 'project.json'))
    rows = {s['name']: s for s in manifest['sections']}
    for s in img.sections:
        r = rows[s['name']]
        p.require((r['va'], r['virtual_size'], r['raw_offset'], r['raw_size']) ==
                  (img.base + s['va'], s['vsize'], s['raw'], s['rsize']), 'Build layout differs: ' + s['name'])

    def at(va):
        s = next(s for s in img.sections if s['va'] <= va - img.base < s['va'] + s['vsize'])
        return s, s['raw'] + va - img.base - s['va']

    sym = img.symbols
    section, offset = at(sym['engine'])
    p.require(section['name'] == 'CODE' and native[offset:offset + 3] == b'\x55\x8b\xec', 'Program block prologue')
    section, offset = at(sym['SysInit.TlsIndex'])
    p.require(section['name'] == 'DATA' and native[offset:offset + 4] == b'\xff\xff\xff\xff', 'TlsIndex: Integer = -1')
    ledger = {f['va']: f for f in json.loads(reader('recovery/accepted.json'))['functions']}
    p.require(sym['SFEncodeDT'] in ledger, 'SFEncodeDT is not an accepted body')
    unit = reader(p.REC + 'pascal-game-template-bodies-76-20261123/GB00873690.pas').decode('ascii')
    p.require('function SFEncodeDT(' in unit, 'SFEncodeDT declaration')
    tls = reader(p.REC + 'pascal-game-template-bodies-82-20261123/GB00407D08.pas').decode('ascii')
    p.require('dep_%08X: Integer' % sym['SysInit.TlsIndex'] in tls, 'Accepted TLS access binds TlsIndex')
    init = reader(p.REC + 'pascal-game-template-bodies-42-20261123/GB008D0254.pas').decode('ascii')
    for name in ('NvOptimusEnablement', 'AmdPowerXpressRequestHighPerformance'):
        section, _ = at(sym[name])
        p.require(section['name'] == 'BSS' and 'dep_%08X := 1;' % sym[name] in init, 'Exported flag ' + name)
    layout = load('decomp/experiments/pe-import-layout-20261124/layout.py', 'pe_import_layout')
    inventory = json.loads(reader('decomp/reference/pe_inventory.json'))['imports']
    groups = [(row['dll'], [s['name'] for s in row['symbols']]) for row in inventory]
    p.require(layout.render(groups, img.import_rva) == img.imports_data, 'Accepted import layout differs')
    return dict(sections=len(img.sections), symbols=len(sym), imports=sum(len(f) for _, f in groups))


def check_edits(reader):
    text = reader(p.DESCRIPTION).decode('utf-8')
    base = {v: rendered(reader, v) for v in ('drm-free', 'steam')}
    results = []
    for name, old, new, expected in EDITS:
        p.require(text.count(old) == 1, 'Edit anchor not unique: ' + name)
        edited = text.replace(old, new)
        for variant, offsets in expected.items():
            after = rendered(reader, variant, edited)
            p.require(after.keys() == base[variant].keys(), 'Edit moved structures: ' + name)
            changed = sorted(k for k in after if after[k] != base[variant][k])
            p.require(changed == offsets, 'Edit %s changed %s, expected %s' % (name, [hex(c) for c in changed], [hex(o) for o in offsets]))
        results.append(name)
    return results


def replay(reader, native, current):
    installed = any(row.get(p.TAG) == p.MODULE for row in current['chunks'])
    prior = p.prior_manifest(reader, current) if installed else current
    changes, added, fields = p.plan(reader, prior)
    groups = Counter()
    poisoned = bytearray(reader(p.REC + 'opaque.bin'))
    p.require(p.digest(poisoned) == prior['opaque_sha256'], 'Opaque template differs from the manifest')
    for name, row, source, data in added:
        a = row['file_offset']
        p.require(native[a:a + len(data)] == data, 'Native bytes differ: ' + name)
        poisoned[a:a + len(data)] = bytes(x ^ 255 for x in data)
        groups[name] += len(data)
    for off, symbol, role, data, asm in fields:
        p.require(native[off:off + len(data)] == data, 'Native bytes differ: ' + symbol)
        poisoned[off:off + len(data)] = bytes(x ^ 255 for x in data)
        groups[role] += len(data)
    with tempfile.TemporaryDirectory(prefix='pelinker30-') as tmp:
        stage = Path(tmp)
        (stage / 'opaque.bin').write_bytes(poisoned)
        jobs = [(row, source) for _, row, _, source in changes] + [(row, source) for _, row, source, _ in added]
        for row, source in jobs:
            path = stage / row['source']
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(source)
            out = stage / 'chunk.bin'
            subprocess.run([str(p.ROOT / p.REC / 'tools/nasm.exe'), '-O0', '-f', 'bin', path.name, '-o', str(out)],
                           cwd=path.parent, check=True, capture_output=True)
            start = row['file_offset']
            p.require(out.read_bytes() == native[start:start + row['size']], 'Poisoned chunk mismatch: ' + row['source'])
    return prior, changes, added, groups


def main(install):
    reader = p.read
    p.pins(reader)
    images, references = check_references(reader)
    layout = check_layout(reader, images)
    sys.path.insert(0, str(p.HERE))
    import oracle as fresh
    fresh_link = fresh.run(reader)
    edits = check_edits(reader)
    native = images['steam']
    current = json.loads(reader(p.REC + 'project.json'))
    p.require(p.digest(native) == current['original_sha256'], 'Wrong baseline')
    prior, changes, added, groups = replay(reader, native, current)
    report = dict(module=p.MODULE, native_sha256=p.STEAM_SHA, primary_sha256=p.PRIMARY_SHA,
                  description_sha256=p.digest(reader(p.DESCRIPTION)), physical_bytes=sum(groups.values()),
                  groups=dict(sorted(groups.items())), chunks=[c[2] for c in changes],
                  rows=[dict(source=r['source'], row_sha256=p.row_hash(r)) for _, r, _, _ in added],
                  references=references, layout=layout, oracle=fresh_link, edits=edits)
    new = {old['source']: row for old, row, _, _ in changes}
    result = dict(prior, chunks=[new.get(row['source'], row) for row in prior['chunks']] + [r for _, r, _, _ in added])
    if install:
        p.require(prior is current, 'Linker structures already installed')
        for _, row, _, source in changes:
            (p.ROOT / p.REC / row['source']).parent.mkdir(exist_ok=True)
            (p.ROOT / p.REC / row['source']).write_bytes(source)
        for _, row, source, _ in added:
            (p.ROOT / p.REC / row['source']).parent.mkdir(exist_ok=True)
            (p.ROOT / p.REC / row['source']).write_bytes(source)
        (p.HERE / 'proof.json').write_bytes(encode(report))
        (p.ROOT / p.REC / 'project.json').write_bytes(encode(result))
        pack(p.ROOT / p.REC)
        current = result
    if prior is not current:  # installed: the inventory adapter must account for exactly the replayed bytes
        p.require(json.loads(reader(p.EXP + 'proof.json')) == report, 'Different linker structure proof')
        inventory = owners(reader, current, native)
        p.require(sum(o['size'] for o in inventory) == report['physical_bytes'], 'Physical inventory total differs')
    print(json.dumps(dict(physical_bytes=report['physical_bytes'], groups=report['groups'], chunks=len(changes),
                          rows=len(added), oracle=fresh_link, edits=len(edits), installed=prior is not current)))
    return report, result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
