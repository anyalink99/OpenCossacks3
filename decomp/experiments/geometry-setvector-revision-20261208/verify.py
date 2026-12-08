"""Source revision v1 (no credit): native 0x4A225C as GLScene Geometry's SetVector(var v : TVector; const x, y, z : Single; w : Single = 0).

    python decomp/experiments/geometry-setvector-revision-20261208/verify.py            # check
    python decomp/experiments/geometry-setvector-revision-20261208/verify.py --freeze   # first install only (resource claim, --maintenance)

The accepted row 0x4A225C (30 B) is installed by save-replay-15 as the recovery-named C3 routine
`C3TerrainDeps.MakeHeights(X, Y, Z, W: Single; var Value: TVector4)` over the invented record TVector4. The same bytes
are the GLScene 0.9.1 routine `SetVector(var v : TVector; const x, y, z : Single; w : Single = 0)` of the real unit
Geometry (pascal-glscene-math/2003/Geometry.pas line 1495, interface line 454), the carrier whose neighbouring
overloads 0x4A2224 .. 0x4A22B4 (PointMake, PointMake, SetVector(av, w), SetVector(vSrc), MakePoint) are already
installed by glscene-math-2003 in the source order of that unit. The revision compiles the pinned carrier of
geometry-more-2003-20261117 (same sources, same settings), identifies the body by its detailed-MAP public
(Geometry.SetVector, ordinal 5 by address) and its MAP line numbers (all inside the declaration's source lines), proves
it with the strict body proof and the fixed-slot replay, and installs it as a layer of that carrier that declares the
retired row in `source_revision` (schema 1). The proof of geometry-more-20261117 is the model; the ownership and
install steps are those of the XClouds3 revision (game-template-bodies-XClouds3-20261207).

Overload identity (recorded in proof.json `overloads`): every other SetVector overload the carrier compiles differs
from the native body (size or bytes), so the native address identifies exactly one overload declaration.
"""
import argparse
import collections
import copy
import dataclasses
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Geometry revision proof requires assertions')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(D / 'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols, bounded_body
from address_link import prove_body, replay_link, decode, sha
from library_batch import map_entries

MODULE = 'geometry-setvector-revision-20261208'
CARRIER = 'geometry-more-2003-20261117'  # installed layer whose settings and pinned sources this revision shares
COUNT, BYTES = 1, 30
PROOF = 'decomp/experiments/geometry-setvector-revision-20261208/proof.json'
DRM_FREE = D / 'game-g/cossacks.exe'
CLAIM = ('Exact GLScene Geometry body (source revision of a recovery-named C3 row); fresh MAP/CFG/link proof; '
         'native dependencies retain ownership; edited behavior pending')


def read(path):
    return json.loads(path.read_bytes())


def encoded(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def keyed_entries(text, pe):
    groups = collections.defaultdict(list)
    for row in map_entries(text, pe):
        groups[(row['segment'], row['symbol'])].append(row)
    return {(segment, symbol, ordinal): row['address']
            for (segment, symbol), rows in groups.items()
            for ordinal, row in enumerate(sorted(rows, key=lambda item: item['address']))}


def line_table(text, pe, unit):
    section = re.search(r'(?is)Line numbers for ' + re.escape(unit) + r'\([^\n]+\).*?(?=\nLine numbers for |\Z)', text)
    assert section, unit
    base = pe.OPTIONAL_HEADER.ImageBase + next(s.VirtualAddress for s in pe.sections if s.Characteristics & 0x20)
    return [(base + int(off, 16), int(line)) for line, off in
            re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})', section[0])]


def source_owner(row, source, lines, at, size):
    lo, hi = row['source_lines']
    fragment = '\n'.join(source.splitlines()[lo-1:hi-1])
    clean = re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|//[^\n]*', '', fragment)
    assert source.splitlines()[lo-1].strip() == row['prototype']
    assert re.match(r'(?i)\s*(?:function|procedure)\s+' + re.escape(row['symbol'].split('.')[-1]) + r'\b', row['prototype'])
    assert re.search(r'\bbegin\b', clean, re.I)
    assert re.search(r'\bend\s*;', clean, re.I)
    assert not re.search(r'\b(?:asm|assembler|forward|external)\b|\bAssert\s*\(', clean, re.I)
    assert len(re.findall(r'(?i)(?:^|\n)\s*(?:function|procedure)\s', clean)) == 1  # one declaration in the span
    owned = [line for address, line in lines if at <= address < at + size]
    assert owned and all(lo <= line < hi for line in owned), (row['symbol'], owned, lo, hi)
    return {'file': row['unit'] + '.pas', 'line_start': lo, 'line_end': hi,
            'prototype': row['prototype'], 'map_lines': sorted(set(owned))}


def interface_declaration(source, prototype):
    """The interface declaration of the implemented overload: exactly one interface line equals the implementation
    prototype followed by `overload;` (the carrier's interface spelling)."""
    head = source.split('\nimplementation', 1)[0]
    want = prototype + ' overload;'
    hits = [n + 1 for n, line in enumerate(head.splitlines()) if line.strip() == want]
    assert len(hits) == 1, hits
    return hits[0]


def sources(layer):
    rows = {}
    for item in layer['sources']:
        path = D / 'recovered' / item['path']
        assert sha(path.read_bytes()) == item['sha256'], item['path']
        rows[item['path']] = item['sha256']
    return rows


def inputs(carrier):
    paths = {EXP / 'selection.json', EXP / 'verify.py', EXP / 'README.md'}
    paths.update(D / 'recovered' / k for k in sources(carrier))
    for module in list(sys.modules.values()):
        value = getattr(module, '__file__', None)
        if value:
            q = Path(value).resolve()
            if q.suffix == '.py' and q.is_relative_to(D.resolve()):
                paths.add(q)
    return {q.resolve().relative_to(D.resolve()).as_posix(): sha(q.read_bytes()) for q in sorted(paths)}


def retired_rows(manifest, revises):
    return [(layer, r) for layer in manifest['pascal_layers'] if layer.get('origin') == 'recovered_pascal'
            for r in layer['functions'] if (layer.get('module'), r['va']) in revises]


def prove(selection, manifest, native, index, freeze):
    assert len(selection) == COUNT
    revises = {(x['revises'], x['va']) for x in selection}
    carrier = [layer for layer in manifest['pascal_layers'] if layer.get('module') == CARRIER]
    assert len(carrier) == 1
    carrier = carrier[0]
    accepted = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']}
    retired = retired_rows(manifest, revises)
    assert len(retired) == (COUNT if freeze else 0)
    drm_free = p.load_pe(DRM_FREE.read_bytes())
    results, overloads = [], []
    with tempfile.TemporaryDirectory(prefix='geometry-setvector-', dir=ROOT / '.local') as tmp:
        scratch = Path(tmp)
        dest = scratch / '2003'
        dest.mkdir()
        for path in sources(carrier):
            shutil.copyfile(D / 'recovered' / path, dest / Path(path).name)
        settings = p.settings_for(manifest, '2003')
        settings.update(entry_point=carrier['entry_point'], output_image=carrier['output_image'])
        compile_pascal(scratch, settings)
        compiled = p.load_pe((dest / 'build' / carrier['output_image']).read_bytes())
        text = (dest / 'build' / (Path(carrier['entry_point']).stem + '.map')).read_text(errors='replace')
        symbols = code_symbols(text, compiled, 'Geometry')
        mapped = keyed_entries(text, compiled)
        lines = line_table(text, compiled, 'Geometry')
        source = (dest / 'Geometry.pas').read_text(encoding='latin1')
        for row in selection:
            va, size, at = row['va'], row['size'], row['compiled_va']
            assert row['unit'] == 'Geometry' and row['label'] == '2003' and row['symbol'] == row['map_key'][1]
            assert tuple(row['map_key']) in mapped and mapped[tuple(row['map_key'])] == at
            assert index['ranges'][str(va)]['chunks'] == [{'start': va, 'end': va + size}]
            assert va in accepted and accepted[va]['ranges'] == [[va, va + size]]
            code, graph = bounded_body(compiled, at, symbols[at]['upper_bound'], profile='recovery')
            raw, native_graph = bounded_body(native, va, va + size, profile='recovery')
            assert len(code) == len(raw) == size
            assert p.image_bytes(drm_free, va, size) == raw  # the DRM-free release holds the same bytes
            owner = source_owner(row, source, lines, at, size)
            owner['interface_line'] = interface_declaration(source, row['prototype'])
            patches = prove_body(code, at, compiled, raw, va, native, {}, spans=[])
            link = dict(schema=1, native_va=va, compiled_va=at, size=size,
                        compiled_sha256=sha(code), native_sha256=sha(raw),
                        instruction_sizes=[i.size for i in decode(code, at)], patches=patches,
                        compiled_finally_handlers=[])
            assert replay_link(code, at, compiled, va, link) == raw
            if freeze:
                (layer, old), = retired
                assert old['va'] == va and old['size'] == size and old['baseline_sha256'] == sha(raw)
            # overload identity: no other compiled overload of the name reproduces the native body
            for key, other in sorted(mapped.items()):
                if key[:2] == tuple(row['map_key'][:2]) and other != at:
                    try:
                        body, _ = bounded_body(compiled, other, symbols[other]['upper_bound'], profile='recovery')
                    except Exception as error:  # an unbounded body cannot be this one either
                        overloads.append(dict(ordinal=key[2], compiled_va=other, equal=False, reason=type(error).__name__))
                        continue
                    same = len(body) == size and body == raw
                    assert not same, key
                    overloads.append(dict(ordinal=key[2], compiled_va=other, equal=False, size=len(body)))
            results.append(dict(va=va, size=size, label=row['label'], unit=row['unit'], symbol=row['symbol'],
                                name='SetVector_%08X' % va, map_key=row['map_key'], compiled_va=at,
                                source_owner=owner, compiled_hex=code.hex(), native_hex=raw.hex(),
                                compiled_graph=[dataclasses.asdict(q) for q in graph],
                                native_graph=[dataclasses.asdict(q) for q in native_graph],
                                boundaries=[], link_proof=link, indexed_bytes=size, outside_index_bytes=0,
                                revises=row['revises'], retired_name=row['retired_name'], status='full_pascal_exact'))
    assert len(overloads) == 7  # the carrier compiles eight SetVector overloads
    return results, overloads, carrier, revises


def ownership(results, manifest, revises):
    spans = [(q['va'], q['va'] + q['size']) for q in results]
    vas = {q['va'] for q in results}
    assert len(vas) == len(results) == COUNT and sum(q['size'] for q in results) == BYTES
    overlaps = lambda lo, hi: any(lo < b and a < hi for a, b in spans)
    for layer in [manifest['pascal']] + manifest['pascal_layers']:
        if layer.get('module') != MODULE:
            for q in layer.get('functions', []):
                if layer.get('origin') == 'recovered_pascal' and (layer.get('module'), q['va']) in revises:
                    continue  # the accepted row this revision retires (dropped from its layer at install)
                assert not overlaps(q['va'], q['va'] + q['size']), hex(q['va'])
    for q in read(ROOT / 'recovery/accepted.json')['functions']:
        if q['va'] in vas:
            assert all(any(a <= lo and hi <= b for a, b in spans) for lo, hi in q['ranges']), hex(q['va'])
        else:
            for lo, hi in q['ranges']:
                assert not overlaps(lo, hi), hex(q['va'])


def install(results, manifest, carrier, revises, native, write):
    path = D / 'recovered/project.json'
    functions = []
    for q in results:
        offset = native.get_offset_from_rva(q['va'] - manifest['image_base'])
        functions.append(dict(baseline_sha256=q['link_proof']['native_sha256'], file_offset=offset,
                              indexed_bytes=q['indexed_bytes'], instructions=len(q['link_proof']['instruction_sizes']),
                              link_proof=q['link_proof'], name=q['name'], size=q['size'], unit=q['unit'], va=q['va']))
    layer = {k: copy.deepcopy(v) for k, v in carrier.items() if k != 'functions'}
    layer.update(module=MODULE, claim=CLAIM, functions=functions,
                 source_revision=dict(schema=1, retires=[dict(module=k, va=va) for k, va in sorted(revises, key=lambda x: x[1])]))
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if write:
        assert not old
        for (owner, row), new in zip(retired_rows(manifest, revises), functions):
            assert row['file_offset'] == new['file_offset'] and row['baseline_sha256'] == new['baseline_sha256']
        for q in manifest['pascal_layers']:
            if q.get('origin') == 'recovered_pascal' and q.get('module') != MODULE:
                q['functions'] = [r for r in q['functions'] if (q.get('module'), r['va']) not in revises]
        manifest['pascal_layers'].append(layer)
        path.write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert not retired_rows(manifest, revises)
        assert old == [json.loads(json.dumps(layer))]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    args = parser.parse_args()
    selection = read(EXP / 'selection.json')
    native, index, manifest, pins = p.inputs()
    carrier = [layer for layer in manifest['pascal_layers'] if layer.get('module') == CARRIER][0]
    before = inputs(carrier)
    if not args.freeze:
        pinned = read(EXP / 'inputs-sha256.json')
        assert all(sha((D / k).read_bytes()) == v for k, v in pinned.items())
    results, overloads, carrier, revises = prove(selection, manifest, native, index, args.freeze)
    ownership(results, manifest, revises)
    after = inputs(carrier)
    assert all(after[k] == v for k, v in before.items())
    if not args.freeze:
        assert {k for k in after if k.startswith(('toolchain/', 'experiments/' + MODULE + '/', 'recovered/'))} <= set(pinned)
    report = dict(schema=1, module=MODULE, functions=results, overloads=overloads, count=len(results),
                  accepted_count=COUNT, indexed_bytes=sum(q['indexed_bytes'] for q in results), full_native_bytes=BYTES,
                  outside_index_bytes=0, carrier=CARRIER, sources=sources(carrier),
                  pins={k: v for k, v in pins.items() if k != 'manifest_sha256'},
                  drm_free_sha256=sha(DRM_FREE.read_bytes()),
                  source_edit_completed=False, behavior_tested=False, full_image_tested=False)
    report = json.loads(encoded(report))
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        install(results, manifest, carrier, revises, native, True)
        (EXP / 'proof.json').write_bytes(encoded(report))
        (EXP / 'inputs-sha256.json').write_bytes(encoded(after))
    else:
        install(results, manifest, carrier, revises, native, False)
        assert read(EXP / 'proof.json') == report
    print(json.dumps(dict(passed=True, functions=COUNT, bytes=BYTES, overloads_differing=len(overloads),
                          behavior_tested=False)), flush=True)


if __name__ == '__main__':
    main()
