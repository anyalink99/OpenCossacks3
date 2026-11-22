"""Verify the SynEdit command-name managed-array finalizer and paired initializer."""
import argparse
from bisect import bisect_right
from collections import defaultdict
import importlib.util
from pathlib import Path
import re
import tempfile


HERE = Path(__file__).resolve().parent
MODULE = HERE.name
PREVIOUS = HERE.parent / 'delphi-extctrls-record-finalization-20261122'
spec = importlib.util.spec_from_file_location('_managed_record_contract', PREVIOUS / 'verify.py')
contract = importlib.util.module_from_spec(spec)
spec.loader.exec_module(contract)
ROOT, PROJECT, base, digest, read = (contract.ROOT, contract.PROJECT, contract.base, contract.digest, contract.read)
shared = contract.shared

from address_link import decode, image_bytes, prove_body, replay_link
from d7_unit_lifecycle import NATIVE_STARTUP_TABLE, PROFILE, resolve_layer, select_table
from map_binding import MapBindings
from recovery_scan_inputs import BASELINE, INDEX, names_and_bounds


UNIT = 'SynEditKeyCmds'
SLUG = UNIT.casefold()
VA, END, INITIALIZER = 0x8A8590, 0x8A85D5, 0x8A85D8
ARRAY, COUNT, NATIVE_SLOT = 0x8FB4BC, 101, 419
SOURCE = 'pascal-synedit79/upstream/SynEditKeyCmds.pas'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def declared_names(settings):
    source, = [item for item in settings['sources'] if item['path'] == SOURCE]
    text = (PROJECT / source['path']).read_text(encoding='latin1')
    declaration, = re.finditer(r'(?m)^\s*EditorCommandStrs: array\[0\.\.100\] of TIdentMapEntry = \(', text)
    body = text[declaration.end():].split(');', 1)[0]
    names = re.findall(r"Name:\s*'([^']+)'", body)
    require(len(names) == len(re.findall(r'\(Value:', body)) == COUNT, 'Different source command-name array')
    return names, text.count('\n', 0, declaration.start()) + 1


def compile_matching_slot(work, settings, link):
    expected = (link['compiled_initializer'], link['compiled_finalizer'], link['compiled_unit_index'])
    # DCC can emit another layout for this carrier. A fresh compile must
    # reproduce the same MAP symbols and startup slot as the admitted initializer.
    for attempt in range(5):
        destination = work if attempt == 0 else work.with_name(f'{SLUG}-{attempt}')
        compiled, detail = base.shared.compile_owned(base.helper, destination, settings)
        entries = base.map_entries(detail, compiled)
        symbols = defaultdict(set)
        for item in entries:
            symbols[item['segment'], item['symbol'].casefold()].add(item['address'])
        initializer, = symbols[1, f'{SLUG}.{SLUG}']
        finalizer, = symbols[1, f'{SLUG}.finalization']
        table, pairs = select_table(compiled, [initializer])
        slot = pairs.index((initializer, finalizer))
        if (initializer, finalizer, slot) == expected:
            return compiled, detail, entries, symbols, initializer, finalizer, table, slot
    raise ValueError('Different admitted Delphi startup slot after five fresh compilations')


def prove(project, seed, prior, native, work):
    size = END - VA
    init_link = prior['link_proof']
    require(init_link['cfg_profile'] == PROFILE and init_link['unit_role'] == 'initialization',
            'Different admitted initializer profile')
    settings = {key: value for key, value in seed.items() if key not in ('module', 'functions', 'claim', 'skipped')}
    source_names, line = declared_names(settings)
    compiled, detail, entries, symbols, initializer, at, table, slot = compile_matching_slot(work, settings, init_link)
    data, = symbols[2, f'{SLUG}.editorcommandstrs']
    native_table, native_pairs = select_table(native, [INITIALIZER], NATIVE_STARTUP_TABLE)
    require(native_pairs.index((INITIALIZER, VA)) == NATIVE_SLOT, 'Different native Delphi startup slot')
    initial = image_bytes(compiled, initializer, prior['size'])
    require(replay_link(initial, initializer, compiled, INITIALIZER, init_link)
            == image_bytes(native, INITIALIZER, prior['size']), 'Fresh paired initializer differs')
    sizes = (prior['size'], size)
    compiled_refs = shared.startup_ownership(compiled, table, slot, (initializer, at), sizes)
    native_refs = shared.startup_ownership(native, native_table, NATIVE_SLOT, (INITIALIZER, VA), sizes)
    compiled_storage = contract.storage(compiled, initializer, at, data, COUNT)
    native_storage = contract.storage(native, INITIALIZER, VA, ARRAY, COUNT)
    compiled_data = contract.entries(compiled, data, COUNT)
    original_data = contract.entries(native, ARRAY, COUNT)
    require(compiled_data == original_data and [name for _, name in original_data] == source_names,
            'Different compiled or source-owned SynEdit command-name records')
    require(native_storage['counter'] == 0x905480, 'Different native initialization counter')
    finally_at, = symbols[1, 'system.@handlefinally']
    finalize_array, = symbols[1, 'system.@finalizearray']
    require(read(shared.INTRINSICS)['System.@FinalizeArray'] == shared.FINALIZE_ARRAY
            and all(image_bytes(image, address, len(shared.FINALIZE_PREFIX)) == shared.FINALIZE_PREFIX
                    for image, address in ((compiled, finalize_array), (native, shared.FINALIZE_ARRAY))),
            'Different Delphi managed-array finalization ABI')
    known = {finally_at: shared.FINALLY, finalize_array: shared.FINALIZE_ARRAY,
             compiled_storage['counter']: native_storage['counter'], data: ARRAY,
             compiled_storage['descriptor']['cell']: native_storage['descriptor']['cell']}
    bounds = base.MapBounds(detail, compiled, entries)
    upper, = [hi for lo, hi in bounds.contributions[SLUG] if lo <= at < hi]
    index = bisect_right(bounds.points, at)
    if index < len(bounds.points):
        upper = min(upper, bounds.points[index])
    code, fields = base.bounded_body(compiled, at, upper, profile='recovery', finally_handlers=(finally_at,))
    original, native_fields = base.bounded_body(native, VA, END, profile='recovery', finally_handlers=(shared.FINALLY,))
    require(len(code) == len(original) == size, 'Different complete finalization extent')
    patches = prove_body(code, at, compiled, original, VA, native, known, finally_handlers=(shared.FINALLY,))
    link = dict(compiled_va=at, native_va=VA, size=size, compiled_sha256=digest(code),
                native_sha256=digest(original), cfg_profile=PROFILE, unit_role='finalization',
                compiled_finally_handlers=[finally_at], compiled_unit_index=slot,
                compiled_initializer=initializer, compiled_finalizer=at,
                instruction_sizes=[item.size for item in decode(code, at)], patches=patches)
    require(replay_link(code, at, compiled, VA, link) == original, 'Different exact replay')
    record = dict(va=VA, size=size, unit=UNIT, name='Finalization', map_symbol=f'{UNIT}.{UNIT}',
                  baseline_sha256=link['native_sha256'], indexed_bytes=0, link_proof=link,
                  file_offset=native.get_offset_from_rva(VA - project['image_base']),
                  instructions=len(link['instruction_sizes']))
    require(resolve_layer(MapBindings(detail, compiled), compiled, [record]) == {VA: at}, 'Wrong production MAP binding')
    row = dict(link, va=VA, symbol=f'{UNIT}.Finalization', indexed_bytes=0, outside_index_bytes=size,
               native_chunks=[dict(start=VA, end=END)], code=code.hex(), native=original.hex(), status='full_pascal_exact',
               source=dict(path=SOURCE, scope='EditorCommandStrs', declaration_line=line),
               graph=shared.body_graph(code, at, upper, fields),
               native_graph=shared.body_graph(original, VA, END, native_fields),
               ownership=dict(carrier=seed['module'], native_table=native_table, compiled_table=table,
                              native_unit_index=NATIVE_SLOT, compiled_unit_index=slot, entries=original_data,
                              native_startup_references=native_refs, compiled_startup_references=compiled_refs,
                              native_storage=native_storage, compiled_storage=compiled_storage))
    return dict(settings, module=MODULE, functions=[record], claim='Managed SynEdit array cleanup through the paired unit slot.'), row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    manifest_path = PROJECT / 'project.json'
    project = read(manifest_path)
    require(read(HERE / 'cases.json')['targets'] == [dict(va=VA, ranges=[[VA, END]])], 'Different claimed extent')
    proof_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    own = proof_path.relative_to(ROOT).as_posix()
    accepted = {item['va']: item for item in read(ROOT / 'recovery/accepted.json')['functions']
                if own not in item['proof_sources']}
    names, _, spans, _ = names_and_bounds()
    candidate, = [item for item in read(INDEX)['rows'] if item['va'] == VA]
    require(candidate['candidate_ranges'] == [[VA, END]] and names[f'{SLUG}.finalization'] == {VA}
            and not any(VA < high and low < END for low, high, _ in spans), 'Different native finalization ownership')
    seed, = [item for item in project['pascal_layers'] if any(row['va'] == INITIALIZER for row in item['functions'])]
    prior, = [item for item in seed['functions'] if item['va'] == INITIALIZER]
    require(accepted[INITIALIZER]['ranges'] == [[INITIALIZER, INITIALIZER + prior['size']]], 'Different initializer owner')
    installed = [item for item in project['pascal_layers'] if item.get('module') == MODULE]
    other = [span for item in accepted.values() for span in item['ranges']]
    other.extend((row['va'], row['va'] + row['size']) for item in [project['pascal'], *project['pascal_layers']]
                 if item not in installed for row in item['functions'])
    require(not any(VA < high and low < END for low, high in other), 'Overlapping accepted or installed finalization')
    native = base.engine.load_image()
    require(digest(native.__data__) == BASELINE, 'Different pinned finalization image')
    with tempfile.TemporaryDirectory(prefix='synf-', dir=ROOT / '.local') as tmp:
        layer, row = prove(project, seed, prior, native, Path(tmp) / SLUG)
    report = dict(module=MODULE, functions=[row], accepted_count=1, full_native_bytes=END - VA,
                  indexed_bytes=0, outside_index_bytes=END - VA, source_edit_completed=False, runtime_tested=False,
                  pins=dict(binary_sha256=BASELINE, index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    pins = read(PREVIOUS / 'inputs-sha256.json')
    for path in (Path(__file__), HERE / 'cases.json', PREVIOUS / 'verify.py', PREVIOUS / 'inputs-sha256.json'):
        pins[path.relative_to(ROOT).as_posix()] = digest(path.read_bytes())
    pins.update({'decomp/recovered/' + item['path']: item['sha256'] for item in layer['sources']})
    data, input_data = base.encode(report), base.encode(pins)
    if args.install:
        require(not installed and not proof_path.exists() and not pins_path.exists(), 'Already installed')
        project['pascal_layers'].append(layer)
        proof_path.write_bytes(data)
        pins_path.write_bytes(input_data)
        manifest_path.write_bytes(base.v.ENC(project))
    else:
        require(installed == [layer] and proof_path.read_bytes() == data and pins_path.read_bytes() == input_data,
                'Different installed SynEdit proof')
    print('Verified 69 source bytes and all 101 managed SynEdit command records')


if __name__ == '__main__':
    main()
