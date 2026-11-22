"""Rebuild the RegExpr repetition and matching routines with exact switch replay."""
import argparse
import importlib.util
import json
from pathlib import Path
import sys
import tempfile

import capstone
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
C3 = ROOT / 'decomp/toolchain/c3'
REF = ROOT / 'decomp/reference'
REC = ROOT / 'decomp/recovered'
SEED = EXP / 'regex-unquote-20261122/verify.py'
MODULE = HERE.name
CONSTRUCTOR = EXP / 'library-regexpr-defaults-20261121/proof.json'
TARGETS = EXP / 'regex-62/targets.json'
CATALOG = REF / 'library_matches.json'
FUNCTIONS = (
    ('RegExpr.TRegExpr.regrepeat', 0x4ADB80, 0x4ADE68, 0x4ADE68, 11, 2, 1),
    ('RegExpr.TRegExpr.MatchPrim', 0x4ADE84, 0x4AE835, 0x4AE838, 26, 3, 4),
)

sys.path[:0] = [str(ROOT / 'tools'), str(C3)]
from address_link import decode, image_bytes, load_pe, sha
from d7_regexpr_switch import bounded, prove, replay
from graph_link import bounded_body, code_symbols
from library_batch import map_entries
from project_manifest import encode, ensure


spec = importlib.util.spec_from_file_location('_regex_carrier_shared', SEED)
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
read = common.read
require = common.require


def callback_frame(instructions, callbacks, errors):
    indirect = [i for i in instructions if i.group(capstone.CS_GRP_CALL) and i.operands[0].type != X86_OP_IMM]
    require(all(i.operands[0].type == X86_OP_MEM and not i.operands[0].mem.segment for i in indirect),
            'Different indirect matcher operand')
    calls = [[i.address - instructions[0].address, i.operands[0].mem.disp] for i in indirect]
    offsets = [disp for _, disp in calls]
    require(len(calls) == callbacks + errors and offsets.count(0x120) == callbacks
            and offsets.count(0) == errors, 'Different indirect matcher call ABI')
    return calls


def match_bindings(native, compiled, named, ledger, baseline):
    targets = read(TARGETS)
    report = read(common.REPORT)
    catalog = read(CATALOG)
    require(catalog['input_sha256'] == baseline, 'Different RTL catalog image')
    labels = {'System.Move': 0x403104, 'SysUtils.StrLen': 0x40D690}
    for symbol, va in labels.items():
        candidates = {int(row['address'], 16) for row in catalog['identities'] + catalog['matches']
                      if row['symbol'].casefold() == symbol.casefold()}
        require(candidates == {va}, f'Different independent {symbol} address')
    regnext = common.admitted(report, ledger, native, 0x4ADE68, 'RegExpr.TRegExpr.regnext')
    regnext_at = named(regnext['symbol'])
    require(sha(image_bytes(compiled, regnext_at, regnext['size'])) == regnext['compiled_sha256'],
            'Fresh regnext differs from the admitted ABI witness')
    labels.update({regnext['symbol']: regnext['va'], FUNCTIONS[0][0]: FUNCTIONS[0][1]})
    require(all(targets.get(symbol) == va for symbol, va in labels.items() if symbol.startswith('RegExpr.')),
            'Different pinned RegExpr target inventory')
    return {named(symbol): va for symbol, va in labels.items()}, labels


def constructor_witness(native, ledger):
    va = 0x4AB874
    old, = [row for row in read(CONSTRUCTOR)['functions'] if row['va'] == va]
    raw = image_bytes(native, va, old['size'])
    owner, = [row for row in ledger['functions'] if row['va'] == va]
    require(CONSTRUCTOR.relative_to(ROOT).as_posix() in owner['proof_sources']
            and owner['ranges'] == [[va, va + len(raw)]] and old['native_sha256'] == sha(raw),
            'Different admitted constructor extent')
    writes = [op.address for op in decode(raw, va) if op.mnemonic == 'mov'
              and op.operands[0].type == X86_OP_MEM and op.operands[0].mem.disp == 0x120]
    require(len(writes) == 1, 'Different callback field assignment in the admitted constructor')
    return writes[0]


def measure(manifest, stage):
    native = load_pe((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    baseline = sha(native.__data__)
    require(baseline == manifest['original_sha256'], 'Different pinned baseline')
    require(read(HERE / 'cases.json')['targets'] == [dict(va=va, ranges=[[va, end]])
            for _, va, end, *_ in FUNCTIONS], 'Different guarded ranges')
    layer, compiled, detail = common.compile_layer(manifest, stage)
    layer['module'] = MODULE
    entries = map_entries(detail, compiled)

    def named(symbol):
        at, = {row['address'] for row in entries if row['symbol'].casefold() == symbol.casefold()}
        return at

    code_map = code_symbols(detail, compiled, 'RegExpr', allow_methods=True)
    src = common.load('_regex_matcher_source', common.SOURCE_OWNER)
    source = src.source_index(stage / common.SOURCE)
    lines = common.load('_regex_matcher_linemap', common.MAP_LINES).line_table(detail, compiled, 'RegExpr')
    ledger = read(ROOT / 'recovery/accepted.json')
    bindings, labels = match_bindings(native, compiled, named, ledger, baseline)
    metadata = read(common.METADATA)
    klass, = [row for row in metadata['classes'] if row['name'] == 'TRegExpr']
    require(metadata['input_sha256'] == baseline and klass['size'] == 336, 'Different native RegExpr class')
    vmt, = common.load('_regex_matcher_vmt', common.VMT_READER).vmts(compiled, 'TRegExpr')
    wrapper, wrapper_fields = bounded_body(native, 0x4AEBB8, 0x4AEBFC, 'recovery')
    incoming = [field.offset for field in wrapper_fields if field.relative and field.target == FUNCTIONS[1][1]]
    require(len(wrapper) == 65 and incoming == [42], 'Different native caller ownership of MatchPrim')
    abi = dict(native_error=common.vmt_slot(native, klass['vmt'], common.ERROR),
               compiled_error=common.vmt_slot(compiled, vmt, named('RegExpr.TRegExpr.Error')),
               native_instance_size=klass['size'], native_wrapper_sha256=sha(wrapper), native_incoming_call=incoming[0],
               native_callback_assignment=constructor_witness(native, ledger))
    owners = read(common.INDEX)['ranges']
    proof_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    other = [span for row in ledger['functions'] if proof_path not in row['proof_sources'] for span in row['ranges']]
    other.extend((f['va'], f['va'] + f['size']) for item in [manifest['pascal'], *manifest['pascal_layers']]
                 if item.get('module') != MODULE for f in item['functions'])

    functions, rows = [], []
    for symbol, va, end, upper, switch_count, callbacks, errors in FUNCTIONS:
        at = named(symbol)
        limit = code_map[at]['upper_bound']
        code, graph, instructions, _ = bounded(compiled, at, limit)
        original, native_graph, native_instructions, _ = bounded(native, va, upper)
        require(len(code) == len(original) == end - va and graph == native_graph
                and graph['tables'][0]['count'] == switch_count, f'Different complete switch CFG for {symbol}')
        require(not any(va < right and left < end for left, right in other), f'Occupied interval for {symbol}')
        owner = src.source_owner(source, lines, symbol.casefold(), at, len(code))
        require(owner['declaration'].startswith('function TRegExpr.'), 'Different typed matcher ABI')
        dynamic = callback_frame(native_instructions, callbacks, errors)
        require(dynamic == callback_frame(instructions, callbacks, errors), 'Different indirect call sites')
        link = prove(code, at, compiled, original, va, native, bindings)
        require(replay(code, at, compiled, va, link) == original, 'Fixed-slot replay differs')
        own = owners[str(va)]['chunks']
        table = graph['tables'][0]
        data_lo, data_hi = va + table['byte_map_offset'], va + table['offset'] + table['count'] * 4
        require([(c['start'], c['end']) for c in own] == [(va, data_lo), (data_hi, end)]
                and not any(va < chunk['end'] and chunk['start'] < end
                            for key, row in owners.items() if int(key) != va for chunk in row['chunks']),
                'Unproved switch gap or cross-owner overlap')
        indexed = sum(chunk['end'] - chunk['start'] for chunk in own)
        functions.append(dict(va=va, size=len(code), unit='RegExpr', name=symbol.split('.', 1)[1], map_symbol=symbol,
                              file_offset=native.get_offset_from_rva(va - manifest['image_base']),
                              indexed_bytes=indexed, baseline_sha256=link['native_sha256'],
                              instructions=len(instructions), link_proof=link))
        rows.append(dict(va=va, size=len(code), symbol=symbol, compiled_va=at, code=code.hex(), native=original.hex(),
                         compiled_sha256=link['compiled_sha256'], native_sha256=link['native_sha256'],
                         graph=graph, native_graph=native_graph, native_chunks=own, patches=link['patches'],
                         indexed_bytes=indexed, outside_index_bytes=len(code) - indexed, status='full_pascal_exact',
                         ownership=dict(native_upper=upper, map_upper=limit, switch_extent=[data_lo, data_hi]),
                         dynamic_calls=dynamic, source=dict(owner, path=common.SOURCE)))
    matched = [patch['offset'] for patch in rows[1]['patches'] if patch['relative'] and
               patch['native_target'] == FUNCTIONS[0][1]]
    require(len(matched) == 2, 'MatchPrim no longer owns two direct regrepeat calls')
    abi['regrepeat_call_offsets'] = matched
    layer.update(claim='Exact typed RegExpr bit-test matcher with relocation-complete Delphi tables.', functions=functions)
    report = dict(module=MODULE, functions=rows, accepted_count=len(rows), abi=abi, named_bindings=labels,
                  full_native_bytes=sum(row['size'] for row in rows), indexed_bytes=sum(row['indexed_bytes'] for row in rows),
                  outside_index_bytes=sum(row['outside_index_bytes'] for row in rows),
                  pins=dict(binary_sha256=baseline, index_sha256=sha(common.INDEX.read_bytes())),
                  sources={row['path']: row['sha256'] for row in layer['sources']},
                  source_edit_tested=False, runtime_tested=False)
    inputs = (Path(__file__), HERE / 'cases.json', SEED, CONSTRUCTOR, TARGETS, CATALOG, common.REPORT,
              common.METADATA, common.COMPILER, common.MAP_LINES, common.SOURCE_OWNER, common.VMT_READER,
              *(C3 / name for name in ('address_link.py', 'graph_link.py', 'd7_switch_link.py', 'd7_switch_install.py',
                                       'd7_regexpr_switch.py', 'd7_regexpr_switch_install.py')),
              *(REC / row['path'] for row in layer['sources']))
    return layer, report, {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in inputs}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    ensure(REC)
    project_path = REC / 'project.json'
    manifest = read(project_path)
    matches = [layer for layer in manifest['pascal_layers'] if layer.get('module') == MODULE]
    with tempfile.TemporaryDirectory(prefix='regex-switch-', dir=ROOT / '.local') as scratch:
        layer, report, pins = measure(manifest, Path(scratch))
    proof, inputs = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        require(not matches and not proof.exists() and not inputs.exists(), 'Batch already installed')
        manifest['pascal_layers'].append(layer)
        project_path.write_bytes(encode(manifest))
        proof.write_bytes(encode(report))
        inputs.write_bytes(encode(pins))
    else:
        require(matches == [layer], 'Installed matcher layer differs')
        require(read(proof) == report, 'Frozen matcher proof differs')
        require(read(inputs) == pins, 'Frozen matcher inputs differ')
    print(f'Exact RegExpr switch replay: {report["accepted_count"]} bodies, {report["full_native_bytes"]} bytes')


if __name__ == '__main__':
    main()
