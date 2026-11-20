"""Verify the complete stock Delphi 7 TypInfo.GetEnumValue body."""
import argparse
from copy import deepcopy
import importlib.util
import tempfile
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = ROOT / 'decomp/experiments'
CLASSES = EXP / 'classes-string-list-and-filer-20261120'
WITNESS = EXP / 'classes-window-instance-lifetime-20261120'
SYMBOL = 'TypInfo.GetEnumValue'
VA, SIZE = 0x420E8C, 98
REPORT = HERE / 'proof.json'
INPUTS = HERE / 'inputs-sha256.json'


def load(path, name):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify(home, install):
    carrier = load(CLASSES / 'verify.py', '_enum_stock_carrier')
    binder = load(WITNESS / 'window_instance_owners.py', '_enum_data_bindings')
    v, read, require = carrier.v, carrier.read, carrier.require
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = carrier.layer_seed(manifest)
    compiled, text = carrier.carrier(home, seed, fresh=not install)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = carrier.symbols(entries)
    for path in carrier.IDR:
        for name, address in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            idr[name.casefold()].add(int(address, 16))
    key = SYMBOL.casefold()
    ca, = mapped[1, key]
    require(idr[key] == {VA}, 'GetEnumValue has a different native owner')
    pairs = {}
    evidence = {}
    for name in ('SysUtils.StrToInt', 'SysUtils.SameText', 'TypInfo.GetTypeData', 'TypInfo.GetEnumNameValue'):
        left, = mapped[1, name.casefold()]
        right, = idr[name.casefold()]
        require(pairs.setdefault(left, right) == right, 'Conflicting named call')
        evidence[left] = dict(compiled=left, native=right, symbol=name, basis='Unique Delphi MAP and native IDR')

    witness_path = (WITNESS / 'proof.json').relative_to(ROOT).as_posix()
    witness, = (row for row in read(ROOT / witness_path)['functions'] if row['symbol'] == 'TypInfo.GetEnumName')
    wca, wva, size = (witness[key] for key in ('compiled_va', 'va', 'size'))
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    owner, = (row for row in ledger if row['va'] == wva and witness_path in row['proof_sources'])
    require(owner['ranges'] == [[wva, wva + size]] and mapped[1, 'typinfo.getenumname'] == {wca},
            'GetEnumName witness owner changed')
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    installed, = (row for layer in layers for row in layer['functions'] if row['va'] == wva)
    left, right = (v.image_bytes(pe, at, size) for pe, at in ((compiled, wca), (native, wva)))
    link = v.proof(witness)
    require(link == installed['link_proof'] and v.sha(left) == witness['compiled_sha256']
            and v.sha(right) == witness['native_sha256'] == installed['baseline_sha256']
            and v.replay_link(left, wca, compiled, wva, link) == right, 'GetEnumName witness did not replay')
    table, native_table, basis = next((a, b, why) for a, b, why in binder.enum_bindings(compiled, native, mapped, idr)
                                     if mapped[2, 'typinfo.booleanidents'] == {a})
    require(any(p['kind'] == 'image_memory' and p['compiled_target'] == table and p['native_target'] == native_table
                for p in witness['patches']), 'GetEnumName does not reference BooleanIdents')
    for off in (0, 4):
        require(pairs.setdefault(table + off, native_table + off) == native_table + off, 'Conflicting Boolean slot')
        evidence[table + off] = dict(basis, compiled=table + off, native=native_table + off, offset=off,
                                      symbol='TypInfo.BooleanIdents', witness=witness_path)

    source_path = 'pascal-fast-rtl-123/TypInfo.pas'
    source = carrier.source_check.source_owner((home / source_path).parent, SYMBOL, text, compiled, ca, SIZE)
    require(source['declaration'] == 'function GetEnumValue(TypeInfo: PTypeInfo; const Name: string): Integer;',
            'Wrong GetEnumValue declaration')
    target = dict(symbol=SYMBOL, va=VA, size=SIZE, native_chunks=[dict(start=VA, end=VA + SIZE)], native_bound=VA + SIZE)
    proof = carrier.reg.prove_owner(target, compiled, native, ca,
                                    v.code_symbols(text, compiled, 'TypInfo', allow_methods=True), mapped, index, pairs)
    proof['source'] = dict(source, path=source_path)
    module = HERE.name
    report_name = REPORT.relative_to(ROOT).as_posix()
    for layer in layers:
        if layer.get('module') != module:
            require(not any(row['va'] < VA + SIZE and VA < row['va'] + row['size'] for row in layer['functions']),
                    'Existing Pascal or DCU layer overlaps GetEnumValue')
    for row in ledger:
        if any(lo < VA + SIZE and VA < hi for lo, hi in row['ranges']):
            require(row['va'] == VA and row['ranges'] == [[VA, VA + SIZE]] and report_name in row['proof_sources'],
                    'Existing ledger interval overlaps GetEnumValue')

    layer = deepcopy(seed)
    layer.update(module=module, claim='Stock Delphi RTTI enumeration name to value conversion.', functions=[dict(
        unit='TypInfo', name=proof['name'], map_symbol=SYMBOL, va=VA, size=SIZE, indexed_bytes=SIZE,
        file_offset=native.get_offset_from_rva(VA - manifest['image_base']), instructions=len(proof['instruction_sizes']),
        baseline_sha256=proof['native_sha256'], link_proof=v.proof(proof))])
    report = dict(module=module, functions=[proof], bindings=evidence, accepted_count=1,
                  sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={k: value for k, value in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=SIZE, indexed_bytes=SIZE, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    paths = [HERE / 'verify.py', CLASSES / 'inputs-sha256.json', WITNESS / 'inputs-sha256.json',
             WITNESS / 'window_instance_owners.py', ROOT / witness_path]
    hashes = {'decomp/' + name: digest for name, digest in carrier.inventory().items()}
    hashes.update({p.relative_to(ROOT).as_posix(): carrier.digest(p) for p in paths})
    existing = [layer for layer in layers if layer.get('module') == module]
    if install:
        require(not existing and not REPORT.exists() and not INPUTS.exists(), 'GetEnumValue already installed')
        manifest['pascal_layers'].append(layer)
        (ROOT / 'decomp/recovered/project.json').write_bytes(v.ENC(manifest))
        REPORT.write_bytes(v.ENC(report))
        INPUTS.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and REPORT.read_bytes() == v.ENC(report), 'Fresh GetEnumValue proof differs')
        require(read(INPUTS) == hashes, 'GetEnumValue proof inputs differ')
    print('TypInfo.GetEnumValue: 1 body / 98 bytes verified')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--install', type=Path, help='Authenticated DLL/MAP probe directory')
    mode.add_argument('--work', type=Path, help='Fresh output directory to retain DLL/MAP')
    args = parser.parse_args()
    if args.install or args.work:
        verify((args.install or args.work).resolve(), args.install is not None)
    else:
        with tempfile.TemporaryDirectory(prefix='d7en-') as stage:
            verify(Path(stage) / 'p', False)


if __name__ == '__main__':
    main()
