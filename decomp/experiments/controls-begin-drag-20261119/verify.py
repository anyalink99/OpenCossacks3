"""Verify the Controls drag entry point with its native mouse state."""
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
from address_link import resource_string_identity


def drag_bindings(images,mapped,idr):
    controls=(v.D/'recovered'/v.UNIT/'Controls.pas').read_text(encoding='latin1')
    consts=(v.D/'reference/delphi7/Source/Vcl/Consts.pas').read_text(encoding='latin1')
    require('Mouse := TMouse.Create;' in controls and 'Threshold := Mouse.DragThreshold;' in controls
            and 'EInvalidOperation.CreateRes(@SCannotDragForm)' in controls,'Expected source roles changed')
    message,=re.findall(r"SCannotDragForm = '([^']+)';",consts)
    def anchors(name):
        ca,=mapped[1,name.casefold()]
        va,=idr[name.casefold()]
        return ca,va
    mice,resources,classes=[],[],[]
    for pe,init,drag,ctor in zip(images,anchors('Controls.InitControls'),
                                anchors('Controls.TControl.BeginDrag'),anchors('Controls.TMouse.Create')):
        reloc=v.relocation_types(pe)
        def field(at,op):
            raw=v.image_bytes(pe,at,len(op)+4)
            require(raw.startswith(op) and reloc.get(at+len(op))==3,'Expected relocated drag operand')
            return int.from_bytes(raw[len(op):],'little')
        require(v.image_bytes(pe,init+0xdb,2)==b'\xb2\x01','Delphi constructor flag differs')
        vm=field(init+0xdd,b'\xa1')
        call,=v.decode(v.image_bytes(pe,init+0xe2,5),init+0xe2)
        require(call.mnemonic=='call' and call.operands[0].imm==ctor,'Mouse constructor changed')
        mouse=field(init+0xe7,b'\xa3')
        require(mouse==field(drag+0x9f,b'\xa1')
                and v.image_bytes(pe,drag+0xa4,3)==b'\x8b\x70\x08','Different Mouse.DragThreshold source')
        section=pe.get_section_by_rva(mouse-pe.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000,
                'Expected retained mouse data')
        mice.append(mouse)
        classes.append(vm)
        ptr=field(drag+0x26,b'\x8b\x0d')
        require(reloc.get(ptr)==3,'Expected resource pointer')
        data=int.from_bytes(v.image_bytes(pe,ptr,4),'little')
        module,=mapped[2,'sysinit.hinstance'] if pe is images[0] else {0x8fd668}
        require(resource_string_identity(pe,data)==(module,{0:message}),'Unexpected resource text or module')
        resources.append(ptr)
    ca,va=mice
    require(mapped[2,'controls.mouse']=={ca},'Controls.Mouse MAP differs')
    vm=v.scene.class_cell(images[0],classes[0],images[1],classes[1])
    require(vm and vm['compiled_class']['name']==vm['native_class']['name']=='TMouse'
            and vm['compiled_class']['instance_size']==vm['native_class']['instance_size'],
            'Mouse allocation class differs')
    yield ca,va,'Matching Controls.TMouse constructor store and DragThreshold reader'
    yield (*resources,'Complete SCannotDragForm resource text and module')

    helper,=[row for row in read(HERE.parent/'win32-value-helpers-20261118/proof.json')['functions']
            if row['symbol']=='Windows.PointToSmallPoint']
    ca,=mapped[1,'windows.pointtosmallpoint']
    va=helper['va']
    require(v.sha(v.image_bytes(images[0],ca,helper['size']))==helper['compiled_sha256']
            and v.sha(v.image_bytes(images[1],va,helper['size']))==helper['native_sha256'],'PointToSmallPoint bytes differ')
    yield ca,va,'Complete previously verified PointToSmallPoint body'


def recover(home, fresh):
    family = read(HERE / 'forecast.json')['family']
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, bounds, _ = prepare(home, manifest, frozen['sources'], fresh)
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    # DragInit supplies already verified data for the active drag state.
    for ca, (va, why) in extra(dict(family, rank=2), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for ca, va, why in drag_bindings(images, mapped, idr):
        require(pairs.get(ca,va)==va,'Conflicting drag witness')
        pairs[ca],evidence[ca]=va,why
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
                 v.D/'reference/delphi7/Source/Vcl/Consts.pas',HERE.parent/'win32-value-helpers-20261118/proof.json'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install)
    require(not result['failures'], 'An unproved drag function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Controls drag initiation with retained mouse state.', functions=[])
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
    home = (args.probe or args.install or ROOT / '.local' / ('drag-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved drag bodies')


if __name__ == '__main__':
    main()
