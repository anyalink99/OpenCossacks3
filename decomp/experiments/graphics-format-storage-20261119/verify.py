"""Recover Graphics lazy format accessors and palette teardown."""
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

ADMITTED = {'Graphics.GetClipboardFormats', 'Graphics.GetFileFormats', 'Graphics.InternalDeletePalette'}


def graphics_storage(images,mapped,idr):
    source=(v.D/'recovered'/v.UNIT/'Graphics.pas').read_text(encoding='latin1')
    require('SystemPalette16 := CreateSystemPalette(Pal16);' in source and
            'if (Pal <> 0) and (Pal <> SystemPalette16) then' in source,'Palette lifetime source changed')
    def anchors(name):
        key=('Graphics.'+name).casefold()
        ca,=mapped[1,key]
        va,=idr[key]
        return ca,va
    def relocation(pe, at, opcode, suffix=b''):
        raw=v.image_bytes(pe,at,len(opcode)+4+len(suffix))
        require(raw.startswith(opcode) and raw.endswith(suffix)
                and v.relocation_types(pe).get(at+len(opcode))==3,'Unexpected graphics operand')
        return int.from_bytes(raw[len(opcode):len(opcode)+4],'little')
    def call(pe, at):
        ins,=v.decode(v.image_bytes(pe,at,5),at)
        require(ins.mnemonic=='call','Expected Graphics call')
        return ins.operands[0].imm
    def data_slot(name,pair):
        ca,va=pair
        require(mapped[2,'graphics.'+name.casefold()]=={ca},'Unexpected MAP for '+name)
        for pe,at in zip(images,pair):
            sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
            require(sec and sec.Characteristics&0x80000000 and not sec.Characteristics&0x20000000,
                    'Expected writable graphics storage')
        return ca,va
    for slot,cls in (('ClipboardFormats','TClipboardFormats'),('FileFormats','TFileFormatsList')):
        require(f'if {slot} = nil then {slot} := {cls}.Create;' in source
                and f'Result := {slot};' in source, 'Lazy format accessor changed')
        cells,vmts=[],[]
        ctor=anchors(cls+'.Create')
        for pe,entry,constructor in zip(images,anchors('Get'+slot),ctor):
            cell=relocation(pe,entry,b'\x83\x3d',b'\0')
            require(cell==relocation(pe,entry+0x15,b'\xa3')==relocation(pe,entry+0x1a,b'\xa1'),
                    'Format list test, store and result differ')
            require(v.image_bytes(pe,entry+9,2)==b'\xb2\x01' and call(pe,entry+0x10)==constructor,
                    'Different Delphi class-constructor call')
            vmts.append(relocation(pe,entry+0xb,b'\xa1'))
            cells.append(cell)
        class_cell=v.scene.class_cell(images[0],vmts[0],images[1],vmts[1])
        require(class_cell and all(class_cell[key]['name']==cls for key in ('compiled_class','native_class'))
                and class_cell['compiled_class']['instance_size']==class_cell['native_class']['instance_size'],
                'Retained class reference differs')
        yield (*data_slot(slot,cells),'Typed lazy constructor, store and result for '+slot)
        yield (*ctor,'Unique MAP/IDR for typed constructor '+cls)
        yield (*vmts,'Matching retained VMT reference for '+cls)

    cells,tables=[],[]
    for pe,init,drop,create in zip(images,anchors('InitScreenLogPixels'),
            anchors('InternalDeletePalette'),anchors('CreateSystemPalette')):
        require(v.image_bytes(pe,init+0x24,5)==b'\xba\x0f\0\0\0' and call(pe,init+0x29)==create,
                'Expected CreateSystemPalette open-array call')
        table=relocation(pe,init+0x1f,b'\xb8')
        tables.append(v.image_bytes(pe,table,64))
        cell=relocation(pe,init+0x2e,b'\xa3')
        require(cell==relocation(pe,drop+4,b'\x3b\x05')
                and import_thunks(pe)(call(pe,drop+0xd))==(b'gdi32.dll',b'DeleteObject'),
                'Palette assignment, guard and deletion differ')
        cells.append(cell)
    require(tables[0]==tables[1] and len(tables[0])==64,'Palette inputs differ')
    yield (*data_slot('SystemPalette16',cells),'System palette allocation and preserved-handle guard')


def recover(home, fresh):
    groups = read(HERE / 'forecast.json')['families']
    family = dict(bodies=[body for group in groups for body in group['bodies'] if body['symbol'] in ADMITTED])
    require({body['symbol'] for body in family['bodies']} == ADMITTED, 'Incomplete Graphics group')
    native, index, manifest, pins = v.s.base.p.inputs()
    frozen = read(forms.FROZEN)
    require(pins['binary_sha256'] == frozen['pins']['binary_sha256'], 'Native image changed')
    built, entries, _, _ = prepare(home, manifest, frozen['sources'], fresh)
    text = (home/v.UNIT/'build'/(v.ENTRY+'.map')).read_text()
    bounds=v.code_symbols(text,built,'Graphics',allow_methods=True)
    mapped, idr = symbols(entries)
    images = built, native
    pairs, evidence = boundary_evidence(family, images, entries, mapped, idr, frozen)
    for ca, (va, why) in extra(dict(family, rank=0), images, mapped, idr, index).items():
        require(pairs.get(ca, va) == va, 'Conflicting existing witness')
        pairs[ca], evidence[ca] = va, why
    for ca, va, why in graphics_storage(images, mapped, idr):
        require(pairs.get(ca, va) == va, 'Conflicting Graphics storage witness')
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
    for path in (prior, HERE / 'verify.py', HERE / 'forecast.json'):
        pins[path.relative_to(v.D).as_posix()] = digest(path)
    return pins


def admit(home, install):
    before = inventory()
    native, _, manifest, pins = v.s.base.p.inputs()
    result = recover(home, not install)
    require(not result['failures'], 'An unproved Graphics function remains')
    seed, = [x for x in manifest['pascal_layers'] if x.get('module') == v.MODULE]
    existing = [x for x in manifest['pascal_layers'] if x.get('module') == HERE.name]
    occupied = [(f['va'], f['va'] + f['size'])
                for x in [manifest['pascal'], *manifest['pascal_layers']]
                if x.get('module') != HERE.name for f in x['functions']]
    layer = deepcopy(seed)
    layer.update(module=HERE.name, claim='Graphics format registries and palette handle lifetime.', functions=[])
    for row in result['functions']:
        va, size = row['va'], row['size']
        require(not any(a < va + size and va < b for a, b in occupied), 'Overlapping installed owner')
        occupied.append((va, va + size))
        layer['functions'].append(dict(
            unit='Graphics', name=row['name'], map_symbol=row['symbol'], va=va, size=size,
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
    home = (args.probe or args.install or ROOT / '.local' / ('gfx-' + uuid4().hex[:8])).resolve()
    home.relative_to((ROOT / '.local').resolve())
    if args.probe is None:
        admit(home, args.install is not None)
        return
    result = recover(home, not args.reuse)
    save(home / ('proof-' + uuid4().hex[:8] + '.json'), result)
    if not result['functions']:
        raise ValueError('No proved Graphics bodies')


if __name__ == '__main__':
    main()
