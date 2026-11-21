"""Pair actual editor slots and the three retained caret callees."""
import json
from address_link import address_fields, image_bytes
from runtime_slots import slot

def recover(v,helper,ledger,manifest,c,n,mapped,idr,slug):
    known={}
    owners={}
    if slug=='pascal-synedit79':
        metadata=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
        cv,nv=v.s.class_identity(c,n,'TCustomSynEdit')
        matched,=(q for q in metadata['classes'] if q['name']=='TCustomSynEdit' and q['vmt']==nv)
        helper.require(v.s.ptr(c,cv-40)==v.s.ptr(n,nv-40)==matched['size'],'Different editor instance size')
        for va,tail in ((0x8B0864,'SetCaretXYEx'),(0x8BAD20,'InvalidateRect')):
            label='SynEdit.TCustomSynEdit.'+tail
            ca,=mapped[1,label.casefold()]
            index,=(q['offset'] for q in matched['virtual_methods'] if q['address']==va)
            helper.require(slot(c,cv+index)==ca and slot(n,nv+index)==va,'Different paired editor slot')
            owners[va]=(ca,dict(kind='paired_editor_vmt_slot',symbol=label,offset=index))
        selected={
            0x8BB6F4:'SynEdit.TCustomSynEdit.InvalidateLine',
            0x8B5574:'SynEdit.TCustomSynEdit.EnsureCursorPosVisible',
            0x8ABEB0:'SynEdit.TCustomSynEdit.DecPaintLock',
        }
        previous={q['va']:q for q in ledger['functions']}
        installed={q['va']:q for layer in [manifest['pascal'],*manifest['pascal_layers']] for q in layer['functions']}
        def shape(pe,at,size):
            code=image_bytes(pe,at,size)
            fields=address_fields(v.decode(code,at),at,pe)
            out=bytearray(code)
            for f in fields:
                if not f.relative or not at<=f.target<at+size:
                    out[f.offset:f.offset+f.width]=bytes(f.width)
            return bytes(out)
        for va,label in selected.items():
            row=installed[va]
            size=row['size']
            ca,=mapped[1,label.casefold()]
            digest=v.sha(image_bytes(n,va,size))
            helper.require(row['map_symbol']==label and digest==row['baseline_sha256']
                           and previous[va]['ranges']==[[va,va+size]]
                           and shape(c,ca,size)==shape(n,va,size),'Different accepted caret callee '+label)
            known[ca,va]=dict(kind='accepted_editor_caret_alias',symbol=label,width=4,native_sha256=digest)
    return known,owners
