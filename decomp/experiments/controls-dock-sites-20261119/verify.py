"""Recover the dock-site registry from the pinned Delphi 7 Controls source."""
import argparse
from copy import deepcopy
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
from trial import boundary_evidence, digest, forms, prepare, read, require, save, strict, symbols, v
from witnesses import extra


def dock_list(images, mapped, idr):
    source = (v.D / 'recovered' / v.UNIT / 'Controls.pas').read_text(encoding='latin1')
    require('DockSiteList: TList;' in source and
            'if DockSiteList = nil then DockSiteList := TList.Create;' in source and
            'Index := DockSiteList.IndexOf(Pointer(Site));' in source and
            'Site := TWinControl(DockSiteList[I]);' in source, 'Dock-site source body changed')
    key = 'controls.registerdocksite'
    compiled, = mapped[1, key]
    native, = idr[key]
    result = []
    for pe, entry in zip(images, (compiled, native)):
        values = []
        for offset, opcode in ((0xb, b'\x83\x3d'), (0x20, b'\xa3'), (0x29, b'\xa1')):
            at = entry + offset
            raw = v.image_bytes(pe, at, len(opcode) + 4)
            require(raw.startswith(opcode), 'Unexpected dock registry opcode')
            require(v.relocation_types(pe).get(at + len(opcode)) == 3, 'Missing registry relocation')
            address = int.from_bytes(raw[len(opcode):], 'little')
            section = pe.get_section_by_rva(address - pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics & 0x80000000
                    and not section.Characteristics & 0x20000000, 'Dock registry is not writable data')
            values.append(address)
        require(len(set(values)) == 1, 'Registry test, store and read differ')
        result.append(values[0])
    require(mapped[2, 'controls.docksitelist'] == {result[0]}, 'DockSiteList DATA symbol changed')
    return tuple(result)


def recover(home, fresh):
    family = read(HERE / 'forecast.json')['family']
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, bounds, _ = prepare(home, manifest, frozen['sources'], fresh)
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    # The unchanged DragInit witness establishes the shared QualifyingSites list.
    for ca, (va, why) in extra(dict(family, rank=2), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    ca, va = dock_list(images, mapped, idr)
    require(pairs.get(ca, va) == va, 'Conflicting dock-site registry')
    pairs[ca], evidence[ca] = va, 'Controls.DockSiteList null test, TList construction store and IndexOf receiver'
    bodies = []
    failures = {}
    for body in family['bodies']:
        name = body['symbol']
        try:
            impl, = [s for s in v.source_entries()[name.casefold()]
                     if not re.search(r'\bforward\s*;', s, re.I)]
            require(not re.search(r'\b(?:asm|assembler)\b', impl, re.I), 'Inline assembly')
            bodies.append(strict(body, images, index, bounds, mapped, idr, pairs, []))
        except (AssertionError, ValueError, KeyError) as error:
            failures[name] = str(error)
        print(name, failures.get(name, 'passed'), flush=True)
    return dict(functions=bodies, failures=failures, bindings=evidence)


def inventory():
    prior = HERE.parent / 'controls-paired-20261119/inputs-sha256.json'
    pins = read(prior)
    for path, expected in pins.items():
        require(digest(v.D / path) == expected, 'Changed dependency: ' + path)
    for path in (prior, HERE / 'verify.py', HERE / 'forecast.json'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install)
    require(not result['failures'], 'An unproved dock-site function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Controls dock-site registry and point lookup.', functions=[])
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(a < va + size and va < b for a, b in occupied), 'Overlapping installed owner')
        occupied.append((va, va + size))
        layer['functions'].append(dict(
            unit='Controls', name=row['name'], map_symbol=row['symbol'], va=va, size=size,
            indexed_bytes=size, instructions=len(row['instruction_sizes']),
            link_proof=v.proof(row), baseline_sha256=row['native_sha256'],
            file_offset=native.get_offset_from_rva(va - manifest['image_base'])))
    total = sum(f['size'] for f in layer['functions'])
    report = dict(module=HERE.name, functions=result['functions'],
                  bindings=result['bindings'], accepted_count=len(layer['functions']),
                  sources={x['path']: x['sha256'] for x in seed['sources']},
                  pins={k: h for k, h in pins.items() if k != 'manifest_sha256'},
                  indexed_bytes=total, full_native_bytes=total, outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    require(inventory() == before, 'Proof inputs changed')
    proof_file = HERE / 'proof.json'
    pins_file = HERE / 'inputs-sha256.json'
    if install:
        require(not existing and not proof_file.exists() and not pins_file.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D / 'recovered/project.json').write_bytes(v.ENC(manifest))
        proof_file.write_bytes(v.ENC(report))
        pins_file.write_bytes(v.ENC(before))
    else:
        require(read(pins_file) == before, 'Proof pins changed')
        require(existing == [layer] and proof_file.read_bytes() == v.ENC(report), 'Fresh proof differs')
    print(f'{len(layer["functions"])} bodies / {total} verified bytes')


def main():
    parser = argparse.ArgumentParser()
    actions = parser.add_mutually_exclusive_group()
    actions.add_argument('--probe', type=Path)
    actions.add_argument('--install', type=Path)
    parser.add_argument('--reuse', action='store_true')
    args = parser.parse_args()
    home = (args.probe or args.install or ROOT / '.local' / ('dock-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved dock-site bodies')


if __name__ == '__main__':
    main()
