"""Recheck the dynamic editor drag method and two typed undo receivers."""
from bisect import bisect_right
import json

from address_link import address_fields, closed_cfg
from runtime_slots import call, slot


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require=helper.require
    previous=v.load('_paired_installed_delphi_calls',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    dmt=v.load('_paired_delphi_dynamic_methods',exp/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py')
    extents=v.load('_paired_drag_finally_extents',exp/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py')
    mapped,_=helper.symbols(entries)
    handler,=mapped[1,'system.@handlefinally']
    starts=sorted({x for vals in idr.values() for x in vals}|{int(va) for va in index['ranges']})
    accepted={q['va']:q for q in ledger['functions']}
    installed={q['va']:q for l in [manifest['pascal'],*manifest['pascal_layers']] for q in l['functions']}
    project=v.D/'recovered/pascal-synedit79/upstream'
    syn=(project/'SynEdit.pas').read_text(encoding='latin1')
    buffer=(project/'SynEditTextBuffer.pas').read_text(encoding='latin1')
    images=compiled,native

    def at(label):
        addr,=mapped[1,label.casefold()]
        return addr

    def bind(ca,va,evidence):
        known[ca][va].append(evidence)

    def exact(va):
        q=installed[va]
        label=q['map_symbol']
        ca=at(label)
        size=q['size']
        require(accepted[va]['ranges']==[[va,va+size]]
                and q['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                'Different installed edit method identity')
        fields=previous.paired_fields(v,compiled,native,ca,va,size)
        return ca,label,fields

    vc,vn=v.s.class_identity(compiled,native,'TCustomSynEdit')
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    require(meta['input_sha256']==v.sha(native.__data__), 'Different DMT metadata image')
    owner,=(q for q in meta['classes'] if q['vmt']==vn and q['name']=='TCustomSynEdit')
    cm,nm=dmt.messages(v,compiled,vc),dmt.messages(v,native,vn)
    drag='SynEdit.TCustomSynEdit.DragDrop'
    ca,va=at(drag),0x8B4E60
    require(cm.keys()==nm.keys() and nm=={x['index']:x['address'] for x in owner['dynamic_methods']}
            and cm[-53]==ca and nm[-53]==va and
            'procedure TCustomSynEdit.DragDrop(Source: TObject; X, Y: Integer);' in syn,
            'Different complete Delphi drag dispatch')
    evidence=dict(kind='paired_d7_dynamic_drag_selector',symbol=drag,width=4,selector=-53,vmt=(vc,vn))
    owners={va:(ca,evidence)}
    bind(ca,va,evidence)
    bound=v.code_symbols(text,compiled,'SynEdit',allow_methods=True)[ca]['upper_bound']
    code,_=extents.bounded(compiled,ca,bound,handler)
    raw,_=extents.bounded(native,va,starts[bisect_right(starts,va)],batch.FINALLY)
    require(len(raw)==len(code),'Different drag body extent')
    fields=previous.paired_fields(v,compiled,native,ca,va,len(raw))
    cells=(vc-76,vn-76)
    require(tuple(f.target for f in fields[68])==cells
            and all(slot(pe,cell)==vmt for pe,cell,vmt in zip(images,cells,(vc,vn)))
            and 'Source is TCustomSynEdit' in syn, 'Different type test on source of drag')
    bind(*cells,dict(kind='paired_drag_source_type',symbol='TCustomSynEdit',width=4))
    label='SynEdit.TCustomSynEdit.UnlockUndo'
    ua,uv=at(label),0x8B8870
    require(tuple(f.target for f in fields[582])==(ua,uv)
            and all(call(pe,root+581)==dest for pe,root,dest in zip(images,(ca,va),(ua,uv)))
            and 'UnlockUndo;' in syn, 'Different finally undo restoration call')
    evidence=dict(kind='paired_drag_undo_cleanup_call',symbol=label,width=4,parent=va,operand=582)
    owners[uv]=ua,evidence
    bind(ua,uv,evidence)
    f=previous.paired_fields(v,compiled,native,ua,uv,26)
    label='SynEditTextBuffer.TSynEditUndoList.Unlock'
    pair=at(label),0x8A6C8C
    require(all(tuple(q.target for q in f[i])==pair for i in (10,21))
            and accepted[pair[1]]['ranges']==[[pair[1],pair[1]+10]]
            and 'procedure TSynEditUndoList.Unlock;' in buffer
            and 'Dec(fLockCount);' in buffer,'Different undo counter source call')
    left,right=(v.image_bytes(pe,addr,10) for pe,addr in zip(images,pair))
    require(left==right,'Different native undo counter implementation')
    for image,addr,body in zip(images,pair,(left,right)):
        ins=v.decode(body,addr)
        graph=address_fields(ins,addr,image)
        require(all(f.relative and addr<=f.target<addr+len(body) for f in graph),
                'Unexpected external undo counter address dependency')
        closed_cfg(ins,addr,graph)
    bind(*pair,dict(kind='exact_typed_undo_counter_leaf',symbol=label,width=4,size=10))

    label='SynEditTextBuffer.TSynEditUndoList.AddChange'
    _,_,old=exact(0x8B16C0)
    pair=at(label),0x8A6A38
    require(tuple(q.target for q in old[339])==pair and 'fUndoList.AddChange(' in syn,
            'Different established undo AddChange dependency')
    bind(*pair,dict(kind='accepted_editor_undo_callsite',symbol=label,width=4,parent=0x8B16C0,operand=339))
    for a,b in fields.values():
        rec=installed.get(b.target)
        if not a.relative or b.target not in accepted or not rec or not rec.get('map_symbol'):
            continue
        symbol=rec['map_symbol']
        if mapped[1,symbol.casefold()]!={a.target}:
            continue
        _,label,_=exact(b.target)
        bind(a.target,b.target,dict(kind='paired_installed_drag_dependency',symbol=label,width=4,
                                    native_sha256=rec['baseline_sha256']))
    return owners
