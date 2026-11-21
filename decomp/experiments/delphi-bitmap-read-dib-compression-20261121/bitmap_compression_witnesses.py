"""Identify the bitmap device-only storage and the complete palette-stride array."""
from address_link import image_bytes, relocation_types
from runtime_slots import slot


def recover(v, helper, c, n, mapped, idr, source, row):
    require=helper.require
    require('DDBsOnly: Boolean = False;' in source and 'if DDBsOnly then HandleType := bmDDB;' in source
            and 'DIBPalSizes: array [Boolean] of Byte = (sizeof(TRGBQuad), sizeof(TRGBTriple));' in source,
            'Different bitmap memory and palette declarations')
    constructors=(next(iter(mapped[1,'graphics.tbitmap.create'])),next(iter(idr['graphics.tbitmap.create'])))
    setters=(next(iter(mapped[1,'graphics.tbitmap.sethandletype'])),next(iter(idr['graphics.tbitmap.sethandletype'])))
    vmts=v.s.class_identity(c,n,'TBitmap')
    require(constructors[1]==0x437030 and setters[1]==0x438414,'Different native Graphics named roots')
    images=c,n
    read_roots=row['compiled_va'],row['va']
    stores=[]
    arrays=[]
    for pe, ctor, table, setter, read in zip(images,constructors,vmts,setters,read_roots):
        live=slot(pe,ctor+61)
        rel=relocation_types(pe)
        state=pe.get_section_by_rva(live-pe.OPTIONAL_HEADER.ImageBase)
        require(rel.get(ctor+61)==rel.get(read+665)==3 and
                slot(pe,read+665)==live and state.Characteristics&0x80000000 and
                image_bytes(pe,live,1)==b'\0' and image_bytes(pe,ctor+59,2)==b'\x80\x3d' and
                image_bytes(pe,ctor+65,12)==bytes.fromhex('007409b2018bc78b08ff516c') and
                slot(pe,table+0x6c)==setter,'Different guarded bmDDB construction call and typed Boolean storage')
        base=slot(pe,read+521)
        require(rel.get(read+521)==rel.get(read+546)==3 and slot(pe,read+546)==base
                and image_bytes(pe,base,2)==b'\x04\x03' and not any(at in rel for at in range(base,base+2)),
                'Different complete Windows and OS/2 palette stride data')
        stores.append(live)
        arrays.append(base)
    require(mapped[2,'graphics.ddbsonly']=={stores[0]} and mapped[2,'graphics.dibpalsizes']=={arrays[0]},
            'Different typed Graphics MAP global and constant names')
    return {
        tuple(stores):dict(kind='paired_TBitmap_constructor_device_only_Boolean',size=1,
                          constructors=constructors,setters=setters,vmt_slot=0x6c,vmts=vmts,
                          operand=61,reading_operand=665),
        tuple(arrays):dict(kind='complete_Windows_DIB_palette_stride_array',values=[4,3],element_width=1,
                          consumers=[521,546]),
    }
