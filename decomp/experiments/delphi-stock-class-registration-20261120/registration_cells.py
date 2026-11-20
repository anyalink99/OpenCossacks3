"""Independently bind the typed Classes registry and persistent class reference."""
from pathlib import Path

from address_link import relocation_types
from trial import require, v

SOURCE = v.D/'recovered/pascal-fast-rtl-123/Classes.pas'
INPUTS = (Path(__file__).resolve(), SOURCE, Path(v.scene.__file__),
          v.D/'reference/delphi_metadata.json')


def registration_cells(compiled, native, mapped, idr, map_text):
    text = SOURCE.read_text(encoding='latin1')
    declaration = 'RegGroups := TRegGroups.Create;'
    require(text.count(declaration)==1, 'Different Classes registry lifecycle')
    line = text.count('\n', 0, text.index(declaration)) + 1
    images = compiled, native
    entries = (0x41311D, 0x42F701)
    require(any(entries[0]-13 <= address <= entries[0]+4 and abs(number-line)<=1
                for address, number in v.scene.line_table(map_text, compiled, 'Classes')),
            'Registry constructor store is not attributed to the Classes initializer')
    require(idr['classes.initialization']=={0x42F6AC} and 0x42F6AC <= entries[1] < 0x42F750,
            'Different native Classes initializer ownership')
    constructors = (0x410214, 0x423BE4)
    cells = (0x415858, 0x8FFD1C)
    require(mapped[1,'classes.treggroups.create']=={constructors[0]}
            and idr['classes.treggroups.create']=={constructors[1]}
            and mapped[2,'classes.reggroups']=={cells[0]}, 'Different registry type or constructor')
    vmts = v.s.class_identity(compiled, native, 'TRegGroups')
    for pe, at, ctor, cell, vmt in zip(images, entries, constructors, cells, vmts):
        refs = relocation_types(pe)
        call = v.image_bytes(pe, at-6, 5)
        rva = cell-pe.OPTIONAL_HEADER.ImageBase
        section = pe.get_section_by_rva(rva)
        offset = rva-section.VirtualAddress
        require(section.Characteristics & 0x80000000 and not section.Characteristics & 0x20000000
                and offset+4 <= section.Misc_VirtualSize
                and (offset >= section.SizeOfRawData or v.image_bytes(pe,cell,4)==bytes(4)),
                'Registry cell lacks zero-initialized writable storage')
        require(v.image_bytes(pe, at-13, 3)==b'\xb2\x01\xa1'
                and v.s.ptr(pe, at-10)==vmt-76 and refs.get(at-10)==3
                and v.s.ptr(pe, vmt-76)==vmt and refs.get(vmt-76)==3
                and call[0]==0xE8 and at-1+int.from_bytes(call[1:],'little',signed=True)==ctor
                and v.image_bytes(pe,at-1,1)==b'\xa3' and refs.get(at)==3
                and v.s.ptr(pe,at)==cell,
                'Registry pointer has a different typed initialization')
    yield *cells, dict(kind='Named Classes RegGroups initialized by typed constructor',
                       native_writer=entries[1], width=4)

    base = (0x40F820, 0x422484)
    witness = v.scene.class_cell(compiled, base[0], native, base[1])
    require(witness and witness['compiled_class']['name']=='TPersistent'
            and witness['native_class']['name']=='TPersistent'
            and witness['compiled_class']['instance_size']==witness['native_class']['instance_size'],
            'Ancestor walk terminates at a different class')
    yield *base, dict(kind='Paired relocated TPersistent class root', proof=witness)
