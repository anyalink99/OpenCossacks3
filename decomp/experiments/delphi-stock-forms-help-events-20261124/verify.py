"""Verify complete legacy Forms help callback bodies against fresh Delphi output."""
import argparse
from bisect import bisect_right
from collections import defaultdict
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
REC = D / 'recovered'
EXP = HERE.parent
STOCK = D / 'reference/delphi7/Source/Vcl/Forms.pas'
HELP_INTERFACE = D / 'reference/delphi7/Source/Rtl/Common/HelpIntfs.pas'
META = D / 'reference/delphi_metadata.json'
HISTORICAL = D / 'reference/native_ranges.json'
STEM = 'pascal-stock-forms-help'
SOURCE = STEM + '/Forms.pas'
ENTRY = STEM + '/DragProbe.dpr'
SEED = 'library-vcl-drag-and-undock-20261121'
FINALLY = 0x404d1c
BASE_GRAPH = EXP / 'regex-62/bitset_finally.py'
DONOR = EXP / 'fast-vcl-111/proof.json'
TOTAL = 235
FIELDS = {
    'Forms.Screen': (0x900038, 0x476bf0, 11),
    'Forms.Application': (0x900034, 0x473400, 1),
}
CALLS = {
    'System.@HandleFinally': FINALLY,
    'System.@LStrClr': 0x405400,
    'Forms.TApplication.ValidateHelpSystem': 0x47d3b8,
    'Forms.TApplication.GetCurrentHelpFile': 0x47dc28,
    'Forms.DoOnHelp': 0x47cdbc,
}

sys.path[:0] = [str(ROOT / 'tools'), str(D / 'toolchain/c3')]
from address_link import decode, image_bytes, prove_body, relocation_types, replay_link, sha
from project_manifest import encode
from recovery_carriers import EXCLUDED, compile_workspace
from recovery_scan_engine import declarations, line_tables, load_image, map_entries
from recovery_scan_inputs import IDR, INDEX, Intervals, names_and_bounds, read

spec = spec_from_file_location('forms_help_complete_graph', BASE_GRAPH)
graph = module_from_spec(spec)
spec.loader.exec_module(graph)

HELP = '''function DoOnHelp(Command: Word; Data: Longint; var CallHelp: Boolean): Boolean;
var
  ActiveForm: TCustomForm;
begin
  Result := False;
  CallHelp := True;
  ActiveForm := Screen.ActiveCustomForm;
  if Assigned(ActiveForm) and Assigned(ActiveForm.FOnHelp) then
    Result := ActiveForm.FOnHelp(Command, Data, CallHelp)
  else if Assigned(Application.FOnHelp) then
    Result := Application.FOnHelp(Command, Data, CallHelp);
end;

function TApplication.HelpContext(Context: THelpContext): Boolean;
var
  CallHelp: Boolean;
begin
  Result := DoOnHelp(HELP_CONTEXT, Context, CallHelp);
  if CallHelp and not Result then
    if ValidateHelpSystem then
      HelpSystem.ShowContextHelp(Context, GetCurrentHelpFile)
    else
      Result := False;
end;

'''


def source_recipe(seed):
    original, = [row['path'] for row in seed['sources'] if row['path'].endswith('/Forms.pas')]
    baseline = (REC / original).read_bytes().replace(b'\r\n', b'\n')
    start = baseline.index(b'function TApplication.HelpContext(Context: THelpContext): Boolean;\nbegin')
    end = baseline.index(b'function TApplication.HelpCommand(', start)
    assert (REC / SOURCE).read_bytes() == baseline[:start] + HELP.encode('ascii') + baseline[end:]
    stock = STOCK.read_bytes().replace(b'\r\n', b'\n')
    for line in (b'ActiveForm := Screen.ActiveCustomForm;',
                 b'if Assigned(ActiveForm) and Assigned(ActiveForm.FOnHelp) then',
                 b'Result := ActiveForm.FOnHelp(Command, Data, CallHelp)',
                 b'HelpSystem.ShowContextHelp(Context, GetCurrentHelpFile)'):
        assert line in stock
    original_entry = seed['source_directory'] + '/' + seed['entry_point']
    assert (REC / ENTRY).read_bytes() == (REC / original_entry).read_bytes().replace(b'\r\n', b'\n')
    settings = {k: v for k, v in seed.items() if k not in EXCLUDED}
    settings.update(source_directory=STEM, entry_point=Path(ENTRY).name,
                    sources=[*[r for r in seed['sources'] if r['path'] not in (original, original_entry)],
                             *[dict(path=p, sha256=sha((REC / p).read_bytes())) for p in (SOURCE, ENTRY)]])
    return settings, (REC / original, REC / original_entry)


def symbol_bindings(mapped, native, ledger, project):
    bindings = {}
    evidence = {}
    names, _, _, _ = names_and_bounds()

    def find(segment, name):
        at, = mapped[segment, name.casefold()]
        return at

    for symbol, address in CALLS.items():
        label = symbol.casefold() if symbol != 'Forms.DoOnHelp' else 'forms.sub_0047cdbc'
        assert names[label] == {address}
        compiled = find(1, symbol)
        bindings[compiled] = address
        evidence[compiled] = dict(symbol=symbol, kind='named_call', native=address)
    fallback = DONOR.relative_to(ROOT).as_posix()
    donor_proof = {r['va']: r for r in read(DONOR)['functions']}
    donor_manifest = next(row for row in project['pascal_layers'] if row.get('module') == 'fast-vcl-111')
    donor_rows = {r['va']: r for r in donor_manifest['functions']}
    relocations = relocation_types(native)
    for symbol, (address, va, off) in FIELDS.items():
        body = donor_rows[va]
        line = donor_proof[va]
        assert fallback in ledger[va]['proof_sources']
        assert ledger[va]['ranges'] == [[va, va + body['size']]]
        assert sha(image_bytes(native, va, body['size'])) == body['baseline_sha256'] == line['native_sha256']
        operand, = [r for r in body['link_proof']['patches'] if r['offset'] == off]
        assert operand['kind'] == 'image_memory' and not operand['relative'] and operand['width'] == 4
        assert relocations.get(va + off) == 3 and operand['native_target'] == address
        assert struct.unpack('<I', image_bytes(native, va + off, 4))[0] == address
        compiled = find(2, symbol)
        bindings[compiled] = address
        evidence[compiled] = dict(symbol=symbol, kind='accepted_global_operand', native=address,
                                  donor=va, offset=off, proof=fallback)
    return bindings, evidence, find(1, 'System.@HandleFinally')


def abi_contract(native, cases, bodies):
    meta = read(META)
    assert meta['input_sha256'] == sha(native.__data__)
    cl, = [c for c in meta['classes'] if c['name'] == 'TForm' and c['unit'] == 'Forms']
    event, = [p for p in cl['properties'] if p['name'] == 'OnHelp']
    assert event['get'] == dict(kind='Field', value=0x2a8)
    hook = bodies[cases[0]['va']]
    context = bodies[cases[1]['va']]
    assert hook[44:50] == bytes.fromhex('ff96a8020000')
    assert hook[87:93] == bytes.fromhex('ff93f0000000')
    assert context[89:92] == bytes.fromhex('ff5610')
    assert context[37:41] == bytes.fromhex('66b80100')
    interface = HELP_INTERFACE.read_bytes().replace(b'\r\n', b'\n')
    assert b'procedure ShowHelp(const HelpKeyword, HelpFileName: String);\n   procedure ShowContextHelp(' in interface
    return dict(callback_result='AL Boolean', help_context_command=1, command_register='AX',
                context_register='EDX', call_help_register='ECX', form_event_offset=0x2a8,
                application_event_offset=0xf0, method_pointer_data_at=4, show_context_vmt_slot=0x10,
                previous_help_hook_trace='active custom form before Application')


def prove(compiled, detail, native, cases, ledger, project):
    text = detail.read_text(encoding='latin1')
    mapped = defaultdict(set)
    for row in map_entries(text, compiled):
        mapped[row['segment'], row['symbol'].casefold()].add(row['address'])
    starts = sorted({a for (segment, _), entries in mapped.items() if segment == 1 for a in entries})
    bindings, witnesses, handle_finally = symbol_bindings(mapped, native, ledger, project)
    history = read(HISTORICAL)
    native_names, native_ends, spans, _ = names_and_bounds()
    source_lines = line_tables(text, compiled)['forms']
    source_index = declarations.source_index(REC / SOURCE)
    c_fixes, n_fixes = relocation_types(compiled), relocation_types(native)
    verified = []
    rows = []
    bodies = {}
    for case in cases:
        va, size, label = case['va'], case['size'], case['symbol']
        ca, = mapped[1, label.casefold()]
        native_symbol = label.casefold() if label != 'Forms.DoOnHelp' else 'forms.sub_0047cdbc'
        assert native_names[native_symbol] == {va}
        assert not any(a < va + size and va < b and owner != va for a, b, owner in spans)
        assert native_ends[va] <= va + size
        code, copied_cfg = graph.bounded(compiled, ca, starts[bisect_right(starts, ca)], handle_finally)
        raw, native_cfg = graph.bounded(native, va, va + size, FINALLY)
        assert len(code) == len(raw) == size
        ownership = declarations.source_owner(source_index, source_lines, label.casefold(), ca, size)
        assert ownership['parent'] is None
        native_handlers = (FINALLY,) if native_cfg['frames'] else ()
        compiled_handlers = [handle_finally] if copied_cfg['frames'] else []
        assert len(native_handlers) == len(compiled_handlers) == (1 if label.endswith('.HelpContext') else 0)
        patches = prove_body(code, ca, compiled, raw, va, native, bindings, finally_handlers=native_handlers)
        link = dict(schema=1, compiled_va=ca, native_va=va, size=size,
                    compiled_sha256=sha(code), native_sha256=sha(raw), patches=patches,
                    instruction_sizes=[i.size for i in decode(code, ca)],
                    compiled_finally_handlers=compiled_handlers)
        assert replay_link(code, ca, compiled, va, link) == raw
        observed = []
        for patch in patches:
            target = patch['compiled_target']
            if target not in witnesses:
                continue
            witness = witnesses[target]
            assert patch['native_target'] == witness['native']
            offset = patch['offset']
            if witness['kind'] == 'accepted_global_operand':
                assert c_fixes.get(ca + offset) == n_fixes.get(va + offset) == 3
            observed.append(dict(witness, operand=offset, compiled=target))
        if label == 'Forms.DoOnHelp':
            assert [w['symbol'] for w in observed] == ['Forms.Screen', 'Forms.Application', 'Forms.Application']
        else:
            assert {w['symbol'] for w in observed} == set(CALLS)
        chunks = history['ranges'][str(va)]['chunks']
        indexed = sum(r['end'] - r['start'] for r in chunks)
        verified.append(dict(link, va=va, symbol=label, status='full_pascal_exact', code=code.hex(),
                             native=raw.hex(), graph=copied_cfg, native_graph=native_cfg,
                             source=dict(path=SOURCE, ownership=ownership), native_chunks=chunks,
                             indexed_bytes=indexed, outside_index_bytes=size-indexed,
                             operand_witnesses=observed))
        rows.append(dict(va=va, unit='Forms', name=label.split('.', 1)[1], map_symbol=label,
                         size=size, file_offset=native.get_offset_from_rva(va-project['image_base']),
                         baseline_sha256=sha(raw), indexed_bytes=indexed, instructions=len(link['instruction_sizes']),
                         link_proof=link))
        bodies[va] = raw
    assert sum(row['indexed_bytes'] for row in rows) == 219
    return verified, rows, abi_contract(native, cases, bodies)


def verify(install, preview):
    assert not sys.flags.optimize and not (install and preview)
    path = REC / 'project.json'
    project = read(path)
    installed = [row for row in project['pascal_layers'] if row.get('module') == HERE.name]
    assert bool(installed) == bool(not install and not preview)
    cases = read(HERE / 'cases.json')['targets']
    assert cases == [dict(symbol='Forms.DoOnHelp', va=0x47cdbc, size=101),
                     dict(symbol='Forms.TApplication.HelpContext', va=0x47ceb4, size=134)]
    ledger = {r['va']: r for r in read(ROOT / 'recovery/accepted.json')['functions']}
    report_source = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    occupied = [tuple(p) for row in ledger.values() if not installed or report_source not in row['proof_sources']
                for p in row['ranges']]
    occupied += [(r['va'], r['va'] + r['size']) for layer in [project['pascal'], *project['pascal_layers']]
                 if layer not in installed for r in layer['functions']]
    present = Intervals(occupied)
    assert all(not present.overlaps(r['va'], r['va'] + r['size']) for r in cases)
    seed, = [row for row in project['pascal_layers'] if row.get('module') == SEED]
    settings, source_base = source_recipe(seed)
    native = load_image()
    assert sha(native.__data__) == project['original_sha256']
    with TemporaryDirectory(prefix='forms-help-proof-', dir=ROOT / '.local') as tmp:
        compiled, detail = compile_workspace(Path(tmp) / 'carrier', settings)
        functions, rows, abi = prove(compiled, detail, native, cases, ledger, project)
    layer = dict(settings, module=HERE.name, origin='recovered_pascal', functions=rows,
                 claim='Complete Forms help event dispatcher and HelpContext')
    report = dict(module=HERE.name, functions=functions, full_native_bytes=TOTAL, indexed_bytes=219,
                  outside_index_bytes=16, accepted_count=len(functions), abi=abi,
                  pins=dict(binary_sha256=project['original_sha256'], index_sha256=sha(HISTORICAL.read_bytes())),
                  runtime_tested=False, source_edit_tested=False)
    files = {Path(__file__), HERE / 'cases.json', STOCK, HELP_INTERFACE, META, DONOR, IDR, INDEX, HISTORICAL, BASE_GRAPH,
             *source_base, ROOT / 'tools/recovery_carriers.py', ROOT / 'tools/recovery_scan_inputs.py',
             D / 'toolchain/c3/address_link.py', EXP / 'save-replay-38/carrier_compile.py'}
    files.update(REC / row['path'] for row in settings['sources'])
    pins = {f.relative_to(ROOT).as_posix(): sha(f.read_bytes()) for f in sorted(files)}
    output, inputs = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if install:
        assert not output.exists()
        project['pascal_layers'].append(layer)
        path.write_bytes(encode(project))
        output.write_bytes(encode(report))
        inputs.write_bytes(encode(pins))
    elif not preview:
        assert installed == [layer] and report == read(output) and pins == read(inputs)
    print('235 unique Pascal bytes: Forms help callback and complete HelpContext.', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--prove-only', action='store_true')
    args = parser.parse_args()
    verify(args.install, args.prove_only)
