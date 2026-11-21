"""Validate paired Delphi drag state through TObject lifecycle overrides."""
import json

from runtime_slots import call, slot


def facts(v, helper, c, n, mapped, rows, sources):
    if not any(row['va'] in (0x4890E8, 0x4890F8) for row in rows):
        return {}, {}
    require = helper.require
    controls = sources['controls'].read_text(encoding='latin1')
    system = v.D/'reference/delphi7/Source/Rtl/Sys'
    rtl = (system/'System.pas').read_text(encoding='latin1')
    require('DragSave: TDragObject;' in controls,
            'Different typed VCL drag state')
    data, owners = {}, {}
    cv, nv = v.s.class_identity(c,n,'TDragObject')
    metadata = json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    klass, = [x for x in metadata['classes'] if x['name']=='TDragObject' and x['vmt']==nv]
    require(klass['parent_name']=='TObject' and v.s.ptr(c,cv-40)==klass['size']==52,
            'Different native TDragObject hierarchy or instance size')
    ct, nt = v.s.class_identity(c,n,'TObject')
    transitions = (
        ('BeforeDestruction',-24,0x4890E8),
        ('AfterConstruction',-28,0x4890F8),
    )
    storage=[]
    for method,offset,va in transitions:
        require(f'vmt{method} = {offset}' in rtl
                and f'procedure TDragObject.{method};' in controls
                and f'inherited {method};\n  DragSave := nil;' in controls,
                'Different drag lifecycle Pascal method or VMT offset')
        label='controls.tdragobject.'+method.lower()
        ca,=mapped[1,label]
        require(slot(c,cv+offset)==ca and slot(n,nv+offset)==va, 'Different typed VMT owner')
        owner=dict(kind='paired_tobject_lifecycle_override',symbol=label,slot=offset,
                   compiled_vmt=cv,native_vmt=nv,compiled_entry=ca,entry=va)
        owners[va]=owner
        a,b=slot(c,ct+offset),slot(n,nt+offset)
        require(mapped[1,'system.tobject.'+method.lower()]=={a}, 'Different base lifecycle routine')
        data[a,b]=dict(kind='paired_tobject_base_lifecycle_call',symbol=method,slot=offset,
                       compiled_vmt=ct,native_vmt=nt)
        cells=[]
        for im,entry,base in ((c,ca,a),(n,va,b)):
            require(call(im,entry)==base and v.image_bytes(im,entry+5,3)==bytes.fromhex('33c0a3')
                    and v.image_bytes(im,entry+12,1)==b'\xc3',
                    'Different drag lifecycle assignment')
            cell=slot(im,entry+8)
            section=im.get_section_by_rva(cell-im.OPTIONAL_HEADER.ImageBase)
            require(section and section.Characteristics&0x80000000 and not section.Characteristics&0x20000000,
                    'Different drag state storage section')
            cells.append(cell)
        storage.append(tuple(cells))
    require(storage[0]==storage[1] and mapped[2,'controls.dragsave']=={storage[0][0]},
            'Different shared drag state storage cell')
    data[storage[0]]=dict(kind='paired_drag_object_state_from_typed_vmt',symbol='Controls.DragSave',
                          vmt=[cv,nv],methods=list(owners.values()),store_operand=8,width=4)
    return data,owners
