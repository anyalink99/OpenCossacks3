"""Three GLScene constructors installed through frame-aware bounds and OSW binding evidence.

    python decomp/experiments/osw-frame-constructors-20261122/verify.py [--install]
"""
import argparse
import json
from pathlib import Path
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from recovery_compile_group import base                                   # noqa: E402
from recovery_scan_inputs import BASELINE, names_and_bounds, digest      # noqa: E402
from recovery_carriers import compile_workspace, recipes                  # noqa: E402
from address_link import decode, prove_body, replay_link                 # noqa: E402
from recovery_seh import native_finally_handlers                          # noqa: E402
import d7_frames_bounds as frames                                         # noqa: E402
import recovery_osw_bindings as osw                                       # noqa: E402

PROJECT = ROOT / 'decomp/recovered'
SEED = 'glscene-osw-native-collections-20261121-01'
CHECKED = [ROOT / p for p in ('decomp/toolchain/c3/d7_frames_bounds.py', 'tools/recovery_osw_bindings.py',
                              'tools/recovery_carriers.py', 'decomp/toolchain/c3/address_link.py',
                              'decomp/reference/delphi_metadata.json')]


def read(path):
    return json.loads(path.read_bytes())


def run(install, refresh=False):
    native = base.engine.load_image()
    project = read(PROJECT / 'project.json')
    layers = project['pascal_layers']
    seed, = [l for l in layers if l.get('module') == SEED]
    settings = {k: v for k, v in seed.items() if k not in ('functions', 'module', 'claim', 'skipped')}
    cases = read(HERE / 'cases.json')
    index = read(ROOT / 'decomp/reference/native_ranges.json')
    ids, _, spans_index, _ = names_and_bounds()
    ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    mine = [l for l in layers if l.get('module') == HERE.name]
    assert not install or (not mine and not (HERE / 'proof.json').exists())
    occupied = [(f['va'], f['va'] + f['size']) for l in [project['pascal'], *layers] if l.get('module') != HERE.name
                for f in l['functions']]
    occupied.extend((a, b) for r in read(ROOT / 'recovery/accepted.json')['functions']
                    if ref not in r['proof_sources'] for a, b in r['ranges'])
    nh = tuple(native_finally_handlers(native))
    assert nh == (0x404D1C,)
    results, installations = [], []
    with tempfile.TemporaryDirectory(prefix='oc', dir=ROOT / '.local') as temp:
        compiled, map_path = compile_workspace(Path(temp) / 'w', settings)
        text = map_path.read_text(encoding='latin-1')
        work = Path(temp) / 'w'
        entries = base.map_entries(text, compiled)
        by_name = {}
        for e in entries:
            if e['segment'] == 1:
                by_name.setdefault(e['symbol'].casefold(), set()).add(e['address'])
        handler, = by_name['system.@handlefinally']
        # Evidence-carrying bindings; exact unique names override rule-derived ones.
        # This batch never serves as its own evidence.
        evidence_project = dict(project, pascal_layers=[l for l in layers if l.get('module') != HERE.name])
        rules = {}
        for kind, mapping in (('renamed_unique_name', osw.renamed_name_bindings(entries, ids)),
                              ('vmt_header_renamed_class', osw.class_header_bindings(compiled, native)[0]),
                              ('installed_proved_symbol', osw.installed_symbol_bindings(entries, compiled, native, evidence_project)[0]),
                              ('unique_name', base.engine.unique_bindings(entries, ids))):
            for a, b in mapping.items():
                rules[a] = (b, kind)
        rules[handler] = (nh[0], 'finally_runtime')
        known = {a: b for a, (b, _) in rules.items()}
        tops = sorted(a for v in by_name.values() for a in v)
        for case in cases:
            va, symbol, size = case['va'], case['symbol'], case['size']
            unit, method = symbol.split('.', 1)
            chunks = [(c['start'], c['end']) for c in index['ranges'][str(va)]['chunks']]
            assert chunks == [(va, va + size)], symbol
            assert not any(a < va + size and va < b for a, b in occupied), symbol
            assert not any(a < va + size and va < b and owner != va for a, b, owner in spans_index), symbol
            assert osw.rename(symbol) in {osw.rename(n) for n, v in ids.items() if va in v}, symbol
            ca, = by_name[symbol.casefold()]
            upper = min(a for a in tops if a > ca)
            code, _, cshape = frames.bounded(compiled, ca, upper, (handler,))
            raw, _, nshape = frames.bounded(native, va, va + size, nh)
            assert len(code) == len(raw) == size and cshape['constructor_pops'] == nshape['constructor_pops'], symbol
            source_path = next(s['path'] for s in settings['sources'] if Path(s['path']).stem.casefold() == unit.casefold())
            syntax = base.engine.declarations.source_index(work / source_path)
            lines = base.engine.line_tables(text, compiled)[unit.casefold()]
            source = base.engine.declarations.source_owner(syntax, lines, symbol.casefold(), ca, size)
            assert source['declaration'] == case['declaration'], source
            patches = prove_body(code, ca, compiled, raw, va, native, known, finally_handlers=nh)
            used = [dict(compiled=p['compiled_target'], native=p['native_target'], rule=rules[p['compiled_target']][1])
                    for p in patches if p['evidence'] == 'pinned_symbol_binding']
            instructions = decode(code, ca)
            proof = dict(schema=1, compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(code),
                         native_sha256=digest(raw), instruction_sizes=[i.size for i in instructions], patches=patches,
                         compiled_finally_handlers=[handler] if any(p['native_target'] == nh[0] for p in patches) else [])
            assert replay_link(code, ca, compiled, va, proof) == raw
            results.append(dict(proof, va=va, symbol=symbol, map_symbol=symbol, status='full_pascal_exact',
                                profile='ordinary', bounds=dict(compiled=cshape, native=nshape), bindings=used,
                                source=dict(source, path=source_path), indexed_bytes=size, outside_index_bytes=0,
                                code=code.hex(), native=raw.hex()))
            installations.append(dict(unit=unit, name=method, map_symbol=symbol, va=va, size=size, indexed_bytes=size,
                                      baseline_sha256=digest(raw), instructions=len(instructions), link_proof=proof,
                                      file_offset=native.get_offset_from_rva(va - project['image_base'])))
            occupied.append((va, va + size))
            print('proved', hex(va), size, symbol, [u['rule'] for u in used], flush=True)
    layer = dict(settings, module=HERE.name, functions=installations,
                 claim='Editable GLScene source; frame-aware bounds, OSW binding evidence, fresh MAP/CFG and strict replay.')
    total = sum(r['size'] for r in results)
    report = dict(module=HERE.name, accepted_count=len(results), full_native_bytes=total, indexed_bytes=total,
                  outside_index_bytes=0, functions=results, bounds_profile=frames.PROFILE,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest((ROOT / 'decomp/reference/native_ranges.json').read_bytes())),
                  source_edit_completed=False, runtime_tested=False)
    pins = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in (Path(__file__), HERE / 'cases.json', *CHECKED)}
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in settings['sources']})
    if install:
        layers.append(layer)
        (PROJECT / 'project.json').write_bytes(base.v.ENC(project))
        (HERE / 'proof.json').write_bytes(base.encode(report))
        (HERE / 'inputs-sha256.json').write_bytes(base.encode(pins))
    else:
        assert mine == [layer]
        assert report == read(HERE / 'proof.json')
        if refresh:   # inputs changed without changing the proof: record their current digests
            (HERE / 'inputs-sha256.json').write_bytes(base.encode(pins))
        assert pins == read(HERE / 'inputs-sha256.json')
    print('Fresh source bytes', total, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--refresh-pins', action='store_true')
    options = parser.parse_args()
    run(options.install, options.refresh_pins)
