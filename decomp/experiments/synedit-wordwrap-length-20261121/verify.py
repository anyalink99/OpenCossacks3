"""Reproduce SynEdit's checked row length with its Delphi error resource."""
import argparse
import csv
import importlib.util
from pathlib import Path
import re
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
D = ROOT / 'decomp'
PROJECT = D / 'recovered'
MODULE = HERE.name
PREVIOUS = HERE.parent / 'synedit-wordwrap-updates-20261121' / 'verify.py'
spec = importlib.util.spec_from_file_location('_synedit_wordwrap_length', PREVIOUS)
wrap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wrap)
prior, v = wrap.prior, wrap.v
from address_link import resource_string_identity, relocation_types

VA, SIZE = 0x8A8FD8, 114
LEFT, RIGHT = 0x8A8ED8, 0x8A904C
SYMBOL = wrap.CLASS + 'GetRowLength'
SHARD = wrap.ANCHOR_PATHS[0]
STRINGS = D / 'reference/delphi7/Source/Rtl/Common/RTLConsts.pas'
read, sha, encoded, image = wrap.read, wrap.sha, wrap.encoded, wrap.image


def inputs():
    pins = wrap.inputs()
    for path in (Path(__file__).resolve(), STRINGS):
        pins[path.relative_to(D).as_posix()] = sha(path.read_bytes())
    return pins


def list_index_error(compiled, native, names):
    literal, = re.findall(r"^\s*SListIndexError\s*=\s*'([^']+)';", STRINGS.read_text(encoding='latin1'), re.M)
    assert 'TList.Error( SListIndexError, aRow );' in wrap.SOURCE.read_text(encoding='latin1')
    evidence = []
    for pe, slot, module in ((compiled, 0x4784C4, names['SysInit.HInstance']), (native, 0x8FC920, 0x8FD668)):
        assert relocation_types(pe).get(slot) == 3
        pointer = image(pe, slot, 4)
        descriptor = int.from_bytes(pointer, 'little')
        assert resource_string_identity(pe, descriptor) == (module, {0: literal})
        evidence.append(dict(slot=slot, pointer_sha256=sha(pointer), descriptor=descriptor, module=module))
    return dict(name='SListIndexError', text=literal, slots=evidence, source_credit=0)


def proof(native, index, manifest, pins, home):
    home.mkdir()
    compiled, text, entries = v.compiler(home, manifest)
    names, bindings, spans, evidence, _ = v.binding_inventory(compiled, native, entries, text, manifest)
    symbols = prior.code_symbols(text, compiled, wrap.UNIT, allow_methods=True)
    at = names[SYMBOL]
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    installed = {row['va']: row for layer in [manifest['pascal'], *manifest['pascal_layers']]
                 if layer.get('module') != MODULE for row in layer['functions']}
    anchors = []
    for va in (LEFT, RIGHT):
        row, = [row for row in read(SHARD)['functions'] if row['va'] == va]
        assert row == installed[va]
        size, ca = row['size'], names[row['map_symbol']]
        assert any(q['va'] == va and q['ranges'] == [[va, va + size]] for q in ledger)
        code, raw = image(compiled, ca, size), image(native, va, size)
        assert prior.replay_link(code, ca, compiled, va, row['link_proof']) == raw
        anchors.append(dict(va=va, compiled_va=ca, size=size, native_sha256=sha(raw), symbol=row['map_symbol']))
    left, right = anchors
    assert {ca for ca in symbols if left['compiled_va'] < ca < right['compiled_va']} == {at}
    assert [q['symbol'] for q in entries if q['address'] == at and q['segment'] == 1] == [SYMBOL]
    assert symbols[at]['upper_bound'] == right['compiled_va']
    assert wrap.alignment(compiled, left['compiled_va'] + left['size'], at) == wrap.alignment(native, LEFT + left['size'], VA)
    assert wrap.alignment(compiled, at + SIZE, right['compiled_va']) == wrap.alignment(native, VA + SIZE, RIGHT)
    with wrap.NATIVE_ENTRIES.open(encoding='utf-8', newline='') as stream:
        candidate, = [q for q in csv.DictReader(stream) if q['kind'] == 'idr_label' and LEFT < int(q['address']) < RIGHT]
    assert int(candidate['address']) == VA and candidate['name'] == '_Unit422.sub_008A8FD8'
    resource = list_index_error(compiled, native, names)
    c_slot, n_slot = resource['slots']
    assert any(q['kind'] == 'named_class_slot' and q['class_name'] == 'TList' and q['offset'] == 12
               and q['native_va'] == 0x424C54 for q in evidence)
    assert bindings.get(c_slot['slot'], n_slot['slot']) == n_slot['slot']
    bindings[c_slot['slot']] = n_slot['slot']
    cf, nf = names['System.@HandleFinally'], 0x404D1C
    code, cg = v.b.prior.managed.bounded(compiled, at, right['compiled_va'], cf)
    raw, ng = v.b.prior.managed.bounded(native, VA, RIGHT, nf)
    assert len(code) == len(raw) == SIZE
    source = prior.source_owner(SYMBOL, at, SIZE, text, compiled, wrap.SOURCE)
    patches = prior.prove_body(code, at, compiled, raw, VA, native, bindings, spans=spans, finally_handlers=(nf,))
    resource_patch, = [p for p in patches if p['compiled_target'] == c_slot['slot']]
    resource_patch['dependency'] = dict(va=c_slot['slot'], size=4, sha256=c_slot['pointer_sha256'])
    link = dict(schema=1, native_va=VA, compiled_va=at, size=SIZE, compiled_sha256=sha(code),
                native_sha256=sha(raw), instruction_sizes=[i.size for i in prior.decode(code, at)],
                patches=patches, compiled_finally_handlers=[cf])
    assert prior.replay_link(code, at, compiled, VA, link) == raw
    end = VA + SIZE
    assert not any(q['va'] < end and VA < q['va'] + q['size'] for q in installed.values())
    assert not any(q['start'] < end and VA < q['end'] for row in index['ranges'].values() for q in row['chunks'])
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    assert all(q['va'] == VA and q['ranges'] == [[VA, end]] and proof_path in q['proof_sources']
               for q in ledger if any(lo < end and VA < hi for lo, hi in q['ranges']))
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == 'synedit-78']
    row = dict(unit=wrap.UNIT, name=SYMBOL.split('.', 1)[1], map_symbol=SYMBOL, va=VA, size=SIZE,
               indexed_bytes=0, instructions=len(link['instruction_sizes']), link_proof=link,
               baseline_sha256=sha(raw), file_offset=native.get_offset_from_rva(VA - manifest['image_base']))
    layer = dict(seed, module=MODULE, origin='recovered_pascal', functions=[row],
                 claim='Checked visual-row length using the original Delphi bounds-error resource.')
    body = dict(**link, va=VA, symbol=SYMBOL, map_symbol=SYMBOL, name=row['name'], code=code.hex(),
                native=raw.hex(), compiled_graph=cg, native_graph=ng, source=source, owner_bounds=anchors,
                idr_entry=candidate['name'], resource=resource, indexed_bytes=0, native_chunks=[],
                outside_index_bytes=SIZE, status='full_pascal_exact')
    document = dict(module=MODULE, functions=[body], accepted_count=1, full_native_bytes=SIZE,
                    indexed_bytes=0, outside_index_bytes=SIZE,
                    sources={q['path']:q['sha256'] for q in seed['sources']},
                    pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
                    source_edit_tested=False, runtime_tested=False)
    print(SYMBOL, SIZE, 'bytes verified', flush=True)
    return layer, document


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    native, index, manifest, pins = v.b.base.p.inputs()
    pinned = inputs()
    layer, document = proof(native, index, manifest, pins, ROOT / '.local' / ('row-' + uuid4().hex[:7]))
    assert pinned == inputs()
    frozen, inventory = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    old = [q for q in manifest['pascal_layers'] if q.get('module') == MODULE]
    if args.install:
        assert not old and not frozen.exists() and not inventory.exists()
        manifest['pascal_layers'].append(layer)
        (PROJECT / 'project.json').write_bytes(encoded(manifest))
        frozen.write_bytes(encoded(document))
        inventory.write_bytes(encoded(pinned))
    else:
        assert old == [layer] and frozen.read_bytes() == encoded(document) and inventory.read_bytes() == encoded(pinned)


if __name__ == '__main__':
    main()
