"""Prove the complete stock SysUtils access-violation formatting helper."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import re
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
REC = D / 'recovered'
EXP = HERE.parent
STEM = 'pascal-stock-sysutils-av-object'
SOURCE = STEM + '/SysUtils.pas'
ENTRY = STEM + '/RegistryRttiProbe.dpr'
SEED = 'library-registry-rtti-overloads-20261121'
STOCK = D / 'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
CONSTANTS = D / 'reference/delphi7/Source/Rtl/Sys/SysConst.pas'
META = D / 'reference/delphi_metadata.json'
HISTORICAL = D / 'reference/native_ranges.json'
BASE_GRAPH = EXP / 'regex-62/bitset_finally.py'
PARENT_REPORT = EXP / 'sysutils-exception-resource-maps-20261120/proof.json'
VA, SIZE, INDEXED = 0x411230, 465, 451
PARENT = 0x411404
FINALLY = 0x404d1c
SYMBOL = 'SysUtils.CreateAVObject'
RESOURCE_FIELDS = {
    69: ('SReadAccess', 0x8fcdec),
    84: ('SWriteAccess', 0x8fc6cc),
    278: ('SModuleAccessViolation', 0x8fc934),
    373: ('SAccessViolationArg3', 0x8fc71c),
}
CALLS = {
    'System.LoadResString': ('system.loadstr', 0x407ae0),
    'Windows.VirtualQuery': ('windows.kernel32.virtualquery', 0x40845c),
    'Windows.GetModuleFileName': ('windows.kernel32.getmodulefilenamea', 0x4082a4),
    'System.@LStrFromArray': ('system.@lstrfromarray', 0x405670),
    'SysUtils.ExtractFileName': ('sysutils.extractfilename', 0x40d1c0),
    'SysUtils.Exception.CreateFmt': ('sysutils.exception.createfmt', 0x410e10),
    'System.@LStrClr': ('system.@lstrclr', 0x405400),
    'System.@LStrArrayClr': ('system.@lstrarrayclr', 0x405424),
    'System.@HandleFinally': ('system.@handlefinally', FINALLY),
}

sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]
from address_link import address_fields, decode, image_bytes, prove_body, relocation_types
from address_link import replay_link, resource_string_identity, sha
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations, line_tables, load_image, map_entries
from recovery_scan_imports import CHECKER, checker
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read

spec = spec_from_file_location('sysutils_av_complete_graph', BASE_GRAPH)
graph = module_from_spec(spec)
spec.loader.exec_module(graph)


def source_recipe(seed):
    source, = [r['path'] for r in seed['sources'] if r['path'].endswith('/SysUtils.pas')]
    original = (REC / source).read_bytes().replace(b'\r\n', b'\n')
    first = b'  function CreateAVObject: Exception;\n  var'
    last = b'\n  end;\n'
    begin = original.index(first)
    end = original.index(last, begin) + len(last)
    before = original[begin:end]
    archived = STOCK.read_bytes().replace(b'\r\n', b'\n')
    assert before in archived
    edited = before.replace(b'    AccessAddress: Pointer;', b'    Slot: record Value: Pointer end;')
    edited = edited.replace(b'AccessAddress :=', b'Slot.Value :=').replace(b'AccessAddress])', b'Slot.Value])')
    assert (REC / SOURCE).read_bytes() == original[:begin] + edited + original[end:]
    entry = seed['source_directory'] + '/' + seed['entry_point']
    old_dpr = (REC / entry).read_bytes().replace(b'\r\n', b'\n')
    original_uses = b"uses Windows, Registry in 'Registry.pas', TypInfo;"
    new_uses = (b"uses Windows, SysUtils in 'SysUtils.pas', Registry in "
                b"'..\\pascal-library-registry-rtti-overloads-20261121\\Registry.pas', TypInfo;")
    assert old_dpr.count(original_uses) == 1
    assert (REC / ENTRY).read_bytes() == old_dpr.replace(original_uses, new_uses)
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    settings.update(source_directory=STEM, entry_point=Path(ENTRY).name,
                    sources=[*[r for r in seed['sources'] if r['path'] not in (source, entry)],
                             *[dict(path=p, sha256=sha((REC / p).read_bytes())) for p in (SOURCE, ENTRY)]])
    return settings, [REC / source, REC / entry]


def dword(pe, address):
    return struct.unpack('<I', image_bytes(pe, address, 4))[0]


def resource_witnesses(compiled, c_code, ca, native, n_code, calls):
    source = CONSTANTS.read_text(encoding='latin1')
    fix_c, fix_n = relocation_types(compiled), relocation_types(native)
    fields_c = {f.offset: f for f in address_fields(decode(c_code, ca), ca, compiled)}
    fields_n = {f.offset: f for f in address_fields(decode(n_code, VA), VA, native)}
    bindings = {}
    facts = {}
    dependencies = {}
    native_module = set()
    compiled_module = set()
    for offset, (symbol, want) in RESOURCE_FIELDS.items():
        left, right = fields_c[offset], fields_n[offset]
        assert left.kind == right.kind == 'image_memory' and left.width == right.width == 4
        assert right.target == want
        records = []
        for pe, field, instructions, entry, fixes in (
            (compiled, left, fields_c, ca, fix_c), (native, right, fields_n, VA, fix_n),
        ):
            assert fixes.get(entry + offset) == fixes.get(field.target) == 3
            assert instructions[offset + 5].target == calls[pe is compiled]
            descriptor = dword(pe, field.target)
            module, texts = resource_string_identity(pe, descriptor)
            records.append((descriptor, module, texts))
        (c_descriptor, c_module, c_texts), (n_descriptor, n_module, n_texts) = records
        spelling = re.search(r"(?m)^\s*" + symbol + r"\s*=\s*'((?:[^']|'')*)';", source)[1]
        assert c_texts == n_texts == {0: spelling.replace("''", "'")}
        native_module.add(n_module)
        compiled_module.add(c_module)
        bindings[left.target] = right.target
        localized = {str(language): value for language, value in c_texts.items()}
        dependencies[offset] = dict(resource_descriptor=c_descriptor, module=c_module, texts=localized)
        facts[str(offset)] = dict(symbol=symbol, native_cell=right.target, compiled_cell=left.target,
                             native_descriptor=n_descriptor, compiled_descriptor=c_descriptor, texts=localized)
    assert len(native_module) == len(compiled_module) == 1
    return bindings, facts, dependencies


def exception_class(compiled, native, fields, ca, code):
    offsets = (296, 391)
    expected = read(META)
    assert expected['input_sha256'] == sha(native.__data__)
    metadata, = [r for r in expected['classes'] if r['name'] == 'EAccessViolation']

    def identity(pe, cell):
        fixes = relocation_types(pe)
        table = dword(pe, cell)
        assert table - 76 == cell and fixes.get(cell) == 3
        name = b'EAccessViolation'
        pointer = dword(pe, table - 44)
        assert fixes.get(table - 44) == 3
        assert image_bytes(pe, pointer, len(name) + 1) == bytes([len(name)]) + name
        return table, dword(pe, table - 40)

    slots = {f.offset: f for f in address_fields(decode(code, ca), ca, compiled)}
    pair = {slots[i].target: fields[i].target for i in offsets}
    assert len(pair) == 1
    c_cell, n_cell = next(iter(pair.items()))
    assert n_cell == 0x40b5ec
    c_vmt, c_size = identity(compiled, c_cell)
    n_vmt, n_size = identity(native, n_cell)
    assert n_vmt == metadata['vmt'] and c_size == n_size == metadata['size']
    return pair, dict(symbol='EAccessViolation', compiled=c_vmt, native=n_vmt, instance_size=c_size,
                      operand_offsets=list(offsets))


def parent_witness(compiled, c_parent, ca, native, ledger):
    accepted, = [r for r in read(PARENT_REPORT)['functions'] if r['va'] == PARENT]
    source = PARENT_REPORT.relative_to(ROOT).as_posix()
    assert source in ledger[PARENT]['proof_sources']
    assert ledger[PARENT]['ranges'] == [[PARENT, PARENT + accepted['size']]]
    native_body = image_bytes(native, PARENT, accepted['size'])
    assert sha(native_body) == accepted['native_sha256']
    old_call, = [r for r in accepted['patches'] if r['offset'] == 85]
    assert old_call['kind'] == 'relative_branch' and old_call['native_target'] == VA
    for pe, parent, child in ((compiled, c_parent, ca), (native, PARENT, VA)):
        packet = image_bytes(pe, parent + 83, 7)
        assert packet[:2] == bytes.fromhex('55e8') and packet[-1:] == b'\x59'
        assert parent + 89 + struct.unpack_from('<i', packet, 2)[0] == child
    return dict(symbol='SysUtils.GetExceptionObject', proof=source, native=PARENT, compiled=c_parent,
                operand=85, static_link='EBP pushed before call and removed by caller')


def prove(compiled, detail, native, ledger):
    text = detail.read_text(encoding='latin1')
    mapped = defaultdict(set)
    for row in map_entries(text, compiled):
        mapped[row['segment'], row['symbol'].casefold()].add(row['address'])
    starts = sorted({x for (segment, _), xs in mapped.items() if segment == 1 for x in xs})

    def at(name):
        address, = mapped[1, name.casefold()]
        return address

    names, bounds, spans, _ = names_and_bounds()
    assert names[SYMBOL.lower()] == {VA} and bounds[VA] == VA + INDEXED
    assert not any(a < VA + SIZE and VA < b and owner != VA for a, b, owner in spans)
    ca = at(SYMBOL)
    c_finally = at('System.@HandleFinally')
    code, c_graph = graph.bounded(compiled, ca, starts[bisect_right(starts, ca)], c_finally)
    raw, n_graph = graph.bounded(native, VA, PARENT, FINALLY)
    assert len(code) == len(raw) == SIZE
    assert len(c_graph['frames']) == len(n_graph['frames']) == 1
    owner = declarations.source_owner(declarations.source_index(REC / SOURCE),
                                      line_tables(text, compiled)['sysutils'], SYMBOL.lower(), ca, SIZE)
    assert owner['parent'] == 'function GetExceptionObject(P: PExceptionRecord): Exception;'
    c_imports, n_imports = checker.import_thunks(compiled), checker.import_thunks(native)
    bindings = {}
    imports = []
    for symbol, (name, native_address) in CALLS.items():
        expected_names = {0x4082a4, 0x4082ac} if symbol == 'Windows.GetModuleFileName' else {native_address}
        assert names[name] == expected_names
        compiled_address = at(symbol)
        bindings[compiled_address] = native_address
        if symbol.startswith('Windows.'):
            import_name = {'Windows.VirtualQuery': b'VirtualQuery',
                           'Windows.GetModuleFileName': b'GetModuleFileNameA'}[symbol]
            expected = (b'kernel32.dll', import_name)
            assert c_imports(compiled_address) == n_imports(native_address) == expected
            imports.append(dict(symbol=symbol, compiled=compiled_address, native=native_address,
                                dll=expected[0].decode('ascii'), imported_name=import_name.decode('ascii')))
    resources, resource_facts, dependencies = resource_witnesses(
        compiled, code, ca, native, raw, {True: at('System.LoadResString'), False: 0x407ae0})
    bindings.update(resources)
    native_fields = {f.offset: f for f in address_fields(decode(raw, VA), VA, native)}
    class_binding, cls = exception_class(compiled, native, native_fields, ca, code)
    bindings.update(class_binding)
    parent = parent_witness(compiled, at('SysUtils.GetExceptionObject'), ca, native, ledger)
    patches = prove_body(code, ca, compiled, raw, VA, native, bindings, finally_handlers=(FINALLY,))
    for patch in patches:
        if patch['offset'] in dependencies:
            patch['dependency'] = dependencies[patch['offset']]
    link = dict(schema=1, compiled_va=ca, native_va=VA, size=SIZE,
                compiled_sha256=sha(code), native_sha256=sha(raw), patches=patches,
                instruction_sizes=[i.size for i in decode(code, ca)], compiled_finally_handlers=[c_finally])
    assert replay_link(code, ca, compiled, VA, link) == raw
    chunks = read(HISTORICAL)['ranges'][str(VA)]['chunks']
    assert chunks == [dict(start=VA, end=VA+INDEXED)]
    body = dict(link, va=VA, symbol=SYMBOL, status='full_pascal_exact', native=raw.hex(), code=code.hex(),
                native_graph=n_graph, graph=c_graph, source=dict(path=SOURCE, ownership=owner),
                native_chunks=chunks, indexed_bytes=INDEXED, outside_index_bytes=SIZE-INDEXED,
                resource_operands=resource_facts, imported_calls=imports, exception_class=cls,
                parent_call=parent)
    row = dict(va=VA, unit='SysUtils', name='CreateAVObject', map_symbol=SYMBOL, size=SIZE,
               file_offset=native.get_offset_from_rva(VA-native.OPTIONAL_HEADER.ImageBase),
               baseline_sha256=sha(raw), indexed_bytes=INDEXED, link_proof=link,
               instructions=len(link['instruction_sizes']))
    return body, row


def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    path = REC / 'project.json'
    project = read(path)
    installed = [l for l in project['pascal_layers'] if l.get('module') == HERE.name]
    assert bool(installed) == bool(not install and not preview)
    assert read(HERE / 'cases.json')['targets'] == [dict(symbol=SYMBOL, va=VA, size=SIZE)]
    ledger = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']}
    own = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [tuple(p) for row in ledger.values() if not installed or own not in row['proof_sources']
                for p in row['ranges']]
    occupied += [(r['va'], r['va'] + r['size']) for l in [project['pascal'], *project['pascal_layers']]
                 if l not in installed for r in l['functions']]
    assert not Intervals(occupied).overlaps(VA, VA + SIZE)
    seed, = [r for r in project['pascal_layers'] if r.get('module') == SEED]
    settings, originals = source_recipe(seed)
    native = load_image()
    assert sha(native.__data__) == project['original_sha256']
    with TemporaryDirectory(prefix='av-object-proof-', dir=ROOT / '.local') as tmp:
        compiled, detail = compile_workspace(Path(tmp) / 'carrier', settings)
        body, row = prove(compiled, detail, native, ledger)
    layer = dict(settings, module=HERE.name, origin='recovered_pascal', functions=[row],
                 claim='Stock SysUtils.CreateAVObject with the typed access-address stack slot')
    report = dict(module=HERE.name, functions=[body], full_native_bytes=SIZE, indexed_bytes=INDEXED,
                  outside_index_bytes=SIZE-INDEXED, accepted_count=1, runtime_tested=False,
                  source_edit_tested=False, pins=dict(binary_sha256=project['original_sha256'],
                  index_sha256=sha(HISTORICAL.read_bytes())))
    assets = {Path(__file__), HERE / 'cases.json', STOCK, CONSTANTS, META, IDR, INDEX, HISTORICAL, BASE_GRAPH,
              PARENT_REPORT, CHECKER, *originals, ROOT / 'tools/recovery_scan_imports.py',
              ROOT / 'tools/recovery_carriers.py', ROOT / 'tools/recovery_scan_inputs.py',
              D / 'toolchain/c3/address_link.py', EXP / 'save-replay-38/carrier_compile.py'}
    assets.update(REC / r['path'] for r in settings['sources'])
    files = {p.relative_to(ROOT).as_posix(): sha(p.read_bytes()) for p in sorted(assets)}
    output, pins = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if install:
        assert not output.exists()
        project['pascal_layers'].append(layer)
        path.write_bytes(encode(project))
        output.write_bytes(encode(report))
        pins.write_bytes(encode(files))
    elif not preview:
        assert installed == [layer] and report == read(output) and files == read(pins)
    print('465 unique Pascal bytes: SysUtils.CreateAVObject and its complete managed cleanup.', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--prove-only', action='store_true')
    args = parser.parse_args()
    verify(args.install, args.prove_only)
