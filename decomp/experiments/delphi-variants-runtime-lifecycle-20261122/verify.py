"""Verify Delphi Variants startup, callback registration and managed cleanup."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
PEER = HERE.parent / 'delphi-registry-close-lifecycle-20261122'


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


shared = load_module('registry_startup_witness', PEER / 'verify.py')
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds
from address_link import ansi_literal, decode, has_relocation, image_bytes, prove_body, relocation_types, replay_link
from call_bindings import import_thunks
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings


ABI_WITNESS = HERE.parent / 'fast-script-98af/native_abi.py'
abi = load_module('variant_callback_witness', ABI_WITNESS)
UNIT = 'VariantView98af'
SOURCE = 'pascal-fast-script-98af/VariantView98af.pas'
STOCK = shared.REFERENCE / 'Sys/Variants.pas'
NI, NF = 0x420A7C, 0x420A04
NSIZE = {NI: 170, NF: 120}
RUNTIME = (
    ('System.@HandleFinally', 'system.@handlefinally', 0x404D1C),
    ('System.@LStrClr', 'system.@lstrclr', 0x405400),
    ('System.@DynArrayClear', 'system.@dynarrayclear', 0x406E7C),
    (UNIT + '.ClearVariantTypeList', 'variants.clearvarianttypelist', 0x420520),
    (UNIT + '.SetClearVarToEmptyParam', 'variants.setclearvartoemptyparam', 0x42047C),
    (UNIT + '.VarInvalidOp', 'variants.varinvalidop', 0x419350),
    (UNIT + '.VarCastError', 'variants.varcasterror', 0x419260),
    (UNIT + '._VarClr', 'variants.@varclr', 0x419B00),
    (UNIT + '._VarAddRef', 'variants.@varaddref', 0x420064),
    (UNIT + '._VarCopy', 'variants.@varcopy', 0x419F2C),
    (UNIT + '._VarToLStr', 'variants.@vartolstr', 0x41D16C),
    (UNIT + '._VarToWStr', 'variants.@vartowstr', 0x41D88C),
)


def zeros(image, at, width):
    """Check writable zero bytes, including the implicit zeros in PE BSS."""
    sec = shared.section(image, at)
    assert sec.Characteristics & 0x80000000
    assert not sec.Characteristics & 0x20000000
    assert shared.section(image, at + width - 1) is sec
    assert at % 4 == 0 and not has_relocation(image, at, width)
    rva = at - image.OPTIONAL_HEADER.ImageBase
    if rva < sec.VirtualAddress + sec.SizeOfRawData:
        assert image_bytes(image, at, width) == bytes(width)


def imports_of(image):
    return {row.address: (dll.dll.decode('ascii').lower(), row.name.decode('ascii'))
            for dll in image.DIRECTORY_ENTRY_IMPORT for row in dll.imports if row.name}


def dynarray(image, slot, declared_unit):
    reloc = relocation_types(image)
    at = shared.word(image, slot)
    expected = b'\x11\x03.02\x04\0\0\0\0\0\0\0\xff\xff\xff\xff'
    assert image_bytes(image, at, len(expected)) == expected
    element_cell = shared.word(image, at + 17)
    element = shared.word(image, element_cell)
    assert all(reloc.get(off) == 3 for off in (slot, at + 17, element_cell))
    assert image_bytes(image, element, 20) == b'\x07\x12TCustomVariantType'
    unit_name = declared_unit.encode('ascii')
    assert image_bytes(image, at + 21, len(unit_name) + 1) == bytes((len(unit_name),)) + unit_name
    return dict(slot=slot, type_info=at, element_cell=element_cell, element_type=element,
                element_size=4, element_count_is_dynamic=True, owner=declared_unit)


def type_names(image, at, expected):
    relocs = relocation_types(image)
    result = []
    for i, expected_name in enumerate(expected):
        cell = at + 4 * i
        assert relocs.get(cell) == 3
        raw = ansi_literal(image, shared.word(image, cell))
        assert raw is not None and raw[8:-1].decode('ascii') == expected_name
        result.append(expected_name)
    return result


def alias_wrapper(compiled, native, stock, view, original, named_clear):
    code = image_bytes(native, original, 8)
    assert code == image_bytes(compiled, stock, 8) == image_bytes(compiled, view, 8)
    assert code == bytes.fromhex('50e8e6ffffff58c3')
    clearing = [abi.direct_call(compiled, at + 1) for at in (stock, view)]
    target = abi.direct_call(native, original + 1)
    assert clearing[1] == named_clear and target == 0x419AEC
    a, af = base.bounded_body(compiled, clearing[0], clearing[0] + 19, profile='recovery')
    b, bf = base.bounded_body(compiled, clearing[1], clearing[1] + 19, profile='recovery')
    c, cf = base.bounded_body(native, target, target + 19, profile='recovery')
    assert len(a) == len(b) == len(c) == 19
    external, = [f for f in cf if not target <= f.target < target + len(c)]
    assert external.target == 0x419A70
    prefix = bytes.fromhex('5356518bd8668b336683')
    assert image_bytes(native, external.target, len(prefix)) == prefix
    for raw, at, fields in ((a, clearing[0], af), (b, clearing[1], bf)):
        field, = [f for f in fields if not at <= f.target < at + len(raw)]
        assert image_bytes(compiled, field.target, len(prefix)) == prefix
        prove_body(raw, at, compiled, c, target, native, {field.target: external.target})
    return dict(compiled_wrapper=stock, equivalent_source_wrapper=view, native_wrapper=original,
                compiled_clear=clearing, native_clear=target)


def admitted_entry(compiled, native, project, accepted, mapped, label, va):
    row, = [row for layer in project['pascal_layers'] for row in layer['functions'] if row['va'] == va]
    receipt = row['link_proof']
    ca, size = receipt['compiled_va'], row['size']
    assert row.get('map_symbol', row['unit'] + '.' + row['name']) == label and ca in mapped[label]
    assert accepted[va]['ranges'] == [[va, va + size]]
    assert replay_link(image_bytes(compiled, ca, size), ca, compiled, va, receipt) == image_bytes(native, va, size)
    return ca


def bind(compiled, native, mapped, names, accepted, project, ci, cf, expected_names):
    c, n = compiled, native
    ordered = ((c, ci, cf, UNIT), (n, NI, NF, 'Variants'))
    c_names = {key: next(iter(vas)) for key, vas in mapped.items() if len(vas) == 1}
    reverse = {value: key for key, value in c_names.items()}
    storage, witnesses = abi.runtime_storage(c, n, c_names, reverse, imports_of(c), imports_of(n))
    known = dict(storage)
    for label, native_name, va in RUNTIME:
        if native_name == 'variants.varcasterror':
            assert va in names[native_name] and len(names[native_name]) == 2
            ca = admitted_entry(c, n, project, accepted, mapped, label, va)
            assert shared.word(c, ci + 57) == ca and shared.word(n, NI + 57) == va
        else:
            assert names[native_name] == {va}
            ca, = mapped[label]
        assert known.setdefault(ca, va) == va
    finalize, = mapped['System.@FinalizeArray']
    assert read(shared.INTRINSICS)['System.@FinalizeArray'] == shared.FINALIZE_ARRAY
    for image, at in ((c, finalize), (n, shared.FINALIZE_ARRAY)):
        assert image_bytes(image, at, len(shared.FINALIZE_PREFIX)) == shared.FINALIZE_PREFIX
    known[finalize] = shared.FINALIZE_ARRAY
    for label, va in (('DeleteCriticalSection', 0x40817C), ('InitializeCriticalSection', 0x40835C)):
        ca, = mapped['Windows.' + label]
        identities = (import_thunks(c)(ca), import_thunks(n)(va))
        assert identities[0] == identities[1] == (b'kernel32.dll', label.encode())
        known[ca] = va

    # This compiler's implicit EmptyParam cleanup invokes the canonical RTL
    # wrapper while explicit registration uses the renamed, editable unit.
    stock, = mapped['Variants.@VarClr']
    view, = mapped[UNIT + '._VarClr']
    inner, = mapped[UNIT + '._VarClear']
    wrapper = alias_wrapper(c, n, stock, view, 0x419B00, inner)
    known[stock] = 0x419B00
    va = 0x419800
    caller = admitted_entry(c, n, project, accepted, mapped, UNIT + '._DispInvokeError', va)
    known[caller] = va

    declarations = []
    for pe, init, fini, unit in ordered:
        relocs = relocation_types(pe)
        counter = shared.word(pe, init + 19)
        assert counter == shared.word(pe, fini + 19)
        zeros(pe, counter, 4)
        assert image_bytes(pe, init + 17, 2) == b'\x83\x2d'
        assert image_bytes(pe, fini + 17, 2) == b'\xff\x05'
        empty = shared.word(pe, init + 27)
        assert empty == shared.word(pe, fini + 88)
        zeros(pe, empty, 16)
        disp = shared.word(pe, init + 42)
        callbacks = [shared.word(pe, init + offset) for offset in (42, 52, 63, 68)]
        for target in callbacks:
            zeros(pe, target, 4)
        assert callbacks == [empty + 16 + 4 * i for i in range(4)]
        assert counter == callbacks[-1] + 4
        hooks = [shared.word(pe, init + offset) for offset in (79, 92, 105, 118, 131)]
        for hook, sink in zip(hooks, (shared.word(pe, addr) for addr in hooks)):
            assert relocs.get(hook) == 3
            zeros(pe, sink, 4)
        tls = shared.word(pe, fini + 31)
        arr = shared.word(pe, fini + 41)
        assert arr == counter + 4 and tls == arr + 4
        zeros(pe, tls, 24)
        zeros(pe, arr, 4)
        null = shared.word(pe, fini + 78)
        zeros(pe, null, 4)
        data = shared.word(pe, fini + 57)
        strings = type_names(pe, data, expected_names)
        plain = shared.word(pe, fini + 68)
        assert relocs.get(plain) == 3 and image_bytes(pe, shared.word(pe, plain), 8) == b'\x0a\x06String'
        dynamic = dynarray(pe, shared.word(pe, fini + 47), unit)
        assert all(relocs.get(init + offset) == 3 for offset in (19, 27, 42, 52, 63, 68, 79, 92, 105, 118, 131))
        assert all(relocs.get(fini + offset) == 3 for offset in (19, 31, 41, 47, 57, 68, 78, 88))
        declarations.append(dict(counter=counter, empty=empty, disp=disp, callbacks=callbacks, hooks=hooks,
                                 critical_section=tls, dynamic_array=arr, managed_string=null, static_strings=data,
                                 string_type=plain, dynamic_type=dynamic, string_values=strings))
    left, right = declarations
    for key in ('counter', 'empty', 'disp', 'string_type'):
        assert known.setdefault(left[key], right[key]) == right[key]
    a, b = left['dynamic_type']['slot'], right['dynamic_type']['slot']
    assert known.setdefault(a, b) == b
    for a, b in zip(left['hooks'], right['hooks']):
        assert known.setdefault(a, b) == b
    assert c_names[UNIT + '.EmptyParam'] == left['empty'] and c_names[UNIT + '.VarDispProc'] == left['disp']
    return known, dict(compiled_storage=left, native_storage=right, previous_witnesses=witnesses,
                       implicit_variant_clear=wrapper, disposition_error_source=accepted[va]['proof_sources'])


def prove(project, settings, cases, work):
    native = base.engine.load_image()
    assert digest(native.__data__) == BASELINE
    compiled, text = base.shared.compile_owned(base.helper, work, settings)
    entries = base.map_entries(text, compiled)
    mapped = defaultdict(set)
    for item in entries:
        mapped[item['symbol']].add(item['address'])
    names, _, spans, _ = names_and_bounds()
    ci, = mapped[UNIT + '.' + UNIT]
    cf, = mapped[UNIT + '.Finalization']
    ct, cslots = select_table(compiled, [ci])
    nt, nslots = select_table(native, [NI], NATIVE_STARTUP_TABLE)
    cslot, nslot = cslots.index((ci, cf)), nslots.index((NI, NF))
    assert nslot == 32 and ci - cf == 120
    sizes = (NSIZE[NI], NSIZE[NF])
    compiled_refs = shared.startup_ownership(compiled, ct, cslot, (ci, cf), sizes)
    native_refs = shared.startup_ownership(native, nt, nslot, (NI, NF), sizes)
    report_ref = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    accepted = {row['va']: row for row in read(ROOT / 'recovery/accepted.json')['functions']
                if report_ref not in row['proof_sources']}
    occupied = [(a, b) for row in accepted.values() for a, b in row['ranges']]
    occupied.extend((q['va'], q['va'] + q['size']) for layer in (project['pascal'], *project['pascal_layers'])
                    if layer.get('module') != HERE.name for q in layer['functions'])
    path = work / SOURCE
    source = path.read_text(encoding='latin1')
    ct_decl, = re.finditer(r'(?ms)^  CText: array \[varEmpty\.\.varInt64\] of string = \((.*?)\);', source)
    type_names = re.findall(r"'([^']+)'", ct_decl.group(1))
    assert len(type_names) == 21
    known, abi_evidence = bind(compiled, native, mapped, names, accepted, project, ci, cf, type_names)
    bounds = base.MapBounds(text, compiled, entries)
    lines = base.engine.line_tables(text, compiled)[UNIT.casefold()]
    candidates = {q['va']: q for q in read(INDEX)['rows'] if q['va'] in NSIZE}
    fixed = read(shared.FIXED_INDEX)['ranges']
    ch, = mapped['System.@HandleFinally']
    records, bodies = [], []
    for case in cases:
        va, size, role = (case[k] for k in ('va', 'size', 'role'))
        end = va + size
        assert size == NSIZE[va]
        assert names['variants.' + role] == {va}
        assert candidates[va]['candidate_ranges'] == [[va, end]] and str(va) not in fixed
        assert not any(a < end and va < b for a, b in occupied)
        assert not any(a < end and va < b for a, b, _ in spans)
        ca = ci if role == 'initialization' else cf
        upper, = [hi for lo, hi in bounds.contributions[UNIT.casefold()] if lo <= ca < hi]
        i = bisect_right(bounds.points, ca)
        if i < len(bounds.points):
            upper = min(upper, bounds.points[i])
        code, cfields = base.bounded_body(compiled, ca, upper, profile='recovery', finally_handlers=(ch,))
        raw, nfields = base.bounded_body(native, va, end, profile='recovery', finally_handlers=(shared.FINALLY,))
        assert len(code) == len(raw) == size
        role_start, = re.finditer(r'^' + role + '$', source, re.M)
        start_line = source.count('\n', 0, role_start.start()) + 1
        statement_count = 11 if role == 'initialization' else 2
        mapped_lines = sorted({line for at, line in lines if ca <= at < ca + size and line > start_line})
        assert len(mapped_lines) >= statement_count
        patches = prove_body(code, ca, compiled, raw, va, native, known, finally_handlers=(shared.FINALLY,))
        receipt = dict(compiled_va=ca, native_va=va, size=size, compiled_sha256=digest(code), native_sha256=digest(raw),
                       cfg_profile=PROFILE, unit_role=role, compiled_unit_index=cslot, compiled_initializer=ci,
                       compiled_finalizer=cf, compiled_finally_handlers=[ch],
                       instruction_sizes=[op.size for op in decode(code, ca)], patches=patches)
        assert replay_link(code, ca, compiled, va, receipt) == raw
        records.append(dict(va=va, size=size, unit=UNIT, name=role.capitalize(), map_symbol=UNIT + '.' + UNIT,
            baseline_sha256=receipt['native_sha256'], instructions=len(receipt['instruction_sizes']), indexed_bytes=0,
            link_proof=receipt, file_offset=native.get_offset_from_rva(va - project['image_base'])))
        bodies.append(dict(receipt, va=va, symbol='Variants.' + role.capitalize(), indexed_bytes=0,
                           outside_index_bytes=size, native_chunks=[dict(start=va, end=end)], status='full_pascal_exact',
                           code=code.hex(), native=raw.hex(),
                           source=dict(path=SOURCE, statement_line=start_line, detailed_map_lines=mapped_lines),
                           compiled_startup=dict(table=ct, slot=cslot, relocations=compiled_refs),
                           native_startup=dict(table=nt, slot=nslot, relocations=native_refs), abi=abi_evidence,
                           graph=shared.body_graph(code, ca, upper, cfields),
                           native_graph=shared.body_graph(raw, va, end, nfields)))
        occupied.append((va, end))
        print('proved', hex(va), size, bodies[-1]['symbol'], flush=True)
    assert resolve_layer(MapBindings(text, compiled), compiled, records) == {NI: ci, NF: cf}
    return records, bodies


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    assert (PROJECT / SOURCE).read_bytes() == STOCK.read_bytes().replace(b'unit Variants;', b'unit VariantView98af;', 1)
    project = read(PROJECT / 'project.json')
    seed, = [q for q in project['pascal_layers'] if q.get('module') == 'fast-script-98af']
    settings = {key: val for key, val in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    cases = read(HERE / 'cases.json')
    proof_path, pin_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    prior = [q for q in project['pascal_layers'] if q.get('module') == HERE.name]
    assert not args.install or not (prior or proof_path.exists() or pin_path.exists())
    with tempfile.TemporaryDirectory(prefix='variant-startup-', dir=ROOT / '.local') as temp:
        records, bodies = prove(project, settings, cases, Path(temp) / 'producer')
    total = sum(q['size'] for q in bodies)
    report = dict(module=HERE.name, accepted_count=len(bodies), full_native_bytes=total, indexed_bytes=0,
                  outside_index_bytes=total, source_edit_completed=False, runtime_tested=False, functions=bodies,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    layer = dict(settings, module=HERE.name, functions=records,
                 claim='Editable Delphi Variant runtime callback registration and paired managed storage finalization.')
    pins = read(PEER / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', PEER / 'verify.py', ABI_WITNESS, STOCK):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    pins.update({'decomp/recovered/' + s['path']: s['sha256'] for s in settings['sources']})
    data, pin_data = base.encode(report), base.encode(pins)
    if args.install:
        project['pascal_layers'].append(layer)
        manifest = base.v.ENC(project)
        proof_path.write_bytes(data)
        pin_path.write_bytes(pin_data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert prior == [layer] and proof_path.read_bytes() == data and pin_path.read_bytes() == pin_data
    print(f'{len(bodies)} verified Delphi bodies / {total} source bytes / {total} outside the fixed index')


if __name__ == '__main__':
    main()
