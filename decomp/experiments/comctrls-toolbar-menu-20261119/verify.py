"""Recover the Delphi 7 toolbar menu entry points and hook."""
import argparse
from copy import deepcopy
from pathlib import Path
import re
import sys
from uuid import uuid4

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'controls-paired-20261119'))
sys.path.insert(0, str(HERE.parent / 'batch-storage-selection-20261119'))
from trial import boundary_evidence, digest, forms, import_thunks, prepare, read, require, save, strict, symbols, v
from witnesses import extra
from bindings import additional

ADMITTED = {'ComCtrls.ToolMenuKeyMsgHook', 'ComCtrls.TToolBar.InitMenu'}


def hook_storage(images, mapped, idr):
    source = (v.D / 'recovered' / v.UNIT / 'ComCtrls.pas').read_text(encoding='latin1')
    require('ToolMenuHook := SetWindowsHookEx(WH_MSGFILTER, @ToolMenuGetMsgHook, 0,' in source
            and 'UnhookWindowsHookEx(ToolMenuHook)' in source and 'ToolMenuHook: HHOOK;' in source
            and 'GetCursorPos(LastMousePos)' in source and 'LastMenuItem := nil;' in source
            and 'MenuToolBar := nil;' in source and 'MenuButtonIndex := -1;' in source
            and 'InitDone := False;' in source and 'StillModal := False;' in source,
            'Expected menu hook storage assignments')

    def anchors(name):
        key = ('ComCtrls.'+name).casefold()
        ca, = mapped[1,key]
        va, = idr[key]
        return ca,va

    slots = dict(ToolMenuHook=[], LastMenuItem=[], MenuToolBar=[], MenuButtonIndex=[],
                 InitDone=[], StillModal=[], LastMousePos=[])
    for pe, start, release, callback in zip(images, anchors('InitToolMenuHooks'),
                                            anchors('ReleaseToolMenuHooks'), anchors('ToolMenuGetMsgHook')):
        reloc = v.relocation_types(pe)
        def field(at, prefix, suffix=b'', code=False):
            raw = v.image_bytes(pe, at, len(prefix)+4+len(suffix))
            require(raw.startswith(prefix) and raw.endswith(suffix)
                    and reloc.get(at+len(prefix))==3, 'Invalid toolbar storage operand')
            addr = int.from_bytes(raw[len(prefix):len(prefix)+4], 'little')
            if not code:
                sec = pe.get_section_by_rva(addr-pe.OPTIONAL_HEADER.ImageBase)
                require(sec and sec.Characteristics & 0x80000000
                        and not sec.Characteristics & 0x20000000, 'Expected writable toolbar storage')
            return addr
        def api(at, expected):
            ins, = v.decode(v.image_bytes(pe,at,5),at)
            require(ins.mnemonic=='call' and import_thunks(pe)(ins.operands[0].imm)==(b'user32.dll',expected),
                    'Unexpected toolbar API')
        require(field(start+0x22,b'\xb8',code=True)==callback
                and v.image_bytes(pe,start+0x27,3)==b'\x50\x6a\xff', 'Incorrect callback or WH_MSGFILTER')
        api(start+0x2a,b'SetWindowsHookExA')
        hook = field(start+0x2f,b'\xa3')
        api(release+0xf,b'UnhookWindowsHookEx')
        require(hook == field(start+0x11,b'\x83\x3d',b'\0') == field(release+9,b'\xa1')
                == field(release+0x16,b'\xa3'), 'Different hook cells')
        slots['ToolMenuHook'].append(hook)
        for name, at, opcode, literal in (
                ('LastMenuItem',release+0x1d,b'\xa3',b''),
                ('MenuToolBar',release+0x24,b'\xa3',b''),
                ('MenuButtonIndex',release+0x29,b'\xc7\x05',b'\xff'*4),
                ('InitDone',release+0x33,b'\xc6\x05',b'\0'),
                ('StillModal',start,b'\xc6\x05',b'\0'),
                ('LastMousePos',start+7,b'\x68',b'')):
            slots[name].append(field(at,opcode,literal))
        require(all(v.image_bytes(pe,release+off,2)==b'\x33\xc0' for off in (0x14,0x1b,0x22)),
                'Expected zero-initialized menu fields')
        api(start+0xc,b'GetCursorPos')
    for name,(ca,va) in slots.items():
        require(mapped[2,'comctrls.'+name.casefold()]=={ca},'MAP disagrees on '+name)
        yield ca,va,'Toolbar hook initialize/release '+name
    ca,va = slots['LastMousePos']
    yield ca+4,va+4,'Windows POINT second coordinate of GetCursorPos output'


def recover(home, fresh, selected=None):
    groups = read(HERE / 'forecast.json')['families']
    family = dict(bodies=[body for group in groups for body in group['bodies']
                          if selected is None or body['symbol'] in selected])
    if selected is not None:
        require({b['symbol'] for b in family['bodies']} == selected, 'Incomplete admitted toolbar group')
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, _, _ = prepare(home, manifest, frozen['sources'], fresh)
    text = (home/v.UNIT/'build'/(v.ENTRY+'.map')).read_text()
    bounds = v.code_symbols(text, built, 'ComCtrls', allow_methods=True)
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    for ca, (va, why) in extra(dict(family, rank=0), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for ca, va in additional('ComCtrls', images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting accepted toolbar witness')
        pairs[ca], evidence[ca] = va, 'Accepted toolbar hook lifecycle and toolbar receiver'
    for ca, va, why in hook_storage(images, mapped, idr):
        require(pairs.get(ca, va) == va, 'Conflicting toolbar storage witness')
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
                 HERE.parent/'batch-storage-selection-20261119/bindings.py'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install, ADMITTED)
    require(not result['failures'], 'An unproved toolbar function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='ComCtrls toolbar menu dispatch.', functions=[])
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(a < va + size and va < b for a, b in occupied), 'Overlapping installed owner')
        occupied.append((va, va + size))
        layer['functions'].append(dict(
            unit='ComCtrls', name=row['name'], map_symbol=row['symbol'], va=va, size=size,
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
    home = (args.probe or args.install or ROOT / '.local' / ('tb-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved toolbar bodies')


if __name__ == '__main__':
    main()
