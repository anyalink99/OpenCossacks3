"""Compile and replay the pre-0.948 RegExpr first-character-set initializer."""
import argparse
import importlib.util
from pathlib import Path
import shutil
import sys
import tempfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
REC = ROOT / 'decomp/recovered'
C3 = ROOT / 'decomp/toolchain/c3'
MODULE = HERE.name
SOURCE = 'pascal-regex-first-set'
SYMBOL = 'RegExpr.TRegExpr.FillFirstCharSet'
VA, END, UPPER = 0x4AE838, 0x4AEB58, 0x4AEBB8
PREVIOUS = EXP / 'regex-unquote-20261122/verify.py'
MATCHER = EXP / 'regex-bitset-switch-20261122/proof.json'
RTL = EXP / 'rtl-core-20261116/proof.json'
TARGETS = EXP / 'regex-62/targets.json'
SET_UNION = 0x403F7C
SET_BYTES = 32
CONSTANTS = (0x4AEB58, 0x4AEB78, 0x4AEB98)

sys.path[:0] = [str(C3), str(ROOT / 'tools')]
from address_link import image_bytes, load_pe, sha
from d7_regexpr_first_set import bounded, prove, replay
from graph_link import code_symbols
from library_batch import map_entries
from project_manifest import encode, ensure


spec = importlib.util.spec_from_file_location('_regexpr_first_set_shared', PREVIOUS)
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
read, require = common.read, common.require


def compile_layer(manifest, stage):
    seed, = [item for item in manifest['pascal_layers'] if item.get('module') == 'regex-62']
    layer = {key: value for key, value in seed.items() if key not in ('functions', 'claim', 'skipped')}
    layer.update(module=MODULE, source_directory=SOURCE, sources=[])
    for filename in ('RegExpr.pas', 'RegexProbe.dpr'):
        relative = f'{SOURCE}/{filename}'
        path = stage / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(REC / relative, path)
        layer['sources'].append(dict(path=relative, sha256=sha(path.read_bytes())))
    settings = dict(layer)
    for key in ('compiler', 'library_directory'):
        settings[key] = str(REC / settings[key])
    for key in ('libraries', 'compiler_support'):
        settings[key] = [dict(row, path=str(REC / row['path'])) for row in settings.get(key, ())]
    pe = common.load('_first_set_compiler', common.COMPILER).compile_pascal(stage, settings)
    return layer, pe, (stage / SOURCE / 'build/RegexProbe.map').read_text()


def readonly(image, address):
    base = image.OPTIONAL_HEADER.ImageBase
    section = image.get_section_by_rva(address - base)
    require(section is not None and section.Characteristics & 0x40000000 and not section.Characteristics & 0x80000000
            and section is image.get_section_by_rva(address + SET_BYTES - 1 - base), 'Set literal is not read-only')
    return image_bytes(image, address, SET_BYTES)


def set_bindings(compiled, native, fields, native_fields):
    pairs = {right.target: left.target for left, right in zip(fields, native_fields)
             if right.target in CONSTANTS and left.kind == right.kind == 'image_immediate'}
    require(set(pairs) == set(CONSTANTS) and len(set(pairs.values())) == len(pairs), 'Wrong compiler set objects')
    report = {}
    for native_va, fresh_va in pairs.items():
        lhs = readonly(compiled, fresh_va)
        require(lhs == readonly(native, native_va), 'Different typed compiler set literal')
        report[fresh_va] = dict(va=fresh_va, size=SET_BYTES, sha256=sha(lhs), native_va=native_va)
    return report


def measure(manifest, stage):
    native = load_pe((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    image = sha(native.__data__)
    require(image == manifest['original_sha256'], 'Different pinned baseline')
    require(read(HERE / 'cases.json')['targets'] == [dict(va=VA, ranges=[[VA, END]])], 'Different guarded range')
    layer, compiled, detail = compile_layer(manifest, stage)
    entries = map_entries(detail, compiled)

    def named(symbol):
        begin, = {row['address'] for row in entries if row['symbol'].casefold() == symbol.casefold()}
        return begin

    at = named(SYMBOL)
    limit = code_symbols(detail, compiled, 'RegExpr', allow_methods=True)[at]['upper_bound']
    code, graph, instructions, fields = bounded(compiled, at, limit)
    raw, native_graph, _, native_fields = bounded(native, VA, UPPER)
    require(len(code) == len(raw) == END - VA and graph == native_graph
            and graph['tables'][0]['count'] == 24, 'Different complete first-set switch CFG')
    declaration = common.load('_first_set_source', common.SOURCE_OWNER)
    owner = declaration.source_owner(
        declaration.source_index(stage / SOURCE / 'RegExpr.pas'),
        common.load('_first_set_lines', common.MAP_LINES).line_table(detail, compiled, 'RegExpr'),
        SYMBOL.casefold(), at, len(code))
    require(owner['declaration'] == 'procedure TRegExpr.FillFirstCharSet (prog : PRegExprChar);',
            'Different typed set-builder signature')
    ledger = read(ROOT / 'recovery/accepted.json')
    prior = read(common.REPORT)
    parent = common.admitted(prior, ledger, native, 0x4ABFE8, 'RegExpr.TRegExpr.CompileRegExpr')
    references = [patch['offset'] for patch in parent['patches'] if patch['relative'] and patch['native_target'] == VA]
    require(references == [383] and read(TARGETS)[SYMBOL] == VA, 'Different native compiler call ownership')
    regnext = common.admitted(prior, ledger, native, 0x4ADE68, 'RegExpr.TRegExpr.regnext')
    next_at = named(regnext['symbol'])
    require(sha(image_bytes(compiled, next_at, regnext['size'])) == regnext['compiled_sha256'],
            'Fresh regnext differs from the admitted method body')
    rtl = read(RTL)
    union, = [row for row in rtl['native_boundaries'] if row.get('symbol') == 'system.@setunion']
    require(rtl['pins']['binary_sha256'] == image and union['native_va'] == SET_UNION
            and union['kind'] == 'independent_IDR_named_ABI', 'Different Delphi SetUnion identity')
    set_union_at = named('System.@SetUnion')
    constants = set_bindings(compiled, native, fields, native_fields)
    bindings = {compiled_va: row['native_va'] for compiled_va, row in constants.items()}
    bindings.update({next_at: regnext['va'], set_union_at: SET_UNION})
    link = prove(code, at, compiled, raw, VA, native, bindings)
    for patch in link['patches']:
        literal = constants.get(patch['compiled_target'])
        if literal is not None:
            patch['dependency'] = {key: literal[key] for key in ('va', 'size', 'sha256')}
    require(replay(code, at, compiled, VA, link) == raw, 'Different exact fixed-slot bytes')

    metadata = read(common.METADATA)
    klass, = [row for row in metadata['classes'] if row['name'] == 'TRegExpr']
    require(metadata['input_sha256'] == image and klass['size'] == 336, 'Different RegExpr instance ABI')
    vmt, = common.load('_first_set_vmt', common.VMT_READER).vmts(compiled, 'TRegExpr')
    prior_abi = read(MATCHER)['abi']
    abi = dict(native_error=common.vmt_slot(native, klass['vmt'], common.ERROR),
               compiled_error=common.vmt_slot(compiled, vmt, named('RegExpr.TRegExpr.Error')),
               invert_case_offset=0x120, constructor_callback_assignment=prior_abi['native_callback_assignment'],
               first_set_offset=0xB4, first_set_size=SET_BYTES, compiler_call_offset=references[0])
    require(abi['native_error'] == prior_abi['native_error'], 'Different admitted native Error slot')
    owners = read(common.INDEX)['ranges']
    chunks = owners[str(VA)]['chunks']
    table = graph['tables'][0]
    data_extent = [VA + table['byte_map_offset'], VA + table['offset'] + table['count'] * 4]
    require([(row['start'], row['end']) for row in chunks] == [(VA, data_extent[0]), (data_extent[1], END)]
            and not any(VA < item['end'] and item['start'] < END for key, row in owners.items()
                        if int(key) != VA for item in row['chunks']), 'Unproved table interval or native overlap')
    our_report = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    other = [span for row in ledger['functions'] if our_report not in row['proof_sources'] for span in row['ranges']]
    other.extend((f['va'], f['va'] + f['size']) for item in [manifest['pascal'], *manifest['pascal_layers']]
                 if item.get('module') != MODULE for f in item['functions'])
    require(not any(VA < high and low < END for low, high in other), 'Occupied installed ledger interval')
    indexed = sum(row['end'] - row['start'] for row in chunks)
    layer.update(claim='Exact typed Delphi first-character set builder and switch.', functions=[dict(
        va=VA, size=len(code), unit='RegExpr', name='TRegExpr.FillFirstCharSet', map_symbol=SYMBOL,
        file_offset=native.get_offset_from_rva(VA - manifest['image_base']), indexed_bytes=indexed,
        baseline_sha256=link['native_sha256'], instructions=len(instructions), link_proof=link)])
    row = dict(va=VA, size=len(code), symbol=SYMBOL, compiled_va=at, code=code.hex(), native=raw.hex(),
               compiled_sha256=link['compiled_sha256'], native_sha256=link['native_sha256'], graph=graph,
               native_graph=native_graph, patches=link['patches'], native_chunks=chunks, indexed_bytes=indexed,
               outside_index_bytes=len(code) - indexed, status='full_pascal_exact', source=dict(owner, path=f'{SOURCE}/RegExpr.pas'),
               ownership=dict(native_upper=UPPER, map_upper=limit, table=data_extent))
    report = dict(module=MODULE, functions=[row], accepted_count=1, full_native_bytes=len(code), indexed_bytes=indexed,
                  outside_index_bytes=len(code)-indexed, abi=abi, set_literals=list(constants.values()),
                  pins=dict(binary_sha256=image, index_sha256=sha(common.INDEX.read_bytes())),
                  sources={item['path']: item['sha256'] for item in layer['sources']},
                  source_edit_tested=False, runtime_tested=False)
    inputs = (Path(__file__), HERE / 'cases.json', PREVIOUS, MATCHER, RTL, TARGETS, common.REPORT, common.COMPILER,
              common.MAP_LINES, common.SOURCE_OWNER, common.VMT_READER, common.METADATA,
              *(C3 / path for path in ('address_link.py', 'graph_link.py', 'd7_switch_link.py', 'd7_switch_install.py',
                                       'd7_regexpr_switch.py', 'd7_regexpr_first_set.py', 'd7_regexpr_first_set_install.py')),
              *(REC / item['path'] for item in layer['sources']))
    return layer, report, {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in inputs}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    ensure(REC)
    project = REC / 'project.json'
    manifest = read(project)
    installed = [row for row in manifest['pascal_layers'] if row.get('module') == MODULE]
    with tempfile.TemporaryDirectory(prefix='regex-first-set-', dir=ROOT / '.local') as scratch:
        layer, report, pins = measure(manifest, Path(scratch))
    proof, inputs = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        require(not installed and not proof.exists() and not inputs.exists(), 'Batch already installed')
        manifest['pascal_layers'].append(layer)
        project.write_bytes(encode(manifest))
        proof.write_bytes(encode(report))
        inputs.write_bytes(encode(pins))
    else:
        require(installed == [layer], 'Installed first-set layer differs')
        require(read(proof) == report, 'Frozen first-set proof differs')
        require(read(inputs) == pins, 'Frozen first-set inputs differ')
    print(f'Exact RegExpr first-set replay: {report["full_native_bytes"]} bytes and three pinned set literals')


if __name__ == '__main__':
    main()
