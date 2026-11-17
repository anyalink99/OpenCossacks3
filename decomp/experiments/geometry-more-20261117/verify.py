"""Fresh Pascal/MAP/CFG/link proof for additional GLScene Geometry bodies."""
import argparse
import collections
import dataclasses
import hashlib
import json
import re
import shutil
import sys
import tempfile
from pathlib import Path

if sys.flags.optimize:
    raise RuntimeError('Geometry proof requires assertions')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(D / 'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import code_symbols, bounded_body
from address_link import prove_body, replay_link, decode, sha
from library_batch import map_entries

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

def inputs(selection):
    paths = [EXP / 'selection.json', EXP / 'verify.py',
             D / 'experiments/glscene-math-batch-20261025/pass03/report.json',
             D / 'experiments/glscene-math-batch-20261025/source-origins.json']
    for label in sorted({r['label'] for r in selection}):
        paths.append(D / 'experiments/glscene-math-batch-20261025' / ('layer-' + label + '.json'))
        src = D / 'recovered/pascal-glscene-math' / label
        paths.extend(sorted(src.glob('*')))
    return {x.relative_to(D).as_posix(): sha(x.read_bytes()) for x in paths if x.is_file() and x.suffix.lower() in ('.json', '.py', '.pas', '.dpr', '.inc')}

def source_owner(row, source, lines, at, size):
    lo, hi = row['source_lines']
    fragment = '\n'.join(source.splitlines()[lo-1:hi-1])
    clean = re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|//[^\n]*', '', fragment)
    assert source.splitlines()[lo-1].strip() == row['prototype']
    assert re.match(r'(?i)\s*(?:function|procedure)\s+' + re.escape(row['symbol'].split('.')[-1]) + r'\b', row['prototype'])
    assert re.search(r'\bbegin\b', clean, re.I)
    assert re.search(r'\bend\s*;', clean, re.I)
    assert not re.search(r'\b(?:asm|assembler|forward|external)\b|\bAssert\s*\(', clean, re.I)
    owned = [line for address, line in lines if at <= address < at + size]
    assert owned and all(lo <= line < hi for line in owned), (row['symbol'], owned, lo, hi)
    return {'file': row['unit'] + '.pas', 'line_start': lo, 'line_end': hi,
            'prototype': row['prototype'], 'map_lines': sorted(set(owned))}

def prove(selection, frozen=False):
    native, index, manifest, pins = p.inputs()
    old_layers = {label: read(D / 'experiments/glscene-math-batch-20261025' / ('layer-' + label + '.json'))
                  for label in sorted({r['label'] for r in selection})}
    accepted = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']}
    installed = {r['va']: r for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 for r in layer['functions']}
    selected = {r['va'] for r in selection}
    assert len(selected) == len(selection)
    results = []
    with tempfile.TemporaryDirectory(prefix='geometry-more-', dir=ROOT / '.local') as tmp:
        scratch = Path(tmp)
        for label in old_layers:
            layer = old_layers[label]
            src = D / 'recovered' / layer['source_directory']
            dest = scratch / label
            dest.mkdir()
            for item in layer['sources']:
                original = D / 'recovered' / item['path']
                assert sha(original.read_bytes()) == item['sha256']
                shutil.copyfile(original, dest / original.name)
            settings = p.settings_for(manifest, label)
            settings.update(entry_point='GeometryCatalogProbe.dpr', output_image='GeometryCatalogProbe.dll')
            compile_pascal(scratch, settings)
            compiled = p.load_pe((dest / 'build/GeometryCatalogProbe.dll').read_bytes())
            text = (dest / 'build/GeometryCatalogProbe.map').read_text(errors='replace')
            unit = 'Geometry' if label == '2003' else 'VectorGeometry'
            symbols = code_symbols(text, compiled, unit)
            mapped = keyed_entries(text, compiled)
            names = {q['address']: q['symbol'] for q in map_entries(text, compiled)}
            lines = line_table(text, compiled, unit)
            source = (dest / (unit + '.pas')).read_text(encoding='latin1')
            for row in [x for x in selection if x['label'] == label]:
                va, size, at = row['va'], row['size'], row['compiled_va']
                assert tuple(row['map_key']) in mapped and mapped[tuple(row['map_key'])] == at
                assert row['symbol'] == row['map_key'][1]
                assert index['ranges'][str(va)]['chunks'] == [{'start': va, 'end': va + size}]
                assert va not in accepted if frozen else va in accepted
                assert va not in installed if frozen else va in installed
                code, graph = bounded_body(compiled, at, symbols[at]['upper_bound'], profile='recovery')
                raw, native_graph = bounded_body(native, va, va + size, profile='recovery')
                assert len(code) == len(raw) == size
                owner = source_owner(row, source, lines, at, size)
                bindings, spans, boundaries = {}, [], []
                for boundary in row['boundaries']:
                    b = dict(boundary)
                    kind = b['kind']
                    ca = b['compiled_va']
                    na = b['native_va']
                    if kind in ('accepted_callee', 'same_batch_callee'):
                        assert names[ca] == b['symbol']
                        assert na in (accepted if kind == 'accepted_callee' else selected)
                        assert ca not in bindings or bindings[ca] == na
                        bindings[ca] = na
                    elif kind == 'typed_constant':
                        assert names[ca] == b['symbol']
                        assert p.image_bytes(compiled, ca, b['size']) == p.image_bytes(native, na, b['size'])
                        assert sha(p.image_bytes(compiled, ca, b['size'])) == b['sha256']
                        spans.append({'rebuilt': ca, 'native': na, 'size': b['size']})
                    elif kind == 'source_typed_adjacent_literal':
                        assert ca == at + size and na == va + size and b['type'] == 'Single' and b['value'] == 0
                        assert p.image_bytes(compiled, ca, 4) == p.image_bytes(native, na, 4) == bytes(4)
                        assert 'PointPlaneDistance' in '\n'.join(source.splitlines()[owner['line_start']-1:owner['line_end']-1])
                        spans.append({'rebuilt': ca, 'native': na, 'size': 4})
                    else:
                        raise ValueError('Unreviewed boundary: ' + kind)
                    boundaries.append(b)
                patches = prove_body(code, at, compiled, raw, va, native, bindings, spans=spans)
                link = dict(schema=1, native_va=va, compiled_va=at, size=size,
                            compiled_sha256=sha(code), native_sha256=sha(raw),
                            instruction_sizes=[i.size for i in decode(code, at)], patches=patches,
                            compiled_finally_handlers=[])
                assert replay_link(code, at, compiled, va, link) == raw
                results.append(dict(va=va, size=size, label=label, symbol=row['symbol'],
                                    map_key=row['map_key'], compiled_va=at, source_owner=owner,
                                    compiled_hex=code.hex(), native_hex=raw.hex(),
                                    compiled_graph=[dataclasses.asdict(q) for q in graph],
                                    native_graph=[dataclasses.asdict(q) for q in native_graph],
                                    boundaries=boundaries, link_proof=link, status='full_pascal_exact'))
    results.sort(key=lambda x: x['va'])
    assert all(a['va'] + a['size'] <= b['va'] for a, b in zip(results, results[1:]))
    assert all(not any(a < old_hi and old_lo < b
                       for a, b in [(x['va'], x['va'] + x['size']) for x in results]
                       for old_lo, old_hi in r['ranges'])
               for r in accepted.values() if r['va'] not in selected)
    assert all(not any(a < r['va'] + r['size'] and r['va'] < b for a, b in
                       [(x['va'], x['va'] + x['size']) for x in results])
               for r in installed.values() if r['va'] not in selected)
    return dict(schema=1, module='geometry-more-20261117', functions=results,
                count=len(results), indexed_bytes=sum(x['size'] for x in results),
                pins={k: v for k, v in pins.items() if k != 'manifest_sha256'},
                inputs=inputs(selection), source_edit_tested=False, runtime_tested=False)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--freeze', action='store_true')
    parser.add_argument('--refresh-uncommitted', action='store_true')
    args = parser.parse_args()
    assert not (args.freeze and args.refresh_uncommitted)
    selection = read(EXP / 'selection.json')
    before = inputs(selection)
    if not (args.freeze or args.refresh_uncommitted):
        assert before == read(EXP / 'inputs-sha256.json')
    report = prove(selection, args.freeze)
    assert inputs(selection) == before
    assert report['count'] == 22 and report['indexed_bytes'] == 991
    if args.freeze:
        assert not (EXP / 'proof.json').exists()
        (EXP / 'proof.json').write_bytes(encoded(report))
        (EXP / 'inputs-sha256.json').write_bytes(encoded(before))
    elif args.refresh_uncommitted:
        assert (EXP / 'proof.json').exists()
        (EXP / 'proof.json').write_bytes(encoded(report))
        (EXP / 'inputs-sha256.json').write_bytes(encoded(before))
    else:
        assert report == read(EXP / 'proof.json')
    print(json.dumps({'status': 'passed', 'functions': report['count'],
                      'indexed_bytes': report['indexed_bytes']}), flush=True)

if __name__ == '__main__':
    main()
