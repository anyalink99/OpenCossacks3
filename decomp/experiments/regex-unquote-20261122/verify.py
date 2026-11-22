"""Recompile and replay the nested RegExpr escape decoder and its switch data."""
import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import sys
import tempfile


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
REC = ROOT / 'decomp/recovered'
C3 = ROOT / 'decomp/toolchain/c3'
REF = ROOT / 'decomp/reference'
sys.path[:0] = [str(ROOT / 'tools'), str(C3)]

from address_link import image_bytes, load_pe, relocation_types, sha
from d7_switch_link import bounded, prove, replay
from graph_link import code_symbols
from library_batch import map_entries
from project_manifest import encode, ensure


MODULE = HERE.name
SYMBOL = 'RegExpr.UnQuoteChar'
VA, END, UPPER = 0x4ACF98, 0x4AD0E5, 0x4AD0E8
HEX_DIG = 0x4ACC08
ERROR = 0x4AEF44
INDEX = REF / 'native_ranges.json'
METADATA = REF / 'delphi_metadata.json'
REPORT = EXP / 'regex-62/proof.json'
SOURCE = 'pascal-regex/RegExpr.pas'
COMPILER = EXP / 'save-replay-38/carrier_compile.py'
MAP_LINES = EXP / 'glscene-scene-batch-20261025/build.py'
SOURCE_OWNER = EXP / 'rtl-probe123-batch-20261120/verify.py'
VMT_READER = EXP / 'save-replay-18/metadata_contract.py'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read(path):
    return json.loads(path.read_bytes())


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


def compile_layer(manifest, stage):
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == 'regex-62']
    layer = {key: value for key, value in seed.items() if key not in ('functions', 'claim', 'skipped')}
    layer['module'] = MODULE
    for item in layer['sources']:
        path = item['path']
        require(sha((REC / path).read_bytes()) == item['sha256'], f'Changed seed source {path}')
        target = stage / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(REC / path, target)
    settings = dict(layer)
    for key in ('compiler', 'library_directory'):
        settings[key] = str(REC / settings[key])
    for key in ('libraries', 'compiler_support'):
        settings[key] = [dict(item, path=str(REC / item['path'])) for item in settings.get(key, ())]
    pe = load('_regex_unquote_compiler', COMPILER).compile_pascal(stage, settings)
    detail = (stage / 'pascal-regex/build/RegexProbe.map').read_text()
    return layer, pe, detail


def admitted(report, ledger, image, va, symbol):
    old, = [item for item in report['functions'] if item['va'] == va]
    entry, = [item for item in ledger['functions'] if item['va'] == va]
    raw = image_bytes(image, va, old['size'])
    require(old['symbol'] == symbol and old['status'] == 'full_pascal_exact'
            and sha(raw) == old['native_sha256']
            and entry['ranges'] == [[va, va + len(raw)]]
            and REPORT.relative_to(ROOT).as_posix() in entry['proof_sources'],
            f'Changed admitted {symbol} binding')
    return old


def vmt_slot(image, vmt, target):
    require(relocation_types(image).get(vmt) == 3
            and int.from_bytes(image_bytes(image, vmt, 4), 'little') == target,
            'TRegExpr.Error slot does not name the expected entry')
    return dict(vmt=vmt, slot=0, target=target)


def measure(manifest, stage):
    native = load_pe((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    baseline = sha(native.__data__)
    require(baseline == manifest['original_sha256'], 'Different pinned baseline')
    require(read(HERE / 'cases.json')['targets'] == [{'va': VA, 'ranges': [[VA, END]]}],
            'Wrong guarded range')
    layer, compiled, detail = compile_layer(manifest, stage)
    entries = map_entries(detail, compiled)

    def named(symbol):
        result, = {row['address'] for row in entries if row['symbol'].casefold() == symbol.casefold()}
        return result

    at = named(SYMBOL)
    code_map = code_symbols(detail, compiled, 'RegExpr', allow_methods=True)
    limit = code_map[at]['upper_bound']
    code, graph, instructions, _ = bounded(compiled, at, limit)
    original, native_graph, _, _ = bounded(native, VA, UPPER)
    require(len(code) == len(original) == END - VA and graph == native_graph
            and len(graph['tables']) == 1 and graph['tables'][0]['count'] == 8,
            'Different complete Delphi switch CFG')

    src = load('_regex_unquote_source', SOURCE_OWNER)
    line_map = load('_regex_unquote_lines', MAP_LINES).line_table(detail, compiled, 'RegExpr')
    owner = src.source_owner(src.source_index(stage / SOURCE), line_map, SYMBOL.casefold(), at, len(code))
    require(owner['declaration'] == 'function UnQuoteChar (var APtr : PRegExprChar) : REChar;'
            and owner['parent'].startswith('function TRegExpr.ParseAtom'), 'Different lexical Pascal ABI')
    ledger = read(ROOT / 'recovery/accepted.json')
    prior = read(REPORT)
    parent = admitted(prior, ledger, native, UPPER, 'RegExpr.TRegExpr.ParseAtom')
    hex_dig = admitted(prior, ledger, native, HEX_DIG, 'RegExpr.HexDig')
    hex_at = named(hex_dig['symbol'])
    require(sha(image_bytes(compiled, hex_at, hex_dig['size'])) == hex_dig['compiled_sha256'],
            'Fresh HexDig differs from the admitted lexical-call ABI')
    caller = named(parent['symbol'])
    require(sha(image_bytes(compiled, caller, parent['size'])) == parent['compiled_sha256'],
            'Fresh ParseAtom differs from the admitted parent ABI')
    calls = [item for item in parent['patches'] if item['relative'] and item['native_target'] == VA]
    require(len(calls) == 3 and all(item['compiled_target'] == at for item in calls),
            'Expected three independently admitted ParseAtom calls')
    metadata = read(METADATA)
    klass, = [item for item in metadata['classes'] if item['name'] == 'TRegExpr']
    require(metadata['input_sha256'] == baseline and klass['size'] == 336, 'Different native class identity')
    vmt, = load('_regex_unquote_vmt', VMT_READER).vmts(compiled, 'TRegExpr')
    abi = dict(native_error=vmt_slot(native, klass['vmt'], ERROR),
               compiled_error=vmt_slot(compiled, vmt, named('RegExpr.TRegExpr.Error')),
               lexical_parent_call_offsets=[item['offset'] for item in calls],
               admitted_hex_dig_sha256=hex_dig['native_sha256'])
    link = prove(code, at, compiled, original, VA, native, {hex_at: HEX_DIG})
    require(replay(code, at, compiled, VA, link) == original, 'Fixed placement replay differs')

    owners = read(INDEX)['ranges']
    chunks = owners[str(VA)]['chunks']
    table = graph['tables'][0]
    table_start = VA + table['byte_map_offset']
    table_end = VA + table['offset'] + table['count'] * 4
    require([(item['start'], item['end']) for item in chunks] == [(VA, table_start), (table_end, END)]
            and not any(VA < item['end'] and item['start'] < END
                        for key, row in owners.items() if int(key) != VA for item in row['chunks']),
            'Compiler table does not own the complete index gap')
    report_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    require(not any(VA < right and left < END for row in ledger['functions']
                    if report_path not in row['proof_sources'] for left, right in row['ranges']),
            'Overlap with the accepted ledger')
    require(not any(VA < item['va'] + item['size'] and item['va'] < END
                    for extent in [manifest['pascal'], *manifest['pascal_layers']]
                    if extent.get('module') != MODULE for item in extent['functions']),
            'Overlap with an installed layer')
    indexed = sum(item['end'] - item['start'] for item in chunks)
    layer['claim'] = 'Exact nested Pascal escape decoder, including its owned Delphi switch table.'
    layer['functions'] = [dict(va=VA, size=len(code), unit='RegExpr', name='UnQuoteChar', map_symbol=SYMBOL,
                               file_offset=native.get_offset_from_rva(VA - manifest['image_base']),
                               indexed_bytes=indexed, baseline_sha256=link['native_sha256'],
                               instructions=len(instructions), link_proof=link)]
    row = dict(va=VA, size=len(code), symbol=SYMBOL, compiled_va=at, code=code.hex(), native=original.hex(),
               compiled_sha256=link['compiled_sha256'], native_sha256=link['native_sha256'],
               graph=graph, native_graph=native_graph, native_chunks=chunks, patches=link['patches'],
               indexed_bytes=indexed, outside_index_bytes=len(code) - indexed, status='full_pascal_exact',
               ownership=dict(map_upper=limit, native_upper=UPPER, switch_extent=[table_start, table_end]),
               source=dict(owner, path=SOURCE))
    report = dict(module=MODULE, functions=[row], accepted_count=1, full_native_bytes=len(code),
                  outside_index_bytes=len(code) - indexed, indexed_bytes=indexed, abi=abi,
                  pins=dict(binary_sha256=baseline, index_sha256=sha(INDEX.read_bytes())),
                  sources={item['path']: item['sha256'] for item in layer['sources']},
                  source_edit_tested=False, runtime_tested=False)
    inputs = (Path(__file__), HERE / 'cases.json', COMPILER, MAP_LINES, SOURCE_OWNER, VMT_READER, METADATA, REPORT,
              C3 / 'address_link.py', C3 / 'graph_link.py', C3 / 'd7_switch_link.py', C3 / 'd7_switch_install.py',
              *(REC / item['path'] for item in layer['sources']))
    return layer, report, {path.relative_to(ROOT).as_posix(): sha(path.read_bytes()) for path in inputs}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    args = parser.parse_args()
    ensure(REC)
    path = REC / 'project.json'
    manifest = read(path)
    matches = [layer for layer in manifest['pascal_layers'] if layer.get('module') == MODULE]
    with tempfile.TemporaryDirectory(prefix='re-quote-', dir=ROOT / '.local') as stage:
        layer, report, pins = measure(manifest, Path(stage))
    proof, inputs = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    if args.install:
        require(not matches and not proof.exists() and not inputs.exists(), 'Batch already installed')
        manifest['pascal_layers'].append(layer)
        path.write_bytes(encode(manifest))
        proof.write_bytes(encode(report))
        inputs.write_bytes(encode(pins))
    else:
        require(matches == [layer] and read(proof) == report and read(inputs) == pins, 'Frozen inputs or proof differ')
    print(f'{SYMBOL}: {report["full_native_bytes"]} exact bytes, 8 switch destinations')


if __name__ == '__main__':
    main()
