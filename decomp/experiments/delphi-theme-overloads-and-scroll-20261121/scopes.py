"""Bind the typed TrackBar overload and the retained scroll hint routine."""
import json
import re

from runtime_slots import call
from graph_link import bounded_body


def extra(v,helper,c,native,mapped,idr,rows):
    owner={}
    bindings={}
    exp=v.D/'experiments'
    previous=v.load('_exact_retained_scroll_helper',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    selected={r['va']:r for r in rows}
    images=c,native

    if 0x461154 in selected:
        row=selected[0x461154]
        pair=(row['compiled_va'],row['va'])
        a,=mapped[1,'comctrls.ttrackbar.cnnotify']
        parent=(a,0x453b38)
        message=v.load('_paired_trackbar_dispatch_message',
                        exp/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py')
        cv,nv=v.s.class_identity(c,native,'TTrackBar')
        meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
        helper.require(meta['input_sha256']==v.sha(native.__data__),'Different native DMT source image')
        scope,=(q for q in meta['classes'] if q['name']=='TTrackBar' and q['vmt']==nv)
        old=message.messages(v,native,nv)
        new=message.messages(v,c,cv)
        selector=-17330
        helper.require(old[selector]==parent[1] and new[selector]==parent[0]
                       and v.s.ptr(c,cv-40)==scope['size']==576
                       and any(q['index']==selector and q['address']==parent[1] for q in scope['dynamic_methods']),
                       'Different TrackBar CN_NOTIFY receiver')
        source=(v.D/'recovered/pascal-vcl-142/ComCtrls.pas').read_text(encoding='latin1')
        body=source.split('procedure TTrackBar.CNNotify(var Message: TWMNotify);',1)[1].split('\nprocedure ',1)[0]
        theme=(v.D/'recovered/pascal-vcl-142/Themes.pas').read_text(encoding='latin1')
        names=re.search(r'TThemedTrackBar\s*=\s*\(([^)]+)\)',theme,re.S)[1]
        members=re.sub(r'\{[^}]*\}|//[^\n]*','',names).split(',')
        values=[item.strip() for item in members]
        helper.require(body.count('ThemeServices.GetElementDetails(ttbThumbTics)')==1
                       and values.index('ttbThumbTics')==0x22,
                       'Different full TrackBar enum argument')
        cs,=mapped[1,'themes.themeservices']
        ns,=idr['themes.themeservices']
        for im,base,off,target,service in zip(images,parent,(381,387),pair,(cs,ns)):
            helper.require(call(im,base+off)==target and call(im,base+off-11)==service
                           and v.image_bytes(im,base+off-6,6)==bytes.fromhex('8d4c2414b222')
                           and v.image_bytes(im,base+off+5,4)==bytes.fromhex('8d442414'),
                           'Different paired enum input and details output ABI')
        owner[row['va']]=dict(kind='paired_trackbar_message_and_overload_argument',parent=parent[1],
                              native_operand=388,compiled_operand=382,selector=selector,class_vmt=[cv,nv],
                              argument_type='TThemedTrackBar',enum_ordinal=0x22,symbol=row['label'])
    if 0x8b29f8 in selected:
        row=selected[0x8b29f8]
        ca,=mapped[1,'synedit.getscrollhint']
        va=0x8b29c8
        helper.require(idr['synedit.tcustomsynedit.wmvscroll']=={row['va']},'Different native scroll dispatch owner')
        source=(v.D/'recovered/pascal-synedit79/upstream/SynEdit.pas').read_text(encoding='latin1')
        start=source.index('function GetScrollHint: THintWindow;')
        end=source.index('procedure TCustomSynEdit.WMUndo',start)
        helper.require('Result := ScrollHintWnd;' in source[start:end]
                       and 'ScrollHintWnd := HintWindowClass.Create(Application);' in source[start:end]
                       and 'ScrollHint := GetScrollHint;' in source and 'ShowWindow(GetScrollHint.Handle, SW_HIDE);' in source,
                       'Different parameterless THintWindow routine')
        for im,at,scope in zip(images,(ca,va),(row['compiled_va'],row['va'])):
            body,_=bounded_body(im,at,at+40,profile='recovery')
            helper.require(len(body)==40 and all(call(im,scope+off-1)==at for off in (374,1027)),
                           'Different exact scroll hint call site or return extent')
        previous.paired_fields(v,c,native,ca,va,40)
        bindings[ca,va]=dict(kind='paired_retained_scroll_hint_return_value',symbol='GetScrollHint: THintWindow',
                              caller=row['va'],operand_sites=[374,1027],size=40)
    return owner,bindings
