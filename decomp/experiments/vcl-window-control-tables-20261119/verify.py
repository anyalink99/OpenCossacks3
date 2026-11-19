"""Verify VCL memo, visibility, monitor and drag-state paths."""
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

ADMITTED = {'Controls.TControl.Dragging',
            'StdCtrls.TCustomMemo.CreateParams', 'Forms.SetVisible',
            'Forms.TScreen.MonitorFromPoint'}


def window_tables(images,mapped,idr):
    src=v.D/'recovered'/v.UNIT
    win=v.D/'reference/delphi7/Source/Rtl/Win'
    edits=(src/'StdCtrls.pas').read_text(encoding='latin1')
    forms=(src/'Forms.pas').read_text(encoding='latin1')
    mm=(src/'MultiMon.pas').read_text(encoding='latin1')
    const=(win/'Windows.pas').read_text(encoding='latin1')
    require('Alignments: array[Boolean, TAlignment] of DWORD' in edits
            and '((ES_LEFT, ES_RIGHT, ES_CENTER),(ES_RIGHT, ES_LEFT, ES_CENTER))' in edits
            and 'ScrollBar: array[TScrollStyle] of DWORD' in edits
            and 'WordWraps: array[Boolean] of DWORD' in edits
            and 'TScrollStyle = (ssNone, ssHorizontal, ssVertical, ssBoth);' in edits,
            'Unexpected memo source tables')
    require('TMonitorDefaultTo = (mdNearest, mdNull, mdPrimary);' in forms
            and 'MonitorDefaultFlags[MonitorDefault]' in forms
            and '@MonitorFromPoint := @xMonitorFromPoint;' in mm,'Monitor branch source changed')
    require('IsWindowVisible(FHandle) = AppVisible' in forms and 'ShowFlags[Value]' in forms
            and 'AppVisible := Value;' in forms,'Missing visibility consumer')
    def number(token, source=const):
        value,=re.findall(r'^\s*'+token+r'\s*=\s*(\$?[0-9A-Fa-f]+);',source,re.M)
        return int(value.replace('$','0x'),0)
    words=tuple(number(token) for token in ('ES_LEFT','ES_RIGHT','ES_CENTER','WS_HSCROLL','WS_VSCROLL','ES_AUTOHSCROLL'))
    left,right,center,hs,vs,wrap=words
    arrays=(struct.pack('<6I',left,right,center,right,left,center),
            struct.pack('<4I',0,hs,vs,hs|vs),struct.pack('<2I',0,wrap))
    flags=sum(number(n) for n in ('SWP_NOSIZE','SWP_NOMOVE','SWP_NOZORDER','SWP_NOACTIVATE'))
    show_flags=struct.pack('<2H',flags|number('SWP_HIDEWINDOW'),flags|number('SWP_SHOWWINDOW'))
    monitors=struct.pack('<3I', *(number('MONITOR_DEFAULTTO'+kind,mm)
                                  for kind in ('NEAREST','NULL','PRIMARY')))

    def anchors(name):
        key=name.casefold()
        ca,=mapped[1,key]
        va,=idr[key]
        return ca,va

    kinds=('Memo.Alignments','Memo.ScrollBar','Memo.WordWraps','Forms.AppVisible','Forms.ShowFlags',
           'Forms.MonitorDefaultFlags','MultiMon.MonitorFromPoint reference')
    slots={name:[] for name in kinds}
    for pe,memo,show,monitor,init,stub in zip(images,anchors('StdCtrls.TCustomMemo.CreateParams'),
            anchors('Forms.SetVisible'),anchors('Forms.TScreen.MonitorFromPoint'),anchors('MultiMon.InitMultiMonStubs'),
            anchors('MultiMon.xMonitorFromPoint')):
        rel=v.relocation_types(pe)
        def pointer(at,op):
            raw=v.image_bytes(pe,at,len(op)+4)
            require(raw.startswith(op) and rel.get(at+len(op))==3,'Bad VCL field relocation')
            return int.from_bytes(raw[len(op):],'little')
        def data(at,op,expected):
            va=pointer(at,op)
            require(v.image_bytes(pe,va,len(expected))==expected,'Different complete VCL table')
            return va
        def api(at,name):
            ins,=v.decode(v.image_bytes(pe,at,5),at)
            require(ins.mnemonic=='call' and import_thunks(pe)(ins.operands[0].imm)==(b'user32.dll',name),
                    'Different visibility API')
        a=data(memo+0x21,bytes.fromhex('8d0485'),arrays[0])
        s=data(memo+0x56,bytes.fromhex('0b0495'),arrays[1])
        w=data(memo+0x3e,bytes.fromhex('8b0c8d'),arrays[2])
        require(v.image_bytes(pe,memo+0x1b,6)==bytes.fromhex('83e07f8d0440') and
                v.image_bytes(pe,memo+0x5d,3)==b'\x89\x47\x04','Different style table indices or destination')
        visible=pointer(show+0x1b,b'\x3a\x05')
        require(visible==pointer(show+0x23,b'\x3a\x1d')==pointer(show+0x51,b'\x88\x1d'),
                'Visibility test and write differ')
        api(show+0x10,b'IsWindowVisible')
        ft=data(show+0x2f,bytes.fromhex('0fb70445'),show_flags)
        api(show+0x4c,b'SetWindowPos')
        mt=data(monitor+0xd,bytes.fromhex('8b0485'),monitors)
        reference=pointer(monitor+0x1a,b'\xa1')
        mm_cell=int.from_bytes(v.image_bytes(pe,reference,4),'little')
        require(rel.get(reference)==3 and mm_cell==pointer(init+0x2d,b'\xc7\x05')
                and rel.get(init+0x33)==3
                and int.from_bytes(v.image_bytes(pe,init+0x33,4),'little')==stub
                and v.image_bytes(pe,monitor+0x1f,4)==b'\x8b\x00\xff\xd0',
                'Monitor stub installation or indirect call differs')
        if pe is images[0]:
            require(mapped[2,'forms.appvisible']=={visible} and mapped[2,'forms.showflags']=={ft}
                    and mapped[2,'forms.monitordefaultflags']=={mt}
                    and mapped[2,'multimon.monitorfrompoint']=={mm_cell},'Different VCL data MAP')
        for name,value in zip(kinds,(a,s,w,visible,ft,mt,reference)):
            slots[name].append(value)
    for name,(ca,va) in slots.items():
        yield ca,va,'Typed VCL storage witness for '+name


def recover(home, fresh):
    groups = read(HERE / 'forecast.json')['families']
    family = dict(bodies=[body for group in groups for body in group['bodies'] if body['symbol'] in ADMITTED])
    require({body['symbol'] for body in family['bodies']} == ADMITTED, 'Incomplete admitted control group')
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, _, _ = prepare(home, manifest, frozen['sources'], fresh)
    text=(home/v.UNIT/'build'/(v.ENTRY+'.map')).read_text()
    bounds={}
    for unit in ('Controls','Forms','StdCtrls'):
        bounds.update(v.code_symbols(text,built,unit,allow_methods=True))
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    # The unchanged DragInit witness establishes the shared QualifyingSites list.
    for ca, (va, why) in extra(dict(family, rank=2), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for ca, va, why in window_tables(images,mapped,idr):
        require(pairs.get(ca,va)==va,'Conflicting VCL data witness')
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
                 v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas',
                 v.D/'recovered/pascal-vcl-142/MultiMon.pas'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install)
    require(not result['failures'], 'An unproved VCL function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='VCL drag, memo, app visibility and monitor lookup.', functions=[])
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
    home = (args.probe or args.install or ROOT / '.local' / ('vct-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved VCL bodies')


if __name__ == '__main__':
    main()
