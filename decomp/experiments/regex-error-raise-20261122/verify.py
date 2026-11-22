"""Recompile and replay RegExpr's Pascal error reporting and exception cleanup."""
import argparse
import importlib.util
from pathlib import Path
import re
import sys
import tempfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
C3 = ROOT / 'decomp/toolchain/c3'
REC = ROOT / 'decomp/recovered'
REF = ROOT / 'decomp/reference'
MODULE = HERE.name
SOURCE_WITNESS = EXP / 'regex-unquote-20261122/verify.py'
RTL_WITNESS = EXP / 'rtl-core-20261116/proof.json'
RTL_CATALOG = REF / 'library_matches.json'
SYMBOL = 'RegExpr.TRegExpr.Error'
VA, END, UPPER = 0x4AEF44, 0x4AF01B, 0x4AF038
RETURN_ADDRESS = 0x4AEF40
CLASS_CELL = 0x4AAD18
RUNTIME = {'raise': ('System.@RaiseExcept', 0x404D54), 'finally': ('System.@HandleFinally', 0x404D1C),
           'clear_strings': ('System.@LStrArrayClr', 0x405424)}

sys.path[:0] = [str(C3), str(ROOT / 'tools')]
from address_link import image_bytes, load_pe, relocation_types, sha
from d7_regexpr_raise import bounded, prove, replay
from graph_link import bounded_body, code_symbols
from library_batch import map_entries
from project_manifest import encode, ensure


spec = importlib.util.spec_from_file_location('_regex_raise_shared', SOURCE_WITNESS)
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
read, require = common.read, common.require


def normalized_body(raw, fields):
    data = bytearray(raw)
    for offset, width in fields:
        data[offset:offset + width] = bytes(width)
    return bytes(data)


def resolve_int_to_str(compiled, native, names, witness):
    va = 0x40C758
    reference, = [row for row in witness['native_boundaries'] if row.get('native_va') == va
                  and row.get('symbol') == 'SysUtils.IntToStr' and row.get('kind') == 'zero_credit_exact_dependency']
    archived = bytes.fromhex(reference['code'])
    raw_native = image_bytes(native, va, len(archived))
    require(raw_native == bytes.fromhex(reference['native']), 'Different admitted IntToStr native bytes')
    fields = [(row['offset'], row['width']) for row in reference['patches']]
    reference_body = normalized_body(archived, fields)
    matches = [at for at in names['sysutils.inttostr']
               if normalized_body(image_bytes(compiled, at, len(archived)), fields) == reference_body]
    target, = matches
    fresh, shape = bounded_body(compiled, target, target + len(archived), 'recovery')
    require(len(fresh) == len(archived) and [(row.offset, row.width) for row in shape] == fields,
            'Wrong managed-string IntToStr overload in the current carrier')
    return dict(symbol='SysUtils.IntToStr(Integer)', compiled_va=target, native_va=va, source_credit=0)


def word(image, va):
    return int.from_bytes(image_bytes(image, va, 4), 'little')


def vmt_peer(image, address, name, size, slots=()):
    name_addr = word(image, address - 44)
    content = name.encode('ascii')
    require(word(image, address - 76) == address and word(image, address - 40) == size
            and image_bytes(image, name_addr, len(content) + 1) == bytes([len(content)]) + content,
            'Wrong Delphi class ABI')
    relocs = relocation_types(image)
    require(all(relocs.get(address + slot * 4) == 3 and word(image, address + slot * 4) == target
                for slot, target in enumerate(slots)), 'Different Delphi method slot')
    return dict(vmt=address, class_name=name, instance_size=size, slots=list(slots))


def pascal_part(detail, compiled, stage, address, instruction_extent, return_at):
    checker = common.load('_regex_error_pascal_owner', common.SOURCE_OWNER)
    source, declarations = checker.source_index(stage / common.SOURCE)
    error, = declarations['tregexpr.error']
    returning, = declarations['returnaddr']
    pattern = r'(?is)\bfunction\s+ReturnAddr\s*:\s*pointer\s*;\s*asm\s*mov\s+eax,\s*\[ebp\+4\]\s*end\s*;'
    stripped, matches = re.subn(pattern, '', error['body'])
    require(matches == 1 and returning['parent'] == error['declaration'] and return_at + 4 <= address,
            'Inline assembly must stay in the separate lexical ReturnAddr helper')
    lines = common.load('_regex_error_lines', common.MAP_LINES).line_table(detail, compiled, 'RegExpr')
    declarations['tregexpr.error'] = [dict(error, body=stripped)]
    source_owner = checker.source_owner((source, declarations), lines, SYMBOL.casefold(), address, instruction_extent)
    require(source_owner['declaration'] == 'procedure TRegExpr.Error (AErrorID : integer);'
            and all(line >= returning['first_line'] for line in source_owner['map_lines']),
            'Wrong owned Delphi Error declaration')
    return source_owner


def measure(manifest, stage):
    native = load_pe((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    baseline = sha(native.__data__)
    require(baseline == manifest['original_sha256'], 'Different pinned baseline')
    require(read(HERE / 'cases.json')['targets'] == [dict(va=VA, ranges=[[VA, END]])], 'Different guarded range')
    layer, compiled, detail = common.compile_layer(manifest, stage)
    layer['module'] = MODULE
    names = {}
    for row in map_entries(detail, compiled):
        names.setdefault(row['symbol'].casefold(), set()).add(row['address'])

    def named(symbol):
        address, = names[symbol.casefold()]
        return address

    at = named(SYMBOL)
    upper = code_symbols(detail, compiled, 'RegExpr', allow_methods=True)[at]['upper_bound']
    catalog = read(RTL_CATALOG)
    require(catalog['input_sha256'] == baseline, 'Wrong RTL catalog image')
    fixed = {symbol: address for symbol, address in RUNTIME.values()} | {'System.@LStrCatN': 0x405780}
    for symbol, address in fixed.items():
        require({int(row['address'], 16) for row in catalog['identities'] + catalog['matches']
                 if row['symbol'].casefold() == symbol.casefold()} == {address}, f'Different {symbol} identity')
    compiled_runtime = {role: named(symbol) for role, (symbol, _) in RUNTIME.items()}
    native_runtime = {role: address for role, (_, address) in RUNTIME.items()}
    code, graph, instructions, fields = bounded(compiled, at, upper, compiled_runtime)
    raw, native_graph, _, native_fields = bounded(native, VA, UPPER, native_runtime)
    require(len(code) == len(raw) == END - VA and graph == native_graph, 'Different exact raise/finally graph')

    return_at = named('RegExpr.ReturnAddr')
    end_helper = bytes.fromhex('8b4504c3')
    require(image_bytes(native, RETURN_ADDRESS, 4) == image_bytes(compiled, return_at, 4) == end_helper,
            'Different no-credit lexical ReturnAddr ABI')
    owner = pascal_part(detail, compiled, stage, at, len(code), return_at)
    ledger = read(ROOT / 'recovery/accepted.json')
    position = common.admitted(read(common.REPORT), ledger, native, 0x4ADB60, 'RegExpr.TRegExpr.GetCompilerErrorPos')
    error_pos = named(position['symbol'])
    require(sha(image_bytes(compiled, error_pos, position['size'])) == position['compiled_sha256'],
            'Fresh compiler-error position getter differs')
    rtl_witness = read(RTL_WITNESS)
    require(rtl_witness['pins']['binary_sha256'] == baseline, 'Different retained RTL witness')
    int_to_str = resolve_int_to_str(compiled, native, names, rtl_witness)
    ctor, = [row for row in rtl_witness['native_boundaries'] if row.get('symbol') == 'sysutils.exception.create'
             and row.get('native_va') == 0x410DD4 and row['kind'] == 'independent_IDR_named_ABI']
    pairs = {named(symbol): address for symbol, address in fixed.items()}
    pairs.update({return_at: RETURN_ADDRESS, error_pos: position['va'], int_to_str['compiled_va']: int_to_str['native_va'],
                  named('SysUtils.Exception.Create'): ctor['native_va']})

    metadata = read(common.METADATA)
    require(metadata['input_sha256'] == baseline, 'Wrong Delphi metadata snapshot')
    native_classes = {row['name']: row['vmt'] for row in metadata['classes'] if row['name'] in {'TRegExpr', 'ERegExpr'}}
    parser = common.load('_regex_raise_vmt', common.VMT_READER)
    expr, = parser.vmts(compiled, 'TRegExpr')
    error, = parser.vmts(compiled, 'ERegExpr')
    cls_at, = {left.target for left, right in zip(fields, native_fields) if right.target == CLASS_CELL}
    require(all(relocation_types(image).get(cell) == 3 and word(image, cell) == target
                for image, cell, target in ((compiled, cls_at, error), (native, CLASS_CELL, native_classes['ERegExpr']))),
            'Different relocated exception class reference')
    pairs[cls_at] = CLASS_CELL
    abi = dict(native_expr=vmt_peer(native, native_classes['TRegExpr'], 'TRegExpr', 336, (VA, 0x4AAD88)),
               compiled_expr=vmt_peer(compiled, expr, 'TRegExpr', 336, (at, named('RegExpr.TRegExpr.ErrorMsg'))),
               native_error=vmt_peer(native, native_classes['ERegExpr'], 'ERegExpr', 20),
               compiled_error=vmt_peer(compiled, error, 'ERegExpr', 20), int_to_str=int_to_str,
               lexical_return_addr=dict(native_va=RETURN_ADDRESS, compiled_va=return_at, size=4, source_credit=0))
    link = prove(code, at, compiled, raw, VA, native, pairs,
                 compiled_runtimes=compiled_runtime, native_runtimes=native_runtime)
    require(replay(code, at, compiled, VA, link) == raw, 'Different exact Pascal Error replay')
    owners = read(common.INDEX)['ranges']
    chunks = owners[str(VA)]['chunks']
    require([(row['start'], row['end']) for row in chunks] == [(VA, VA + 174)]
            and not any(VA < row['end'] and row['start'] < END for key, data in owners.items()
                        if int(key) != VA for row in data['chunks']), 'Wrong native Error interval ownership')
    receipt_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    other = [span for row in ledger['functions'] if receipt_path not in row['proof_sources'] for span in row['ranges']]
    other.extend((row['va'], row['va'] + row['size']) for item in [manifest['pascal'], *manifest['pascal_layers']]
                 if item.get('module') != MODULE for row in item['functions'])
    require(not any(VA < high and low < END for low, high in other), 'Occupied Error interval')
    indexed = sum(row['end'] - row['start'] for row in chunks)
    layer.update(claim='Exact Pascal RegExpr Error with registered finally and nonreturning Delphi raise.', functions=[dict(
        va=VA, size=len(code), unit='RegExpr', name='TRegExpr.Error', map_symbol=SYMBOL,
        file_offset=native.get_offset_from_rva(VA - manifest['image_base']), indexed_bytes=indexed,
        baseline_sha256=link['native_sha256'], instructions=len(instructions), link_proof=link)])
    row = dict(va=VA, size=len(code), symbol=SYMBOL, compiled_va=at, code=code.hex(), native=raw.hex(),
               compiled_sha256=link['compiled_sha256'], native_sha256=link['native_sha256'], graph=graph,
               native_graph=native_graph, patches=link['patches'], native_chunks=chunks, indexed_bytes=indexed,
               outside_index_bytes=len(code)-indexed, status='full_pascal_exact', source=dict(owner, path=common.SOURCE),
               ownership=dict(map_upper=upper, native_upper=UPPER))
    report = dict(module=MODULE, functions=[row], accepted_count=1, full_native_bytes=len(code), indexed_bytes=indexed,
                  outside_index_bytes=len(code)-indexed, abi=abi, source_edit_tested=False, runtime_tested=False,
                  pins=dict(binary_sha256=baseline, index_sha256=sha(common.INDEX.read_bytes())),
                  sources={item['path']: item['sha256'] for item in layer['sources']})
    paths = (Path(__file__), HERE / 'cases.json', SOURCE_WITNESS, RTL_CATALOG, RTL_WITNESS, common.REPORT,
             common.COMPILER, common.METADATA, common.VMT_READER, common.MAP_LINES, common.SOURCE_OWNER,
             *(C3 / name for name in ('address_link.py', 'graph_link.py', 'd7_switch_link.py', 'd7_switch_install.py',
                                      'd7_except_link_v4.py', 'd7_except_emitted_tails.py', 'd7_regexpr_switch.py',
                                      'd7_regexpr_raise.py', 'd7_regexpr_raise_install.py')),
             *(REC / item['path'] for item in layer['sources']))
    return layer, report, {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in paths}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    ensure(REC)
    project = REC / 'project.json'
    manifest = read(project)
    installed = [item for item in manifest['pascal_layers'] if item.get('module') == MODULE]
    with tempfile.TemporaryDirectory(prefix='regexpr-raise-', dir=ROOT / '.local') as stage:
        layer, report, pins = measure(manifest, Path(stage))
    proof, inputs = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        require(not installed and not proof.exists() and not inputs.exists(), 'Batch already installed')
        manifest['pascal_layers'].append(layer)
        project.write_bytes(encode(manifest))
        proof.write_bytes(encode(report))
        inputs.write_bytes(encode(pins))
    else:
        require(installed == [layer], 'Installed Error profile differs')
        require(read(proof) == report, 'Frozen Error proof differs')
        require(read(inputs) == pins, 'Frozen Error proof inputs differ')
    print(f'Exact RegExpr Error replay: {report["full_native_bytes"]} bytes')


if __name__ == '__main__':
    main()
