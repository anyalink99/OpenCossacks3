"""Confirm lexical owners of SynEdit callbacks and a retained Int64 call."""
from address_link import image_bytes
from runtime_slots import call


def recover(v,h,c,n,idl,mapped,sources,accepted,installed,rows):
    require=h.require
    result={}
    cases={q['va']:q for q in rows}
    if 0x8A2EBC in cases:
        q=cases[0x8A2EBC]
        ca,=mapped[1,'syneditmiscprocs.getbestconverttabsprocex']
        va=0x8A30D0
        base=installed[va]
        size=base['size']
        require(accepted[va]['ranges']==[[va,va+size]]
                and base['map_symbol']=='SynEditMiscProcs.GetBestConvertTabsProcEx'
                and base['baseline_sha256']==v.sha(image_bytes(n,va,size)),
                'Different accepted tab-conversion dispatcher')
        span=v.load('_tab_conversion_retained_dispatch_fields',
                    v.D/'experiments/delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
        a,b=span.paired_fields(v,c,n,ca,va,size)[9]
        src=sources['syneditmiscprocs'].read_text(encoding='latin1')
        require('if (TabWidth < 2) then Result := TConvertTabsProcEx(@ConvertTabs1Ex)' in src and
                (a.target,b.target)==(q['compiled_va'],q['va']) and a.kind==b.kind=='image_immediate',
                'Different relocation to the full typed tab callback')
        result[q['va']]=dict(kind='exact_accepted_typed_callback',parent=va,operand=9,
                             native_sha256=base['baseline_sha256'])

    if 0x8A8988 in cases:
        q=cases[0x8A8988]
        cn,=mapped[1,'synedit.tcustomsynedit.mousedown']
        nn,=idl['synedit.tcustomsynedit.mousedown']
        require(nn==0x8AD140,'Different native method with mouse-button arguments')
        code=bytes.fromhex('8a45ff50578b4508508bcb8bd68b8630030000')
        for pe,root,target in ((c,cn,q['compiled_va']),(n,nn,q['va'])):
            require(image_bytes(pe,root+128,len(code))==code and call(pe,root+147)==target,
                    'Different typed keyboard handler and mouse parameters')
        vmts=v.s.class_identity(c,n,'TCustomSynEdit')
        dispatch=v.load('_recover_delphi_dynamic_dispatch',
                        v.D/'experiments/delphi-vcl-drawing-and-window-finally-20261121/witnesses.py')
        offset=-43
        require(dispatch.messages(v,c,vmts[0]).get(offset)==cn
                and dispatch.messages(v,n,vmts[1]).get(offset)==nn,
                'Different inherited MouseDown dynamic dispatch index')
        src=sources['synedit'].read_text(encoding='latin1')
        require('fKbdHandler.ExecuteMouseDown(Self, Button, Shift, X, Y);' in src
                and 'fKbdHandler: TSynEditKbdHandler;' in src,'Different source receiver type')
        result[q['va']]=dict(kind='typed_dynamic_mouse_dispatch_site',compiled_parent=cn,
                             parent=nn,class_vmts=vmts,dynamic_index=offset,call_offset=147,self_field=0x330)

    if 0x4A6CD0 in cases:
        q=cases[0x4A6CD0]
        parent=0x8469D8
        old=installed[parent]
        size=old['size']
        require(accepted[parent]['ranges']==[[parent,parent+size]]
                and old['map_symbol']=='C3MachineIO.ReadValueText'
                and v.sha(image_bytes(n,parent,size))==old['baseline_sha256']
                and call(n,parent+70)==q['va']
                and any(p['offset']==71 and p['native_target']==q['va'] and p['relative']
                        and p['evidence']=='pinned_symbol_binding' for p in old['link_proof']['patches']),
                'Different retained MinInt64 call site')
        source=v.D/'recovered/pascal-save-state/C3MachineIO.pas'
        txt=source.read_text(encoding='latin1')
        require('function MinInt64(A,B:Int64):Int64;' in txt
                and 'MinInt64(N,Stream.Size-Stream.Position)' in txt
                and q['source']['declaration']=='function Min(const A, B: Int64): Int64;',
                'Different signed 64-bit comparison declaration')
        require(all(parent0<=f.target<parent0+q['size']
                    for parent0,fields in ((q['compiled_va'],q['compiled_fields_raw']),
                                           (q['va'],q['native_fields_raw'])) for f in fields),
                'The independent overload uses an unexpected external operand')
        result[q['va']]=dict(kind='retained_signed_Int64_minimum_call',parent=parent,operand=71,
                             native_sha256=old['baseline_sha256'],consumer='C3MachineIO.ReadValueText')
    return result
