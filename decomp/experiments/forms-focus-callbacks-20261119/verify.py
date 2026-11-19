"""Verify Delphi Forms focus, window enumeration and thread callbacks."""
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


def forms_storage(images, mapped, idr):
    source=(v.D/'recovered'/v.UNIT/'Forms.pas').read_text(encoding='latin1')
    require(all(text in source for text in (
        'TaskActiveWindow := ActiveWindow;', 'TaskFirstWindow := 0;', 'TaskFirstTopMost := 0;',
        'EnumThreadWindows(GetCurrentThreadID, @DoFindWindow, 0);',
        'FocusCount := Integer(FocusState);','Count := FocusCount;',
        'Result := FocusCount = Count;', 'Classes.WakeMainThread := WakeMainThread;',
        'Classes.WakeMainThread := nil;',
        "@SetLayeredWindowAttributes := GetProcAddress(ModH, 'SetLayeredWindowAttributes');")),
        'Expected Forms source witnesses')
    classes=(v.D/'reference/delphi7/Source/Rtl/Common/Classes.pas').read_text(encoding='latin1')
    require(re.search(r'\bWakeMainThread\s*:\s*TNotifyEvent\b',classes),'WakeMainThread event declaration changed')

    def anchors(name):
        key=('Forms.'+name).casefold()
        ca, = mapped[1,key]
        va, = idr[key]
        return ca,va

    names=('TaskActiveWindow','TaskFirstWindow','TaskFirstTopMost','FocusCount',
           'SetLayeredWindowAttributes','WakeMainThread reference','WakeMainThread routine','DoFindWindow callback')
    pairs={name:[] for name in names}
    for pe, find, callback, restore, send, hook, unhook, wake, init in zip(images,
            anchors('FindTopMostWindow'), anchors('DoFindWindow'), anchors('RestoreFocusState'),
            anchors('SendFocusMessage'), anchors('TApplication.HookSynchronizeWakeup'),
            anchors('TApplication.UnhookSynchronizeWakeup'), anchors('TApplication.WakeMainThread'),
            anchors('InitProcs')):
        reloc=v.relocation_types(pe)
        def field(at, opcode, suffix=b''):
            raw=v.image_bytes(pe,at,len(opcode)+4+len(suffix))
            require(raw.startswith(opcode) and raw.endswith(suffix) and reloc.get(at+len(opcode))==3,
                    'Unexpected Forms relocation')
            return int.from_bytes(raw[len(opcode):len(opcode)+4],'little')
        def api(at, dll, name):
            ins,=v.decode(v.image_bytes(pe,at,5),at)
            require(ins.mnemonic=='call' and import_thunks(pe)(ins.operands[0].imm)==(dll,name),
                    'Unexpected Forms API call')
        active=field(find,b'\xa3')
        first=field(find+7,b'\xa3')
        top=field(find+0xe,b'\xa3')
        require(v.image_bytes(pe,find+5,2)==v.image_bytes(pe,find+0xc,2)==b'\x33\xc0',
                'Window enumeration zero stores changed')
        require(active==field(callback+7,b'\x3b\x1d')
                and first==field(callback+0x42,b'\x89\x1d')==field(find+0x2e,b'\xa1')
                and top==field(callback+0x53,b'\x89\x1d')==field(find+0x34,b'\xa1'),
                'EnumThreadWindows producer/consumer cells differ')
        require(field(find+0x15,b'\x68')==callback,'Different enumeration callback')
        api(find+0x20,b'user32.dll',b'EnumThreadWindows')
        focus=field(restore,b'\xa3')
        require(focus==field(send+1,b'\x8b\x1d')==field(send+0x15,b'\x3b\x1d'),
                'FocusCount write and guarded reads differ')
        api(send+0x10,b'user32.dll',b'SendMessageA')
        event=field(hook,b'\x8b\x15')
        require(event==field(unhook,b'\xa1') and reloc.get(event)==3,
                'Different WakeMainThread indirection')
        require(v.image_bytes(pe,hook+6,3)==b'\x89\x42\x04' and field(hook+9,b'\xc7\x02')==wake
                and v.image_bytes(pe,unhook+5,8)==bytes.fromhex('33d28910895004c3'),
                'Method pair or callback clear differs')
        event_record=int.from_bytes(v.image_bytes(pe,event,4),'little')
        sec=pe.get_section_by_rva(event_record-pe.OPTIONAL_HEADER.ImageBase)
        require(sec and sec.Characteristics&0x80000000 and
                v.image_bytes(pe,event_record,8)==b'\0'*8,'Expected writable zeroed method pair')
        if pe is images[0]:
            require(mapped[2,'classes.wakemainthread']=={event_record},'Classes event MAP differs')
        for off,spelling in ((1,b'User32.dll\0'),(0x11,b'SetLayeredWindowAttributes\0')):
            address=field(init+off,b'\x68')
            require(v.image_bytes(pe,address,len(spelling))==spelling,'Different optional Win32 API text')
        api(init+6,b'kernel32.dll',b'GetModuleHandleA')
        api(init+0x17,b'kernel32.dll',b'GetProcAddress')
        values=(active,first,top,focus,field(init+0x1c,b'\xa3'),event,wake,callback)
        for name,address in zip(names,values):
            pairs[name].append(address)
    for name,(ca,va) in pairs.items():
        if name in names[:5]:
            require(mapped[2,'forms.'+name.casefold()]=={ca},'Storage MAP differs for '+name)
        yield ca,va,'Source & native Forms anchors for '+name


def recover(home, fresh):
    groups = read(HERE / 'forecast.json')['families']
    family = dict(bodies=[body for group in groups for body in group['bodies']
                          if body['symbol'] != 'Forms.TApplication.CreateHandle'])
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, _, _ = prepare(home, manifest, frozen['sources'], fresh)
    text = (home/v.UNIT/'build'/(v.ENTRY+'.map')).read_text()
    bounds = v.code_symbols(text,built,'Forms',allow_methods=True)
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    for ca, (va, why) in extra(dict(family, rank=0), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for ca, va, why in forms_storage(images, mapped, idr):
        require(pairs.get(ca, va) == va, 'Conflicting Forms storage witness')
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
                 v.D/'reference/delphi7/Source/Rtl/Common/Classes.pas'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install)
    require(not result['failures'], 'An unproved Forms function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Forms focus and application callback paths.', functions=[])
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(a < va + size and va < b for a, b in occupied), 'Overlapping installed owner')
        occupied.append((va, va + size))
        layer['functions'].append(dict(
            unit='Forms', name=row['name'], map_symbol=row['symbol'], va=va, size=size,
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
    home = (args.probe or args.install or ROOT / '.local' / ('frm-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved Forms bodies')


if __name__ == '__main__':
    main()
