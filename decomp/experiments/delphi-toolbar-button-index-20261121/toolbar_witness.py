"""Recheck the toolbar and control fields used by ButtonIndex."""
from pathlib import Path
from address_link import image_bytes
from runtime_slots import slot

CLASSES=Path(__file__).resolve().parents[2]/'reference/delphi7/Source/Rtl/Common/Classes.pas'
RETAINED=(CLASSES,)


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,accepted,require,imports):
    images=c,n

    def class_witness(name):
        cv,=v.s.base.meta.vmts(c,name)
        row,=classes[name.casefold()]
        nv=row['vmt']
        return (cv,nv),abi(cv,nv),row

    toolbar,toolbar_abi,_=class_witness('TToolBar')
    control,control_abi,control_row=class_witness('TControl')
    button,button_abi,button_row=class_witness('TToolButton')
    list_vmt,list_abi,list_row=class_witness('TList')
    for row,props in ((control_row,{'Left':64,'Top':68}),(button_row,{'Wrap':380})):
        values={p['name']:p['get'] for p in row['properties']}
        require(all(values[name]==dict(kind='Field',value=offset) for name,offset in props.items()),
                'Different stable component property layout')
    list_source=CLASSES.read_text(encoding='latin1').split('TList = class(TObject)',1)[1].split('end;',1)[0]
    require('FList: PPointerList;\n    FCount: Integer;' in list_source
            and 'Count: Integer read FCount' in list_source and list_row['size']==16,
            'Different Delphi list count declaration')
    ca,=mapped[1,'comctrls.ttoolbar.buttonindex']
    va=0x45C560
    require(native_by_name['comctrls.ttoolbar.buttonindex']=={va},'Different native toolbar entry')
    src=source['comctrls']
    require('FButtons: TList;' in src and
            'Dist := Abs(ATop - TControl(Pointer(Control)).Top);' in src and
            'Control is TToolButton' in src,'Different typed toolbar traversal')
    operands=paired_fields(v,c,n,ca,va,325)
    left,right=operands[106]
    cells=left.target,right.target
    require(all(slot(pe,x)==vm for pe,x,vm in zip(images,cells,button)),
            'Different TToolButton class reference')
    for image,entry in zip(images,(ca,va)):
        data=image_bytes(image,entry,325)
        require(data.count(bytes.fromhex('8b8618020000')) >= 2
                and bytes.fromhex('8b4008') in data,
                'Different native toolbar list field')
    owner=dict(kind='named_toolbar_method_and_typed_control_fields',compiled=ca,native=va,
               toolbar=toolbar_abi,control=control_abi,button=button_abi,buttons=list_abi,
               buttons_field=0x218)
    peers={cells:dict(kind='paired_TToolButton_class_cell',vmts=button)}
    return peers,{va:owner}
