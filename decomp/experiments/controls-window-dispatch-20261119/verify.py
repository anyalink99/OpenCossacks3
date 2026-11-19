"""Verify the window-message and showing-state paths in Delphi 7 Controls."""
import argparse
from copy import deepcopy
from pathlib import Path
import re
import struct
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
from trial import boundary_evidence, digest, forms, import_thunks, prepare, read, require, save, strict, symbols, v
from witnesses import extra


def window_data(images, mapped, idr):
    source = (v.D / 'recovered' / v.UNIT / 'Controls.pas').read_text(encoding='latin1')
    require('RM_GetObjectInstance := RegisterWindowMessage(PChar(ControlAtomString));' in source
            and 'SendMessage(Handle, RM_GetObjectInstance, 0, 0)' in source
            and 'if Msg = RM_GetObjectInstance then' in source, 'Registered message source changed')
    entries = re.findall(r'ShowFlags: array\[Boolean\] of Word\s*=\s*\(([^)]+)\)',source)
    require(len(entries) == 1 and 'ShowFlags[FShowing]' in source, 'Missing typed ShowFlags')
    windows = (v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas').read_text(encoding='latin1')
    values = []
    for expression in entries[0].split(','):
        flags = re.findall(r'\bSWP_\w+\b', expression)
        require(len(flags) == 5 and len(set(flags)) == 5,'Unexpected ShowFlags term')
        values.append(sum(int(re.findall(r'^  '+flag+r'\s*=\s*(\$?[0-9A-Fa-f]+);',windows,re.M)[0]
                                  .replace('$','0x'),0) for flag in flags))
    require(len(values) == 2, 'Expected Boolean-indexed table')
    packed = struct.pack('<2H', *values)

    def anchors(name):
        key = ('Controls.' + name).casefold()
        ca, = mapped[1, key]
        va, = idr[key]
        return ca, va

    messages, tables = [], []
    for pe, init, obj, default, show in zip(images, anchors('InitControls'), anchors('ObjectFromHWnd'),
                                            anchors('TWinControl.DefaultHandler'),
                                            anchors('TWinControl.CMShowingChanged')):
        rel = v.relocation_types(pe)
        def field(at, opcode):
            data = v.image_bytes(pe, at, len(opcode) + 4)
            require(data.startswith(opcode) and rel.get(at+len(opcode)) == 3, 'Unexpected relocated instruction')
            address = int.from_bytes(data[len(opcode):], 'little')
            section = pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
            require(section and not section.Characteristics & 0x20000000, 'Expected a data section')
            return address
        def api(at, expected):
            instruction, = v.decode(v.image_bytes(pe, at, 5), at)
            require(instruction.mnemonic == 'call' and import_thunks(pe)(instruction.operands[0].imm)
                    == (b'user32.dll', expected), 'Win32 import changed')
        require(v.image_bytes(pe, init+0xba, 1) == b'\x50', 'RegisterWindowMessage string argument changed')
        api(init+0xbb, b'RegisterWindowMessageA')
        message = field(init+0xc0, b'\xa3')
        require(message == field(obj+0x1d, b'\xa1') == field(default+0xb3, b'\x3b\x3d'),
                'Registration, send, and dispatch use different messages')
        api(obj+0x24, b'SendMessageA')
        messages.append(message)
        require(v.image_bytes(pe, show, 8) == bytes.fromhex('33d28a90a6010000'),
                'Expected zero-extended TWinControl.FShowing')
        table = field(show+8, bytes.fromhex('0fb71455'))
        require(v.image_bytes(pe, table, 4) == packed and v.image_bytes(pe, show+0x10, 1) == b'\x52',
                'Two ShowFlags words or SetWindowPos argument changed')
        api(show+0x22, b'SetWindowPos')
        tables.append(table)
    require(mapped[2, 'controls.rm_getobjectinstance'] == {messages[0]}, 'Registered-message DATA symbol changed')
    return [(messages, 'RegisterWindowMessageA result, ObjectFromHWnd send and DefaultHandler comparison'),
            (tables, 'Boolean-indexed ShowFlags words derived from Windows.pas and passed to SetWindowPos')]


def recover(home, fresh):
    families = read(HERE / 'forecast.json')['families']
    family = dict(bodies=[row for group in families for row in group['bodies']])
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, bounds, _ = prepare(home, manifest, frozen['sources'], fresh)
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    for ca, (va, why) in extra(dict(family, rank=0), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for (ca, va), why in window_data(images, mapped, idr):
        require(pairs.get(ca, va) == va, 'Conflicting window data witness')
        pairs[ca], evidence[ca] = va, why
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
    for path in (prior, HERE / 'verify.py', HERE / 'forecast.json',
                 v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install)
    require(not result['failures'], 'An unproved window-message function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Controls handle identity, default message dispatch and visibility.', functions=[])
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
    home = (args.probe or args.install or ROOT / '.local' / ('wnd-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved window-message bodies')


if __name__ == '__main__':
    main()
