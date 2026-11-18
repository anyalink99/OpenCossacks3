"""Verify Delphi rectangle operations and Windows queries in the baseline image."""
import argparse
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / 'win32-control-helpers-20261118'
spec = importlib.util.spec_from_file_location('_win32_control_helpers', PREVIOUS / 'verify.py')
previous = importlib.util.module_from_spec(spec)
spec.loader.exec_module(previous)
from address_link import decode, image_bytes, relocation_types, replay_link
from graph_link import code_symbols

D, ROOT, vcl, read, sha = previous.D, previous.ROOT, previous.vcl, previous.read, previous.sha
MODULE = 'win32-geometry-and-query'
REPORT = HERE.relative_to(ROOT).as_posix() + '/proof-semantic.json'
HISTORICAL_REPORT = HERE.relative_to(ROOT).as_posix() + '/proof.json'
CARRIER = 'pascal-win32-geometry-and-query'
ENTRY = 'Win32GeometryAndOriginProbe.dpr'
FINALLY = previous.parent.prior.base.core.base.NATIVE_FINALLY
SYSTEM = D / 'reference/delphi7/Source/Rtl/Sys/System.pas'
PREVIOUS_PROOF = PREVIOUS / 'proof.json'
IMPORTS = {
    'Windows.SendMessage': previous.IMPORTS['Windows.SendMessage'],
    'Windows._CreateWindowEx': (('Windows._CreateWindowEx',), 0x40900C, 'user32.dll', 'CreateWindowExA'),
    'Windows.FindWindow': (('Windows.FindWindow', 'Windows.FindWindowA'), 0x40897C, 'user32.dll', 'FindWindowA'),
    'Windows.RegisterWindowMessage': (('Windows.RegisterWindowMessage', 'Windows.RegisterWindowMessageA'),
                                      0x408CEC, 'user32.dll', 'RegisterWindowMessageA'),
}
WHEEL_CONSTANTS = (
    (0x0F, 'MOUSEZ_TITLE', b'Magellan MSWHEEL'), (0x14, 'MOUSEZ_CLASSNAME', b'MouseZ'),
    (0x20, 'MSH_MOUSEWHEEL', b'MSWHEEL_ROLLMSG'), (0x2F, 'MSH_WHEELSUPPORT', b'MSH_WHEELSUPPORT_MSG'),
    (0x3B, 'MSH_SCROLL_LINES', b'MSH_SCROLL_LINES_MSG'),
)
QUERY_PROTOCOL = {
    0x43AD84: (9, 0x1029, 'LVM_GETORIGIN', 'var ppt: TPoint'),
    0x43AEB4: (4, 0x1032, 'LVM_GETSELECTEDCOUNT', '): UINT'),
}


def possible_incoming(native, spans):
    """Enumerate unprefixed relative branches, retaining embedded opcode matches too."""
    references = {va: [] for va, _ in spans}
    pattern = re.compile(rb'[\xe8\xe9\xeb\x70-\x7f\xe0-\xe3]|\x0f(?=[\x80-\x8f])')
    for section in native.sections:
        if not section.Characteristics & 0x20000000:
            continue
        base = native.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
        data = section.get_data()[:section.Misc_VirtualSize]
        for candidate in pattern.finditer(data):
            offset = candidate.start()
            opcode = data[offset]
            start = 2 if opcode == 0x0F else 1
            width = 4 if opcode in (0x0F, 0xE8, 0xE9) else 1
            end = offset + start + width
            if end > len(data):
                continue
            at = base + offset
            target = base + end + int.from_bytes(data[offset+start:end], 'little', signed=True)
            for va, high in spans:
                if va <= target < high and not va <= at < high:
                    references[va].append((at, target))
    return references


def native_evidence(native, index, manifest, methods, replacing=False):
    ordered = sorted((m['va'], m['va']+m['size']) for m in methods)
    assert len({lo for lo, _ in ordered}) == len(methods)
    assert all(end <= lo for (_, end), (lo, _) in zip(ordered, ordered[1:]))
    spans = dict(ordered)

    def conflicts(low, high, owner=None):
        return any(low < end and va < high for va, end in ordered if va != owner)

    for owner, row in index['ranges'].items():
        assert not any(conflicts(c['start'], c['end'], int(owner)) for c in row['chunks'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        if layer.get('module') != MODULE:
            assert not any(conflicts(r['va'], r['va']+r['size']) for r in layer['functions'])
    for row in read(ROOT / 'recovery/accepted.json')['functions']:
        va = row['va']
        if va in spans:
            expected_report = HISTORICAL_REPORT if replacing else REPORT
            assert expected_report in row['proof_sources'] and row['ranges'] == [[va, spans[va]]]
        else:
            assert not any(conflicts(lo, hi) for lo, hi in row['ranges'])

    observed = {r['record_id']: r for r in read(previous.OBSERVATIONS)['records']}
    extra = [(r['va'], spans[r['va']]) for r in methods if not r['native_chunks']]
    references = possible_incoming(native, extra)
    for at, kind in relocation_types(native).items():
        if kind == 3:
            target = int.from_bytes(image_bytes(native, at, 4), 'little')
            assert all(not lo <= target < hi for lo, hi in extra)

    def owner(id):
        entry = observed[id]
        assert entry['source'] == 'idr' and entry['valid_name'] and entry['offset_consistent']
        return entry

    def witness(specification, target, embedded=False):
        entry_id, high, site = specification
        entry = owner(entry_id)
        low = entry['address']
        raw, graph = vcl.prior.managed.bounded(native, low, high, FINALLY)
        assert len(raw) == high-low
        instruction, = [i for i in decode(raw, low) if i.address <= site < i.address+i.size]
        if embedded:
            assert instruction.address < site
        else:
            assert instruction.address == site and instruction.mnemonic == 'call'
            assert instruction.op_str.startswith('0x') and instruction.operands[0].imm == target
        return dict(owner=entry['name'], va=low, size=len(raw), sha256=sha(raw), graph=graph,
                    instruction_va=instruction.address, instruction=instruction.bytes.hex(), site=site)

    results = []
    for row in methods:
        va, size, high = row['va'], row['size'], spans[row['va']]
        entry = owner(row['observation'])
        assert (entry['address'], entry['name']) == (va, row.get('retired_idr_name', row['symbol']))
        chunks = index['ranges'].get(str(va), {}).get('chunks', [])
        assert chunks == row['native_chunks']
        if chunks:
            assert chunks == [dict(start=va, end=high)] and entry['index_owners'] == [va]
            boundary = dict(kind='frozen_owner')
            if va == 0x43AEB4:
                caller = witness((3238, 0x457571, 0x45756A), va)
                cell = 0x44EC34 + 240
                assert relocation_types(native).get(cell) == 3
                assert int.from_bytes(image_bytes(native, cell, 4), 'little') == caller['va'] == 0x457560
                boundary.update(caller=caller, caller_vmt_cell=cell)
        else:
            assert entry['classification'] == 'mapped_executable_unindexed_candidate'
            assert not any(va < r['address'] < high for r in observed.values())
            ownership = row['entry_ownership']
            neighbor = owner(ownership['next_entry'])
            distance = neighbor['address']-high
            assert 0 <= distance < 4
            padding = image_bytes(native, high, distance) if distance else b''
            assert padding in (b'', b'\x90', b'\x8d\x40\x00')
            caller = witness(ownership['caller'], va)
            incoming = references[va]
            assert (caller['site'], va) in incoming
            unmatched = [p for p in incoming if p != (caller['site'], va)]
            boundary = dict(kind='direct_call_idr_and_nonoverlapping_cfg', caller=caller,
                            next_entry=neighbor['address'], padding=padding.hex())
            if 'embedded' in ownership:
                (site, target), = unmatched
                assert site == ownership['embedded'][2] and va < target < high
                boundary['embedded_opcode'] = witness(ownership['embedded'], target, embedded=True)
            else:
                assert not unmatched
        if va in QUERY_PROTOCOL:
            offset, message, identifier, signature = QUERY_PROTOCOL[va]
            assert image_bytes(native, va+offset, 5) == b'\x68' + message.to_bytes(4, 'little')
            boundary.update(message=message, constant=identifier, source_signature=signature)
        raw, graph = vcl.prior.managed.bounded(native, va, high, FINALLY)
        assert len(raw) == size and sha(raw) == row['native_sha256']
        results.append(dict(row, native=raw.hex(), native_graph=graph, boundary=boundary,
                            indexed_bytes=size if chunks else 0, outside_index_bytes=0 if chunks else size))
    return results


def fpu_contract(native, compiled, map_text, names, original, runtime_source):
    control = names['System.Default8087CW', 2]
    native_control = 0x8F2024
    assert re.search(r'\bDefault8087CW:\s*Word\s*=\s*\$1332;', runtime_source)
    for pe, at in ((compiled, control), (native, native_control)):
        section = pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
        assert section.Name.rstrip(b'\0') == b'DATA' and section.Characteristics & 0x80000000
        assert image_bytes(pe, at, 2) == b'\x32\x13'
    span = dict(rebuilt=control, native=native_control, size=2)
    results = {}
    for symbol, va, size in (('System.Get8087CW', 0x4033FC, 7), ('System.Set8087CW', 0x4033EC, 15)):
        at = names[symbol, 1]
        limit = previous.runtime_bound(compiled, map_text, at)
        assert at+size <= limit and original[symbol.lower()] == {va}
        code, raw = image_bytes(compiled, at, size), image_bytes(native, va, size)
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, {}, spans=(span,))
        if symbol.endswith('Get8087CW'):
            assert not patches
        else:
            assert len(patches) == 2 and all(r['evidence'] == 'typed_symbol_span_2' and
                                             r['access_width'] == 2 for r in patches)
        results[symbol] = (at, va, dict(size=size, native_sha256=sha(raw), native=raw.hex(),
                                        code=code.hex(), patches=patches))
    return results, span


def wheel_spans(native, compiled, va, at, source):
    result = []
    images = ((compiled, at, relocation_types(compiled)), (native, va, relocation_types(native)))
    for offset, name, value in WHEEL_CONSTANTS:
        assert re.search(rf"\b{name}\s*=\s*'{value.decode('ascii')}';", source)
        size = len(value)+1
        pointers = []
        for pe, root, relocations in images:
            assert relocations.get(root+offset) == 3
            assert image_bytes(pe, root+offset-1, 1) == b'\x68'
            pointer = int.from_bytes(image_bytes(pe, root+offset, 4), 'little')
            section = pe.get_section_by_rva(pointer-pe.OPTIONAL_HEADER.ImageBase)
            assert section.Characteristics & 0x40000000 and not section.Characteristics & 0x80000000
            assert image_bytes(pe, pointer, size) == value+b'\0'
            pointers.append(pointer)
        result.append(dict(name=name, rebuilt=pointers[0], native=pointers[1], size=size, text=value.decode('ascii')))
    assert len({r['native'] for r in result}) == len({r['rebuilt'] for r in result}) == len(result)
    return result


def prove(native, compiled, map_text, rows, win_source, runtime_source):
    entries = vcl.base.b.b.b.map_entries(map_text, compiled)

    def address(*names, segment=1):
        at, = {r['address'] for r in entries if r['symbol'] in names and r['segment'] == segment}
        return at

    symbols = {}
    for unit in previous.ORIGINAL:
        symbols.update(code_symbols(map_text, compiled, unit, allow_methods=True))
    needs = {name for r in rows for name in r['terminals']}
    terminals = {}
    for symbol in sorted(needs & IMPORTS.keys()):
        names, va, dll, entry = IMPORTS[symbol]
        at = address(*names)
        known, evidence = vcl.prior.terminals(compiled, native, {symbol: at}, dict(terminals=[
            dict(symbol=symbol, va=va, evidence=[
                dict(kind='complete6byte_import_thunk_identity', dll=dll, entry=entry)])]))
        assert known == {at: va}
        terminals[symbol] = (at, va, evidence)

    old = read(PREVIOUS_PROOF)
    is_empty, = [r for r in old['functions'] if r['symbol'] == 'Types.IsRectEmpty']
    fill, = [r for r in old['abi']['terminals'] if r['symbol'] == 'System.@FillChar']
    dependencies = ((is_empty['symbol'], is_empty['va'], is_empty['size'], is_empty['native_sha256']),
                    (fill['symbol'], fill['native_va'], fill['evidence']['size'], fill['evidence']['sha256']))
    for symbol, va, size, digest in dependencies:
        at = address(symbol)
        limit = previous.runtime_bound(compiled, map_text, at) if symbol.startswith('System.') else symbols[at]['upper_bound']
        assert at+size <= limit
        code, raw = image_bytes(compiled, at, size), image_bytes(native, va, size)
        assert code == raw and sha(raw) == digest
        assert all(p['evidence'] == 'same_internal_instruction'
                   for p in vcl.base.p.prove_body(code, at, compiled, raw, va, native, {}))
        terminals[symbol] = (at, va, dict(size=size, sha256=digest, proof='previous_exact_body'))

    names = {(name, segment): address(name, segment=segment) for name, segment in (
             ('System.Get8087CW', 1), ('System.Set8087CW', 1), ('System.Default8087CW', 2))}
    fpu, control_span = fpu_contract(native, compiled, map_text, names,
                                     previous.parent.prior.base.idr_entries(), runtime_source)
    terminals.update(fpu)
    assert terminals.keys() == needs

    results = []
    for row in rows:
        symbol, va = row['symbol'], row['va']
        at = address(symbol)
        code, graph = vcl.prior.managed.bounded(compiled, at, symbols[at]['upper_bound'], 0)
        raw = bytes.fromhex(row['native'])
        spans = wheel_spans(native, compiled, va, at, win_source) if symbol == 'Windows.HwndMSWheel' else []
        expected = {terminals[name][:2] for name in row['terminals']}
        patches = vcl.base.p.prove_body(code, at, compiled, raw, va, native, dict(expected), spans=spans)
        assert {(p['compiled_target'], p['native_target']) for p in patches
                if p['evidence'] == 'pinned_symbol_binding'} == expected
        assert {(p['compiled_target'], p['native_target']) for p in patches
                if p['evidence'].startswith('typed_symbol_span_')} == {(s['rebuilt'], s['native']) for s in spans}
        link = dict(row, name=row['method'], map_symbol=symbol,
                    compiled_va=at, graph=graph, code=code.hex(),
                    compiled_sha256=sha(code), patches=patches, data_spans=spans,
                    instruction_sizes=[i.size for i in decode(code, at)],
                    compiled_finally_handlers=[], status='full_pascal_exact')
        assert replay_link(code, at, compiled, va, vcl.proof(link)) == raw
        results.append(link)
    size, indexed = sum(r['size'] for r in results), sum(r['indexed_bytes'] for r in results)
    return dict(schema=1, module=MODULE, functions=results, matched_count=len(results), full_native_bytes=size,
                indexed_bytes=indexed, outside_index_bytes=size-indexed,
                abi=dict(fpu_control_word=control_span, rect_bytes=16, point_bytes=8,
                         retained_terminals=[dict(symbol=name, compiled_va=at, native_va=va, evidence=evidence,
                                                  source_credit=0)
                                             for name, (at, va, evidence) in sorted(terminals.items())]),
                source_edit_completed=False, runtime_tested=False)


def main():
    parser = argparse.ArgumentParser()
    phase = parser.add_mutually_exclusive_group()
    phase.add_argument('--native-evidence', type=Path)
    phase.add_argument('--freeze-install', action='store_true')
    args = parser.parse_args()
    contract_file = HERE / 'contract-semantic.json'
    contract = read(contract_file)
    native, index, manifest, _ = vcl.base.p.inputs()
    rows = native_evidence(native, index, manifest, contract['methods'], replacing=args.freeze_install)
    if args.native_evidence:
        with args.native_evidence.open('xb') as out:
            out.write(vcl.ENC(rows))
        return

    recovered = D / 'recovered'
    sources = [recovered / CARRIER / ENTRY]
    for unit in previous.ORIGINAL:
        methods = [r for r in rows if r['unit'] == unit]
        directory, = {r['source_directory'] for r in methods}
        source = recovered / directory / (unit + '.pas')
        assert source.read_bytes() == previous.ORIGINAL[unit].read_bytes()
        text = source.read_text(encoding='latin1')
        implementation = re.split(r'(?im)^implementation\s*$', text, maxsplit=1)[1]
        for method in methods:
            body, = re.findall(rf'(?ims)^(?:function|procedure) {re.escape(method["method"])}\b.*?(?=^end;)',
                               implementation)
            assert not re.search(r'(?im)^\s*(asm|assembler)\b', body)
            if method['va'] in QUERY_PROTOCOL:
                _, message, identifier, signature = QUERY_PROTOCOL[method['va']]
                assert identifier in body and signature in body
                offset, = re.findall(rf'(?m)^\s*{identifier}\s*=\s*LVM_FIRST\s*\+\s*(\d+);', text)
                assert 0x1000 + int(offset) == message
        sources.append(source)

    inherited = read(PREVIOUS / 'inputs-sha256.json')
    paths = {HERE / 'verify.py', PREVIOUS / 'inputs-sha256.json', contract_file, PREVIOUS_PROOF,
             SYSTEM, *sources}

    def pins():
        for key, digest in inherited.items():
            assert sha((D / key).read_bytes()) == digest, key
        return {**inherited, **{p.relative_to(D).as_posix(): sha(p.read_bytes()) for p in paths}}

    before = pins()
    if not args.freeze_install:
        assert before == read(HERE / 'inputs-semantic-sha256.json')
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
                    entry_point=ENTRY, output_image='Win32GeometryAndOriginProbe.dll')
    compiled = vcl.base.carrier_compile.compile_carrier(out, settings)
    for unit in previous.ORIGINAL:
        assert any(p.stat().st_size > 0 for p in out.rglob(unit + '.dcu'))
    report = prove(native, compiled, (out / CARRIER / 'build/Win32GeometryAndOriginProbe.map').read_text(), rows,
                   previous.ORIGINAL['Windows'].read_text(encoding='latin1'), SYSTEM.read_text(encoding='latin1'))
    encoded = vcl.ENC(report)
    (out / 'proof.json').write_bytes(encoded)
    assert pins() == before
    seed, = [r for r in manifest['pascal_layers'] if r.get('module') == previous.MODULE]
    layer = previous.parent.prior.base.core.base.carrier.base.shared.layer_for(seed, native, manifest, report['functions'])
    layer.update(module=MODULE, claim=contract['claim'], source_directory=CARRIER, unit_directories=directories,
                 entry_point=ENTRY, output_image='Win32GeometryAndOriginProbe.dll',
                 sources=[dict(path=p.relative_to(recovered).as_posix(), sha256=sha(p.read_bytes())) for p in sources])
    for row, body in zip(layer['functions'], report['functions']):
        row['unit'] = body['unit']
        row['map_symbol'] = body['map_symbol']
    installed = [r for r in manifest['pascal_layers'] if r.get('module') == MODULE]
    if args.freeze_install:
        old, = installed
        assert old['entry_point'] == 'Win32GeometryAndQueryProbe.dpr'
        assert {(r['va'], r['size']) for r in old['functions']} == {(r['va'], r['size']) for r in layer['functions']}
        for filename, data in [('inputs-semantic-sha256.json', vcl.ENC(before)), ('proof-semantic.json', encoded)]:
            with (HERE / filename).open('xb') as output:
                output.write(data)
        manifest['pascal_layers'][manifest['pascal_layers'].index(old)] = layer
        (recovered / 'project.json').write_bytes((json.dumps(manifest, indent=2) + '\n').encode())
    else:
        assert installed == [json.loads(vcl.ENC(layer))]
        assert (HERE / 'proof-semantic.json').read_bytes() == encoded
    print(json.dumps(dict(passed=True, bodies=len(rows), bytes=report['full_native_bytes'], archive=str(out))))


if __name__ == '__main__':
    main()
