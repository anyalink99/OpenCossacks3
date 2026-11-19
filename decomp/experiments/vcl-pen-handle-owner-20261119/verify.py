"""Verify direct-call ownership and complete native VCL body extents."""
import argparse
from collections import defaultdict
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
sys.path.insert(0, str(HERE))
from trial import digest, forms, prepare, read, require, save, strict, symbols, v
from call_bindings import import_thunks, requests
GFX = HERE.parent / 'vcl-graphics-form-owners-20261119/definitions.py'
gfx = v.load('_archived_graphics_owners', GFX)
OWNERSHIP_INPUTS = (GFX, *gfx.OWNERSHIP_INPUTS)
NOTIFICATION_PROOF, notification = gfx.NOTIFICATION_PROOF, gfx.notification
DIRECT_CALL = HERE.parent / 'vcl-direct-call-closure-20261119/direct_call.py'
caller_contract = v.load('_frontier_direct_call', DIRECT_CALL)
EXTENT, DirectCallExtentProof, caller_path = caller_contract.BASE, caller_contract.DirectCallExtentProof, caller_contract.caller_path


IDR = tuple(HERE.parent / relative for relative in (
    'fast-vcl-129/native-identities.map', 'terra-vcl-20261116-c/native-idr-evidence.map',
    'fast-script-98aa/native-idr-evidence.map', 'ui-synedit-20261116c/native-identities.map',
    'ui-unicode-20261116c/native-identities.map', 'fast-rtl-123/native-identities.map',
))
SOURCE_CHECK = HERE.parent / 'network-sockets-20261115/verify.py'
loader = importlib.util.spec_from_file_location('_shared_controls_source', SOURCE_CHECK)
source_check = importlib.util.module_from_spec(loader)
loader.loader.exec_module(source_check)

RETAINED = HERE.parent / 'vcl-retained-window-storage-20261119/retained.py'
retained = v.load('_dock_capture_retained', RETAINED).retained

OUTSIDE_INDEX = HERE.parent / 'vcl-standard-dispatch-off-index-20261119/outside_index.py'
contracts = v.load('_common_control_native_dispatch', OUTSIDE_INDEX)
DMT_PATH, METADATA_PATH = contracts.DMT_PATH, contracts.METADATA_PATH

SUPPORT = {label: HERE.parent / relative for label, relative in {
    'paint': 'vcl-themed-button-paint-20261119/verify.py',
    'dock': 'vcl-docking-capture-messages-20261119/verify.py',
    'palette': 'vcl-resource-palette-controls-20261119/verify.py',
    'scroll': 'vcl-scroll-help-lifecycle-20261119/lifecycles.py',
}.items()}


def supplement(compiled, native, blocks, index, mapped, idr, text):
    proofs = {label: v.load('_extended_dispatch_' + label, path) for label, path in SUPPORT.items()}
    sources = (proofs['paint'].anchored_overloads(compiled, native, mapped),
        proofs['dock'].docking_bindings(compiled, native, blocks, mapped, idr, index),
        proofs['palette'].palette_resources(compiled, native, blocks, mapped),
        proofs['scroll'].flat_scroll_cells(compiled, native, mapped, idr, index),
        proofs['scroll'].help_tester_cell(compiled, native, mapped, idr, text))
    for source in sources:
        yield from source


def layer_seed(manifest):
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == v.MODULE]
    return seed


def recover(home, seed, native, index, fresh, selected=None):
    rows = read(HERE / 'forecast.json')['bodies']
    if selected:
        rows = [row for row in rows if row['symbol'] in selected]
        require(len(rows) == len(selected), 'Unknown proof target')
    _, _, manifest, _ = v.s.base.p.inputs()
    compiled, entries, _, _ = prepare(home, manifest, read(forms.FROZEN)['sources'], fresh)
    map_text = (home / v.UNIT / 'build' / (v.ENTRY + '.map')).read_text()
    mapped, idr = symbols(entries)
    for path in IDR:
        for name, addr in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            idr[name.casefold()].add(int(addr, 16))
    ownership_revisions = gfx.corrected_names(native, idr)
    idr['graphics.tbrush.sethandle'].remove(0x431DF8)
    idr['graphics.tpen.sethandle'] = {0x431DF8}
    units = {row['symbol'].partition('.')[0] for row in rows}
    bounds = {}
    for unit in sorted(units):
        bounds.update(v.code_symbols(map_text, compiled, unit, allow_methods=True))
    consumer_bytes = {}
    for row in rows:
        name, va, size = row['symbol'], row['va'], row['size']
        ca, = mapped[1, name.casefold()]
        consumer_bytes[name] = ca, v.image_bytes(compiled, ca, size), va, v.image_bytes(native, va, size)
    entry_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            entry_names[entry['address']].add(entry['symbol'].casefold())
    thunk_id = import_thunks(compiled), import_thunks(native)
    pairs, binding_evidence, diagnostics = retained(compiled, native, index, entries, map_text, consumer_bytes)
    require(not diagnostics, f"Unverified retained anchor: {diagnostics}")
    for (ca, va), callers in sorted(requests(consumer_bytes, compiled, native).items()):
        names = [name for name in sorted(entry_names[ca]) if mapped[1, name] == {ca} and idr[name] == {va}]
        left, right = (lookup(address) for lookup, address in zip(thunk_id, (ca, va)))
        if names:
            evidence = dict(kind='unique MAP and native IDR', names=names)
        elif left and left == right:
            evidence = dict(kind='identical import thunk', library=left[0].decode('ascii'),
                            entry=left[1].decode('ascii'))
        else:
            continue
        require(pairs.get(ca, va) == va, 'Conflicting direct branch ownership')
        pairs[ca] = va
        binding_evidence.setdefault(ca, dict(evidence, compiled=ca, native=va, callers=sorted(callers)))
    for ca, va, evidence in supplement(compiled, native, consumer_bytes, index, mapped, idr, map_text):
        require(pairs.get(ca, va) == va, 'Conflicting previously proved binding')
        pairs[ca], binding_evidence[ca] = va, evidence
    ca, va, evidence = notification(compiled, native, mapped, idr, map_text, pairs)
    require(pairs.get(ca, va) == va, 'Conflicting FreeNotification call binding')
    pairs[ca], binding_evidence[ca] = va, evidence
    for ca, va, evidence in gfx.additional_bindings(compiled, native, mapped, idr, map_text, pairs):
        require(pairs.get(ca, va) == va, 'Conflicting resource or class address binding')
        pairs[ca], binding_evidence[ca] = va, evidence
    native_proof = DirectCallExtentProof(compiled, native, index, mapped, idr)
    result = dict(functions=[], failures={}, bindings={})
    source_hashes = {entry['path']: entry['sha256'] for entry in seed['sources']}
    for item in rows:
        symbol, va, size = item['symbol'], item['va'], item['size']
        try:
            ca, = mapped[1, symbol.casefold()]
            path = f"{v.UNIT}/{symbol.partition('.')[0]}.pas"
            require(digest(home / path) == source_hashes[path], 'Unpinned carrier implementation')
            source = source_check.source_owner((home / path).parent, symbol, map_text, compiled, ca, size)
            require(source == item['source'], 'MAP points to different Pascal source')
            if item['native_chunks'] == [dict(start=va, end=va + size)]:
                proof = strict(item, (compiled, native), index, bounds, mapped, idr, pairs, [])
                proof['dispatch'] = native_proof.dispatch(item, ca)
            else:
                proof = native_proof.prove(item, bounds, pairs)
            require(proof['native_sha256'] == item['native_sha256'], 'Native forecast changed')
            if va in ownership_revisions:
                proof['label_correction'] = ownership_revisions[va]
            proof['source'] = dict(source, path=path)
            result['functions'].append(proof)
        except (AssertionError, ValueError, KeyError, StopIteration) as error:
            result['failures'][symbol] = str(error) or repr(error)
        print(symbol, result['failures'].get(symbol, 'passed'), flush=True)
    bound_operands = {patch['compiled_target'] for proof in result['functions'] for patch in proof['patches']
                      if patch['evidence'] == 'pinned_symbol_binding'}
    for ca, evidence in binding_evidence.items():
        if ca not in bound_operands:
            continue
        if 'report' in evidence:
            context = {key: value for key, value in evidence.items() if key != 'report'}
            evidence = dict(context, witness_sha256=v.sha(v.ENC(evidence['report'])),
                            compiled=ca, native=pairs[ca], witness_count=len(evidence['report']))
        result['bindings'][ca] = evidence
    return result


def inventory():
    prior = HERE.parent / 'controls-paired-20261119/inputs-sha256.json'
    hashes = read(prior)
    for relative, expected in hashes.items():
        require(digest(v.D / relative) == expected, 'Changed dependency: ' + relative)
    paths = (prior, *IDR, HERE / 'verify.py', HERE / 'forecast.json', RETAINED, SOURCE_CHECK, METADATA_PATH, DMT_PATH, OUTSIDE_INDEX, EXTENT, DIRECT_CALL, NOTIFICATION_PROOF, *OWNERSHIP_INPUTS, *(caller_path(row) for row in read(HERE / 'forecast.json')['bodies']),
             *SUPPORT.values(),
             HERE.parent / 'vcl-theme-detail-conversions-20261118/proof.json',
             HERE.parent / 'vcl-listview-workarea-paint-20261118/proof.json',
             v.D / 'reference/delphi7/Source/Rtl/Win/FlatSB.pas',
             HERE.parent / 'imagelist-construction-20261118/verify.py',
             HERE.parent / 'vcl-dialogs-window-lookup-20261119/verify.py',
             Path(sys.modules[requests.__module__].__file__))
    for path in paths:
        hashes[path.relative_to(v.D).as_posix()] = digest(path)
    return hashes


def admit(home, install):
    pinned_inputs = inventory()
    native, index, manifest, pins = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not install)
    require(not result['failures'], 'A complete VCL dispatch body remains unproved')
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='VCL methods independently owned by accepted native callsites.', functions=[])
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    existing = [entry for entry in layers if entry.get('module') == HERE.name]
    occupied = [(row['va'], row['va'] + row['size']) for entry in layers
                if entry.get('module') != HERE.name for row in entry['functions']]
    report_path = (HERE / 'proof.json').relative_to(ROOT).as_posix()
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(lo < va + size and va < hi for lo, hi in occupied), 'Installed owner overlaps body')
        for entry in ledger:
            if any(lo < va + size and va < hi for lo, hi in entry['ranges']):
                require(entry['va'] == va and entry['ranges'] == [[va, va + size]]
                        and report_path in entry['proof_sources'], 'Ledger owner overlaps body')
        occupied.append((va, va + size))
        layer['functions'].append(dict(unit=row['symbol'].partition('.')[0], name=row['name'],
            map_symbol=row['symbol'], va=va, size=size, indexed_bytes=row['indexed_bytes'],
            instructions=len(row['instruction_sizes']), link_proof=v.proof(row), baseline_sha256=row['native_sha256'],
            file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
    total = sum(row['size'] for row in layer['functions'])
    indexed = sum(row['indexed_bytes'] for row in layer['functions'])
    report = dict(module=HERE.name, functions=result['functions'], bindings=result['bindings'],
                  accepted_count=len(layer['functions']), sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={k: digest for k, digest in pins.items() if k != 'manifest_sha256'},
                  full_native_bytes=total, indexed_bytes=indexed, outside_index_bytes=total-indexed,
                  source_edit_completed=False, runtime_tested=False)
    require(inventory() == pinned_inputs, 'Proof inputs changed')
    proof_path = HERE / 'proof.json'
    pin_path = HERE / 'inputs-sha256.json'
    if install:
        require(not existing and not proof_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(pinned_inputs))
    else:
        require(read(pin_path) == pinned_inputs, 'Proof inputs differ')
        require(existing == [layer] and proof_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
    print(f'{len(layer["functions"])} bodies / {total} verified bytes')


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--probe', type=Path)
    mode.add_argument('--install', type=Path)
    parser.add_argument('--reuse', action='store_true')
    parser.add_argument('--symbol', action='append')
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('vcl-graphics-form-owners-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    native, index, manifest, _ = v.s.base.p.inputs()
    seed = layer_seed(manifest)
    result = recover(home, seed, native, index, not args.reuse, selected=args.symbol)
    save(home / ('result-' + uuid4().hex[:8] + '.json'), result)


if __name__ == '__main__':
    main()
