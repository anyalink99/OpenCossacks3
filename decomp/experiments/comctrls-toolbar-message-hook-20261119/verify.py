"""Close the remaining toolbar hook with full caller and dependency evidence."""
import argparse
from collections import defaultdict
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PRIOR = HERE.parent / 'comctrls-toolbar-menu-20261119'
MENU_IDR = HERE.parent / 'fast-vcl-129/native-identities.map'
LIBRARY_IDR = HERE.parent / 'terra-vcl-20261116-c/native-idr-evidence.map'
SYMBOL = 'ComCtrls.ToolMenuGetMsgHook'
loader = importlib.util.spec_from_file_location('_prior_toolbar_hook', PRIOR / 'verify.py')
previous = importlib.util.module_from_spec(loader)
loader.loader.exec_module(previous)
from call_bindings import requests

v, read, require, digest = previous.v, previous.read, previous.require, previous.digest


def evidence_for_held_body(images, mapped, idr, symbol, expected, limit):
    ca, = mapped[1, symbol.casefold()]
    va, = idr[symbol.casefold()]
    c, n = images
    lhs, lc = v.s.managed.bounded(c, ca, ca + limit, 0)
    rhs, rc = v.s.managed.bounded(n, va, va + limit, 0)
    require(lhs == rhs == bytes.fromhex(expected), 'Changed dependency ' + symbol)
    patches = v.prove_body(lhs, ca, c, rhs, va, n, {})
    return dict(symbol=symbol, compiled=ca, native=va, bytes=expected, compiled_cfg=lc, native_cfg=rc,
                patches=patches, source_credit=0)


def prove(home, manifest, native, index, fresh):
    frozen = read(previous.forms.FROZEN)
    compiled, entries, _, _ = previous.prepare(home, manifest, frozen['sources'], fresh)
    mapped, idr = previous.symbols(entries)
    for path in (MENU_IDR, LIBRARY_IDR):
        for name, addr in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\S+)_([0-9A-Fa-f]{8})\s*$', path.read_text(), re.M):
            idr[name.casefold()].add(int(addr, 16))
    row, = [body for group in read(PRIOR / 'forecast.json')['families'] for body in group['bodies']
            if body['symbol'] == SYMBOL]
    family = dict(bodies=[row], rank=0)
    ca, = mapped[1, SYMBOL.casefold()]
    va, size = row['va'], row['size']
    images = compiled, native
    code, raw = (v.image_bytes(image, address, size) for image, address in zip(images, (ca, va)))
    pairs, evidence = previous.boundary_evidence(family, images, entries, mapped, idr, frozen)

    def add(left, right, why):
        require(pairs.get(left, right) == right, 'Conflicting toolbar binding')
        pairs[left], evidence[left] = right, why

    for left, (right, why) in previous.extra(family, images, mapped, idr, index).items():
        add(left, right, why)
    for left, right in previous.additional('ComCtrls', images, mapped, idr, index).items():
        add(left, right, 'Accepted toolbar globals and receiver')
    for left, right, why in previous.hook_storage(images, mapped, idr):
        add(left, right, why)
    entry_names = defaultdict(set)
    for entry in entries:
        if entry['segment'] == 1:
            entry_names[entry['address']].add(entry['symbol'].casefold())
    thunks = tuple(previous.import_thunks(image) for image in images)
    for left, right in sorted(requests({SYMBOL: (ca, code, va, raw)}, compiled, native)):
        named = [name for name in sorted(entry_names[left]) if mapped[1, name] == {left} and idr[name] == {right}]
        impls = tuple(resolve(addr) for resolve, addr in zip(thunks, (left, right)))
        if named:
            add(left, right, 'Unique MAP/IDR ' + ', '.join(named))
        elif impls[0] and impls[0] == impls[1]:
            add(left, right, 'Identical relocated import thunk ' + repr(impls[0]))
    dependencies = [evidence_for_held_body(images, mapped, idr, 'Menus.TMenuItem.GetParentMenu',
                      'eb028bc28b506485d275f78b4070c3', 15),
                    evidence_for_held_body(images, mapped, idr, 'Windows.HiWord', 'c1e810c3', 4)]
    find_name = 'menus.tmenu.finditem'
    c_find, = mapped[1, find_name]
    n_find, = idr[find_name]
    c_iterate, = mapped[1, 'menus.iteratemenus']
    n_iterate, = idr['menus.iteratemenus']
    c_block, gc = v.s.managed.bounded(compiled, c_find, c_find + 47, 0)
    n_block, gn = v.s.managed.bounded(native, n_find, n_find + 47, 0)
    require(len(c_block) == len(n_block) == 47, 'Incomplete FindItem CFG')
    require(c_block[0x12] == n_block[0x12] == 0xb9, 'Find callback load changed')
    c_callback, n_callback = c_find - 0x98, n_find - 0x98
    require(mapped[1, 'menus.find'] == {c_callback} and
            all(v.relocation_types(image).get(addr + 0x13) == 3 and
                int.from_bytes(block[0x13:0x17], 'little') == callback
                for image, addr, block, callback in zip(images, (c_find, n_find),
                    (c_block, n_block), (c_callback, n_callback))), 'Unverified FindItem callback site')
    patches = v.prove_body(c_block, c_find, compiled, n_block, n_find, native,
                           {c_iterate: n_iterate, c_callback: n_callback})
    dependencies.append(dict(symbol='Menus.TMenu.FindItem', compiled=c_find, native=n_find, size=47,
        caller_callback=dict(compiled=c_callback, native=n_callback), compiled_cfg=gc, native_cfg=gn,
        compiled_code=c_block.hex(), native_code=n_block.hex(), patches=patches, source_credit=0))
    for dep in dependencies:
        add(dep['compiled'], dep['native'], 'Verified retained dependency ' + dep['symbol'])
    source, = [s for s in v.source_entries()[SYMBOL.casefold()] if not re.search(r'\bforward\s*;', s, re.I)]
    require(not re.search(r'\b(?:asm|assembler|external)\b', source, re.I), 'Not a source-backed toolbar hook')
    body = previous.strict(row, images, index, bounds_for_hook(home, compiled), mapped, idr, pairs, [])
    return body, evidence, dependencies


def bounds_for_hook(home, compiled):
    map_path = home / v.UNIT / 'build' / (v.ENTRY + '.map')
    return v.code_symbols(map_path.read_text(), compiled, 'ComCtrls', allow_methods=True)


def inventory():
    pinned = previous.inventory()
    for path in (HERE / 'verify.py', PRIOR / 'inputs-sha256.json', MENU_IDR, LIBRARY_IDR):
        pinned[path.relative_to(v.D).as_posix()] = digest(path)
    return pinned


def main():
    cli = argparse.ArgumentParser()
    modes = cli.add_mutually_exclusive_group()
    modes.add_argument('--probe', type=Path)
    modes.add_argument('--install', type=Path)
    args = cli.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('toolbar-hook-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    native, index, manifest, pins = v.s.base.p.inputs()
    before = inventory()
    body, evidence, dependencies = prove(home, manifest, native, index, not (args.probe or args.install))
    require(before == inventory(), 'Proof inputs changed')
    va, size = body['va'], body['size']
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == v.MODULE]
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    existing = [layer for layer in layers if layer.get('module') == HERE.name]
    occupied = [(item['va'], item['va'] + item['size']) for layer in layers
                if layer.get('module') != HERE.name for item in layer['functions']]
    require(not any(lo < va + size and va < hi for lo, hi in occupied), 'Installed owner overlaps hook')
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Editable ComCtrls toolbar message hook.', functions=[dict(
        unit='ComCtrls', name=body['name'], map_symbol=SYMBOL, va=va, size=size, indexed_bytes=size,
        instructions=len(body['instruction_sizes']), link_proof=v.proof(body), baseline_sha256=body['native_sha256'],
        file_offset=native.get_offset_from_rva(va - manifest['image_base']))])
    report = dict(module=HERE.name, functions=[body], bindings=evidence, retained_dependencies=dependencies,
                  accepted_count=1, sources={entry['path']: entry['sha256'] for entry in seed['sources']},
                  pins={k: h for k, h in pins.items() if k != 'manifest_sha256'}, full_native_bytes=size,
                  indexed_bytes=size, outside_index_bytes=0, source_edit_completed=False, runtime_tested=False)
    proof_path, pins_path = HERE / 'proof.json', HERE / 'inputs-sha256.json'
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    for entry in ledger:
        if any(lo < va + size and va < hi for lo, hi in entry['ranges']):
            require(entry['va'] == va and entry['ranges'] == [[va, va + size]] and
                    proof_path.relative_to(ROOT).as_posix() in entry['proof_sources'], 'Ledger owner overlaps hook')
    if args.probe:
        (home / 'complete-hook-observation.json').write_bytes(v.ENC(report))
    elif args.install:
        require(not existing and not proof_path.exists() and not pins_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_path.write_bytes(v.ENC(report))
        pins_path.write_bytes(v.ENC(before))
    else:
        require(existing == [layer] and proof_path.read_bytes() == v.ENC(report) and read(pins_path) == before,
                'Fresh proof changed')
    print(f'{SYMBOL}: {size} bytes, complete replay', flush=True)


if __name__ == '__main__':
    main()
