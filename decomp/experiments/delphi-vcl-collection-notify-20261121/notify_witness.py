"""Bind the ComboBoxEx notification using its native collection class."""
from pathlib import Path
from address_link import image_bytes, prove_body
from runtime_slots import slot

HERE = Path(__file__).resolve().parent
CLASSES = HERE.parents[1]/'reference/delphi7/Source/Rtl/Common/Classes.pas'
RETAINED = (CLASSES,)


def facts(v,c,n,mapped,native_by_name,source,classes,abi,class_chain,paired_fields,accepted,require,imports):
    images = c,n

    def named(label, va):
        ca, = mapped[1,label.casefold()]
        require(native_by_name[label.casefold()] == {va}, 'Different native '+label)
        return ca,va

    def vmts(name):
        cv, = v.s.base.meta.vmts(c,name)
        row, = classes[name.casefold()]
        pair = cv,row['vmt']
        return pair,abi(*pair),row

    notify = named('ComCtrls.TComboExItems.Notify',0x45F4B8)
    owners = {}
    vmt,instance,_ = vmts('TComboExItems')
    require(tuple(slot(pe,k+20) for pe,k in zip(images,vmt)) == notify,
            'Different collection notification VMT slot')
    src = source['comctrls'].split('procedure TComboExItems.Notify(',1)[1].split(
            'procedure TComboExItems.SetItem',1)[0]
    require('cnExtracting:' in src and 'cnExtracting, cnDeleting:' not in src
            and 'TCollectionNotification = (cnAdded, cnExtracting, cnDeleting);'
                in CLASSES.read_text(encoding='latin1'), 'Different source collection notification ordinal')
    require(all(image_bytes(pe,k+6,9)==bytes.fromhex('80e90172047430eb5c')
                for pe,k in zip(images,notify)), 'Different native action dispatch')
    item,layout,row = vmts('TComboExItem')
    props = {p['name']:p['get'] for p in row['properties']}
    for name,offset in (('SelectedImageIndex',28),('OverlayImageIndex',32),('Indent',36)):
        require(props[name]==dict(kind='Field',value=offset), 'Different ComboBoxEx item property '+name)
    owners[notify[1]] = dict(kind='paired_collection_notification_slot',map_symbol='ComCtrls.TComboExItems.Notify',
        instance=instance,vmt_slot=20,item_layout=layout,notification_ordinals=[0,1,2])
    callee, = mapped[1,'classes.tcollection.owner']
    delegate = callee,0x42610C
    dynamic = named('System.@CallDynaInst',0x40477C)
    require(native_by_name['classes.getultimateowner']=={delegate[1]}
            and 'function TCollection.Owner: TPersistent;\nbegin\n  Result := GetOwner;'
                in CLASSES.read_text(encoding='latin1'), 'Different collection owner delegate')
    left,right = (image_bytes(pe,k,12) for pe,k in zip(images,delegate))
    require(left[-1]==right[-1]==0xC3, 'Missing complete collection owner return')
    proof=prove_body(left,delegate[0],c,right,delegate[1],n,{dynamic[0]:dynamic[1]})
    require(len(proof)==1,'Different exact RTL dynamic dispatch')
    peers = {delegate:dict(kind='paired_complete_collection_owner_delegate',patches=proof)}
    return peers,owners