"""Reproduce the source-owned width-one SynEdit tab expansion routine."""
import argparse
import csv
import dataclasses
import importlib.util
from pathlib import Path
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
PREVIOUS = HERE.parent / 'synedit-wordwrap-updates-20261121' / 'verify.py'
spec = importlib.util.spec_from_file_location('_synedit_tabs', PREVIOUS)
wrap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wrap)
prior, v = wrap.prior, wrap.v

VA, SIZE = 0x8A2EBC, 79
LEFT, RIGHT = 0x8A2E98, 0x8A2F0C
UNIT = 'SynEditMiscProcs'
SYMBOL, SCAN = UNIT + '.ConvertTabs1Ex', UNIT + '.GetHasTabs'
SOURCE = PROJECT / 'pascal-synedit78/upstream/SynEditMiscProcs.pas'
PREVIOUS_SCAN = HERE.parent / 'recovery-pipeline-20261016/sol-repeat/report.json'
read, sha, encoded, image = wrap.read, wrap.sha, wrap.encoded, wrap.image


def inputs():
    pins = wrap.inputs()
    for path in (Path(__file__).resolve(), PREVIOUS_SCAN):
        pins[path.relative_to(D).as_posix()] = sha(path.read_bytes())
    return pins


def graph(value):
    return value if isinstance(value, dict) else [dataclasses.asdict(row) for row in value]


def recover(native, index, manifest, pins, home):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, _, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    bounds = prior.code_symbols(text, compiled, UNIT, allow_methods=True)
    at, left = names[SYMBOL], names[SCAN]
    assert [row['symbol'] for row in entries if row['address'] == at and row['segment'] == 1] == [SYMBOL]
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    accepted = {q['va']:q for q in ledger}
    installed = {q['va']:q for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for q in layer['functions']}
    assert accepted[LEFT]['ranges'] == [[LEFT, LEFT + 34]]
    assert PREVIOUS_SCAN.relative_to(D).as_posix() in accepted[LEFT]['proof_sources']
    left_code, _ = prior.bounded_body(compiled, left, at, profile='recovery')
    left_raw, _ = prior.bounded_body(native, LEFT, VA, profile='recovery')
    assert len(left_code) == len(left_raw) == 34 and left_code == left_raw
    for pe, start, data in ((compiled, left, left_code), (native, LEFT, left_raw)):
        fields = prior.address_fields(prior.decode(data, start), start, pe)
        assert all(field.relative and start <= field.target < start + len(data) for field in fields)
    assert bindings.get(left, LEFT) == LEFT
    bindings[left] = LEFT
    seed, = [row for row in manifest['pascal_layers'] if row.get('module') == 'synedit-78']
    right, = [q for q in seed['functions'] if q['va'] == RIGHT]
    upper, right_size = names[right['map_symbol']], right['size']
    assert right == installed[RIGHT] and accepted[RIGHT]['ranges'] == [[RIGHT, RIGHT + right_size]]
    code, raw = image(compiled, upper, right_size), image(native, RIGHT, right_size)
    assert prior.replay_link(code, upper, compiled, RIGHT, right['link_proof']) == raw
    assert bounds[at]['upper_bound'] == upper and {q for q in bounds if left < q < upper} == {at}
    assert wrap.alignment(compiled, left + 34, at) == wrap.alignment(native, LEFT + 34, VA)
    assert wrap.alignment(compiled, at + SIZE, upper) == wrap.alignment(native, VA + SIZE, RIGHT)
    with wrap.NATIVE_ENTRIES.open(encoding='utf-8', newline='') as stream:
        candidate, = [q for q in csv.DictReader(stream) if q['kind'] == 'idr_label' and LEFT < int(q['address']) < RIGHT]
    assert int(candidate['address']) == VA and candidate['name'] == '_Unit418.sub_008A2EBC'
    code, cg = prior.bounded_body(compiled, at, upper, profile='recovery')
    raw, ng = prior.bounded_body(native, VA, RIGHT, profile='recovery')
    assert len(code) == len(raw) == SIZE
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans)
    call, = [q for q in patches if q['compiled_target'] == left]
    assert call['native_target'] == LEFT and call['relative']
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code), native_sha256=sha(raw),
                instruction_sizes=[q.size for q in prior.decode(code, at)], patches=patches, compiled_finally_handlers=[])
    assert prior.replay_link(code, at, compiled, VA, link) == raw
    end = VA + SIZE
    assert not any(q['va'] < end and VA < q['va'] + q['size'] for q in installed.values())
    assert not any(q['start'] < end and VA < q['end'] for row in index['ranges'].values() for q in row['chunks'])
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA, end]] and proof_path in q['proof_sources']
               for q in ledger if any(a < end and VA < z for a, z in q['ranges']))
    row = dict(unit=UNIT, name='ConvertTabs1Ex', map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=0,
               instructions=len(link['instruction_sizes']), link_proof=link, baseline_sha256=sha(raw),
               file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    layer = dict(seed, module=MODULE, claim='Editable width-one AnsiString tab expansion.',
                 origin='recovered_pascal', functions=[row])
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(), native=raw.hex(),
                compiled_graph=graph(cg), native_graph=graph(ng),
                source=prior.source_owner(SYMBOL, at, SIZE, text, compiled, SOURCE), idr_entry=candidate['name'],
                owner_bounds=[dict(va=LEFT, compiled_va=left, native_sha256=sha(left_raw), size=34, name=SCAN),
                              dict(va=RIGHT, compiled_va=upper, native_sha256=right['baseline_sha256'],
                                   size=right_size, name=right['map_symbol'])],
                indexed_bytes=0, outside_index_bytes=SIZE, native_chunks=[], status='full_pascal_exact')
    doc = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE,
               indexed_bytes=0, outside_index_bytes=SIZE,
               sources={q['path']:q['sha256'] for q in seed['sources']},
               pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
               source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = v.b.base.p.inputs()
    pinned = inputs()
    layer, document = recover(native, index, manifest, pins, ROOT/'.local'/('tabs-' + uuid4().hex[:7]))
    assert pinned == inputs()
    frozen, inventory = HERE/'proof.json', HERE/'inputs-sha256.json'
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT/'project.json').write_bytes(encoded(manifest))
        frozen.write_bytes(encoded(document))
        inventory.write_bytes(encoded(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encoded(document) and inventory.read_bytes() == encoded(pinned)


if __name__ == '__main__':
    main()
