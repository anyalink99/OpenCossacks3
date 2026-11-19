"""Verify related window lookup and common-dialog paths on one VCL carrier."""
import argparse
from copy import deepcopy
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
from trial import boundary_evidence, digest, forms, import_thunks, prepare, read, require, save, strict, symbols, v
from witnesses import extra

ADMITTED = {
    'Controls.FindControl',
    'Controls.IsDelphiHandle',
    'Dialogs.CallDefWndProc',
    'Dialogs.DialogHook',
    'Dialogs.ExplorerHook',
    'Dialogs.TCommonDialog.MessageHook',
}


def dialog_data(images, mapped, idr):
    source = (v.D/'recovered'/v.UNIT/'Dialogs.pas').read_text(encoding='latin1')
    require('CreationControl := Self;' in source and 'CreationControl := nil;' in source
            and 'CreationControl.FHandle := Wnd;' in source, 'Expected typed CreationControl sites')
    require('HelpMsg := RegisterWindowMessage(HelpMsgString);' in source
            and 'FindMsg := RegisterWindowMessage(FindMsgString);' in source
            and 'WndProcPtrAtom := GlobalAddAtom(StrFmt(AtomText,' in source
            and "'WndProcPtr%.8X%.8X', [HInstance, GetCurrentThreadID]" in source,
            'Expected source-backed dialog initializers')
    constants = (v.D/'reference/delphi7/Source/Rtl/Win/CommDlg.pas').read_text(encoding='latin1')
    spellings = [re.findall(r"^  "+key+r"MSGSTRING = '([^']+)';",constants,re.M)[0].encode('ascii')+b'\0'
                 for key in ('HELP','FIND')]

    def anchors(name):
        ca, = mapped[1,name.casefold()]
        va, = idr[name.casefold()]
        return ca,va

    data = {name:[] for name in ('Dialogs.CreationControl', 'Dialogs.HelpMsg',
            'Dialogs.FindMsg', 'Dialogs.WndProcPtrAtom', 'SysInit.HInstance')}
    for pe, init, modal, dialog, explorer, subclass in zip(images, anchors('Dialogs.InitGlobals'),
            anchors('Dialogs.TCommonDialog.TaskModalDialog'),anchors('Dialogs.DialogHook'),
            anchors('Dialogs.ExplorerHook'),anchors('Controls.TWinControl.CreateSubClass')):
        rel = v.relocation_types(pe)
        def pointer(at, opcode, suffix=b''):
            raw = v.image_bytes(pe,at,len(opcode)+4+len(suffix))
            require(raw.startswith(opcode) and raw.endswith(suffix)
                    and rel.get(at+len(opcode)) == 3,'Invalid relocated dialog operand')
            return int.from_bytes(raw[len(opcode):len(opcode)+4],'little')
        def api(at, expected, library=b'user32.dll'):
            ins, = v.decode(v.image_bytes(pe,at,5),at)
            require(ins.mnemonic=='call' and import_thunks(pe)(ins.operands[0].imm)==(library,expected),
                    'Unexpected dialog API call')
        require(v.image_bytes(pe,modal+0xc,3)==b'\x89\x45\xf8'
                and v.image_bytes(pe,modal+0x5e,3)==b'\x8b\x45\xf8','Expected saved Self data')
        cell = pointer(modal+0x61,b'\xa3')
        require(cell==pointer(dialog+0x1d,b'\xa1',b'\x89\x58\x3c')
                ==pointer(explorer+0x1d,b'\xa1',b'\x89\x70\x3c'),'Owner differs from both hook receivers')
        data['Dialogs.CreationControl'].append(cell)
        for name,off,spelling in zip(('Dialogs.HelpMsg','Dialogs.FindMsg'),(3,0x12),spellings):
            literal = pointer(init+off,b'\x68')
            require(v.image_bytes(pe,literal,len(spelling))==spelling,'Registered dialog message literal changed')
            api(init+off+5,b'RegisterWindowMessageA')
            data[name].append(pointer(init+off+10,b'\xa3'))
        fmt = b'WndProcPtr%.8X%.8X\0'
        require(v.image_bytes(pe,pointer(init+0x43,b'\xba'),len(fmt))==fmt,
                'Unexpected dialog atom format')
        api(init+0x52,b'GlobalAddAtomA',b'kernel32.dll')
        data['Dialogs.WndProcPtrAtom'].append(pointer(init+0x57,b'\x66\xa3'))
        instance = pointer(init+0x23,b'\xa1',b'\x89\x44\x24\x24')
        require(instance==pointer(subclass+0x13,b'\xa1',b'\x50'),'HInstance operand differs')
        api(subclass+0x19,b'GetClassInfoA')
        data['SysInit.HInstance'].append(instance)
        for cells in data.values():
            address = cells[-1]
            section = pe.get_section_by_rva(address-pe.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000,
                    'Expected writable dialog storage')
    for name,(ca,va) in data.items():
        require(mapped[2,name.casefold()]=={ca},'Unexpected data MAP address for '+name)
        yield ca,va,'Typed call and storage anchors for '+name


def recover(home, fresh, selected=None):
    groups = read(HERE / 'forecast.json')['families']
    family = dict(bodies=[body for group in groups for body in group['bodies']
                          if selected is None or body['symbol'] in selected])
    if selected is not None:
        require({body['symbol'] for body in family['bodies']} == selected, 'Incomplete admitted dialog group')
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, _, _ = prepare(home, manifest, frozen['sources'], fresh)
    text = (home/v.UNIT/'build'/(v.ENTRY+'.map')).read_text()
    bounds = {}
    for unit in ('Controls','Dialogs'):
        bounds.update(v.code_symbols(text,built,unit,allow_methods=True))
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    for ca, (va, why) in extra(dict(family, rank=18), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for ca, va, why in dialog_data(images, mapped, idr):
        require(pairs.get(ca, va) == va, 'Conflicting dialog storage witness')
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
    for path in (prior, HERE/'verify.py', HERE/'forecast.json',
                 v.D/'reference/delphi7/Source/Rtl/Win/CommDlg.pas'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install, ADMITTED)
    require(not result['failures'], 'An unproved dialog or lookup function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Common-dialog and window lookup paths.', functions=[])
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(a < va + size and va < b for a, b in occupied), 'Overlapping installed owner')
        occupied.append((va, va + size))
        layer['functions'].append(dict(
            unit=row['symbol'].partition('.')[0], name=row['name'], map_symbol=row['symbol'], va=va, size=size,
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
    home = (args.probe or args.install or ROOT / '.local' / ('dlg-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved dialog or lookup bodies')


if __name__ == '__main__':
    main()
