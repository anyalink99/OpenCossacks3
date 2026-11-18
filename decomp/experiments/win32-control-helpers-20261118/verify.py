"""Check full Delphi Win32 helpers and replay them at their native addresses."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent / 'win32-value-helpers-20261118'
spec = importlib.util.spec_from_file_location('_value_helpers', PARENT / 'verify.py')
parent = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parent)
from address_link import decode, image_bytes, replay_link
from graph_link import code_symbols
import rtl_catalog

D, ROOT, vcl, read, sha = parent.D, parent.ROOT, parent.vcl, parent.read, parent.sha
MODULE = 'win32-control-helpers'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
CARRIER = 'pascal-win32-control-helpers'
ENTRY = 'Win32ControlProbe.dpr'
ORIGINAL = {**parent.ORIGINAL, 'CommCtrl': parent.prior.ORIGINAL}
OBSERVATIONS = HERE.parent / 'native-index-audit-20261116/entries/entries.json'
CATALOG = D / 'reference/library_matches.json'
MAKE_LONG_PROOF = PARENT / 'proof.json'
IMPORTS = {
    'Windows.SendMessage': (('Windows.SendMessage', 'Windows.SendMessageA'), 0x408D2C,
                            'user32.dll', 'SendMessageA'),
    'CommCtrl.ImageList_ReplaceIcon': (('CommCtrl.ImageList_ReplaceIcon',), 0x43AA7C,
                                      'comctl32.dll', 'ImageList_ReplaceIcon'),
}


def check_ownership(index, manifest, methods):
    spans = {r['va']: r['va'] + r['size'] for r in methods}
    ordered = sorted(spans.items())
    assert len(spans) == len(methods)
    assert all(end <= next_va for (_, end), (next_va, _) in zip(ordered, ordered[1:]))

    def overlaps(lo, hi, va):
        return lo < spans[va] and va < hi

    for owner, row in index['ranges'].items():
        assert not any(overlaps(c['start'], c['end'], va)
                       for c in row['chunks'] for va in spans if int(owner) != va)
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(overlaps(r['va'], r['va'] + r['size'], va)
                           for r in layer['functions'] for va in spans)
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        va = row['va']
        if va in spans:
            assert REPORT in row['proof_sources'] and row['ranges'] == [[va, spans[va]]]
        else:
            assert not any(overlaps(lo, hi, target) for lo, hi in row['ranges'] for target in spans)


def native_rows(native, index, manifest, methods):
    check_ownership(index, manifest, methods)
    observations = {r['record_id']: r for r in read(OBSERVATIONS)['records']}
    rows = {}
    for method in methods:
        va, size, symbol = (method[k] for k in ('va', 'size', 'symbol'))
        assert symbol == method['unit'] + '.' + method['method']
        evidence = observations[method['observation_id']]
        assert evidence['source'] == 'idr' and evidence['classification'] == 'exact_indexed_entry'
        assert evidence['address'] == va and evidence['name'] == symbol
        assert evidence['valid_name'] and evidence['offset_consistent'] and evidence['index_owners'] == [va]
        assert index['ranges'][str(va)]['chunks'] == method['native_chunks'] == [dict(start=va, end=va+size)]
        raw, graph = vcl.prior.managed.bounded(native, va, va+size, 0)
        assert len(raw) == size and sha(raw) == method['native_sha256']
        rows[symbol] = dict(method, native=raw.hex(), native_graph=graph,
                            indexed_bytes=size, outside_index_bytes=0)
    return rows


def runtime_bound(compiled, map_text, at):
    code = next(section for section in compiled.sections if section.Characteristics & 0x20)
    base = compiled.OPTIONAL_HEADER.ImageBase + code.VirtualAddress
    points, ends = set(), set()
    for match in re.finditer(r'(?m)^\s*0001:([0-9a-fA-F]{8})[ \t]+([^\r\n]+)', map_text):
        start = base + int(match[1], 16)
        words = match[2].split()
        if len(words) == 1:
            points.add(start)
        elif 'M=System' in words:
            end = start + int(words[0], 16)
            if start <= at < end:
                ends.add(end)
    limit, = ends
    assert at in points
    return min([limit, *(p for p in points if at < p < limit)])


def prove(native, compiled, map_text, rows):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def address(*names):
        at, = {r['address'] for r in entries if r['symbol'] in names and r['segment'] == 1}
        return at

    terminal_names = {tuple(t) for row in rows.values() for t in row['terminals']}
    atlas = {r['symbol']: r for r in read(CATALOG)['matches']}
    make, = [r for r in read(MAKE_LONG_PROOF)['functions'] if r['symbol'] == 'Windows.MakeLong']
    terminals = {}
    symbols = {}
    for unit in ORIGINAL:
        symbols.update(code_symbols(map_text, compiled, unit, allow_methods=True))
    for kind, symbol in sorted(terminal_names):
        if kind == 'import_thunk':
            names, va, dll, entry = IMPORTS[symbol]
            at = address(*names)
            known, evidence = vcl.prior.terminals(compiled, native, {symbol: at}, dict(terminals=[
                dict(symbol=symbol, va=va, evidence=[
                    dict(kind='complete6byte_import_thunk_identity', dll=dll, entry=entry)])]))
            assert known == {at: va}
        else:
            assert kind == 'verified_body'
            at = address(symbol)
            if symbol == 'Windows.MakeLong':
                va, size, expected = make['va'], make['size'], make['native_sha256']
                basis = 'previously_accepted_win32_value_helper'
                limit = symbols[at]['upper_bound']
                code, graph = vcl.prior.managed.bounded(compiled, at, limit, 0)
                raw, native_graph = vcl.prior.managed.bounded(native, va, va+size, 0)
            else:
                old = atlas[symbol]
                assert old['proof'] == 'raw_and_complete_reference_free_cfg'
                va, size, expected = int(old['address'], 16), old['size'], old['code_sha256']
                basis = old['proof']
                limit = runtime_bound(compiled, map_text, at)
                assert at + size <= limit
                code, raw = image_bytes(compiled, at, size), image_bytes(native, va, size)
                for pe, body, root in ((compiled, code, at), (native, raw, va)):
                    ranges = []
                    for section in pe.sections:
                        start = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
                        ranges.append((start, start + section.Misc_VirtualSize))
                    assert rtl_catalog.cfg(body, root, ranges) == (True, [])
                graph = native_graph = dict(complete=True, external_references=[])
            assert code == raw and len(raw) == size and sha(raw) == expected
            patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, {})
            assert all(r['evidence'] == 'same_internal_instruction' for r in patches)
            evidence = dict(kind=basis, size=size, sha256=expected, graph=graph, native_graph=native_graph)
        terminals[kind, symbol] = (at, va, evidence)

    results = []
    for symbol, row in rows.items():
        at, va = address(symbol), row['va']
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], 0)
        raw = bytes.fromhex(row['native'])
        expected = {terminals[tuple(t)][:2] for t in row['terminals']}
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, dict(expected))
        assert {(p['compiled_target'], p['native_target']) for p in patches
                if p['evidence'] == 'pinned_symbol_binding'} == expected
        link = dict(row, name=row['method'], map_symbol=symbol, compiled_va=at, graph=graph,
                    code=code.hex(), compiled_sha256=sha(code), patches=patches,
                    instruction_sizes=[i.size for i in decode(code, at)],
                    compiled_finally_handlers=[], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    size = sum(r['size'] for r in results)
    return dict(schema=1, module=MODULE, functions=results, matched_count=len(results),
                full_native_bytes=size, indexed_bytes=size, outside_index_bytes=0,
                abi=dict(calling_conventions=['Delphi register', 'Win32 stdcall imports'],
                         word_bytes=2, dword_bytes=4, point_bytes=8, rect_bytes=16,
                         terminals=[dict(kind=kind, symbol=symbol, compiled_va=at, native_va=va,
                                         evidence=evidence, source_credit=0)
                                    for (kind, symbol), (at, va, evidence) in terminals.items()]),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = HERE / 'contract.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    rows = native_rows(native, index, manifest, contract['methods'])
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC(rows))
        return

    recovered = D / 'recovered'
    sources = [recovered / CARRIER / ENTRY]
    for unit, reference in ORIGINAL.items():
        methods = [r for r in rows.values() if r['unit'] == unit]
        directory, = {r['source_directory'] for r in methods}
        source = recovered / directory / (unit + '.pas')
        assert source.read_bytes() == reference.read_bytes()
        implementation = re.split(r'(?im)^implementation\s*$', source.read_text(encoding='latin1'), maxsplit=1)[1]
        for method in methods:
            body, = re.findall(rf'(?ims)^(?:function|procedure) {re.escape(method["method"])}\b.*?(?=^end;)',
                               implementation)
            assert not re.search(r'(?im)^\s*(asm|assembler)\b', body)
        sources.append(source)

    inherited = read(PARENT / 'inputs-sha256.json')
    paths = {HERE / 'verify.py', PARENT / 'inputs-sha256.json', contract_file, OBSERVATIONS,
             CATALOG, MAKE_LONG_PROOF, Path(rtl_catalog.__file__), *ORIGINAL.values(), *sources}

    def pins():
        for key, digest in inherited.items():
            assert sha((D / key).read_bytes()) == digest, key
        return {**inherited, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-sha256.json')
    archives = ROOT / '.local' / MODULE
    archives.mkdir(exist_ok=True)
    out = Path(tempfile.mkdtemp(prefix='proof-', dir=archives))
    directories = []
    for source in sources:
        relative = source.relative_to(recovered)
        destination = out / relative
        destination.parent.mkdir(exist_ok=True)
        shutil.copyfile(source, destination)
        if relative.parent.as_posix() not in directories:
            directories.append(relative.parent.as_posix())
    settings = vcl.settings(manifest)
    settings.update(source_directory=CARRIER, unit_directories=directories,
                    entry_point=ENTRY, output_image='Win32ControlProbe.dll')
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    for unit in ORIGINAL:
        assert any(p.stat().st_size > 1024 for p in out.rglob(unit + '.dcu'))
    report = prove(native, compiled, (out / CARRIER / 'build/Win32ControlProbe.map').read_text(), rows)
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == parent.MODULE]
    layer = parent.prior.base.core.base.carrier.base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim=contract['claim'], source_directory=CARRIER,
                 unit_directories=directories, entry_point=ENTRY, output_image='Win32ControlProbe.dll',
                 sources=[dict(path=p.relative_to(recovered).as_posix(), sha256=sha(p.read_bytes())) for p in sources])
    for row, body in zip(layer['functions'], report['functions']):
        row['unit'] = body['unit']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
    if args.freeze_install:
        assert not installed
        for filename, data in [('inputs-sha256.json', vcl.ENC(before)), ('proof.json', encoded)]:
            with (HERE / filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'].append(layer)
        (recovered / 'project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(rows), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
