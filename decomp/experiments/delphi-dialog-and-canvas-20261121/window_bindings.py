"""Independent address witnesses for retained dialog and Graphics data."""
import re
import struct
from collections import defaultdict
from address_link import address_fields, image_bytes, relocation_types, resource_string_identity
from graph_link import bounded_body
from runtime_slots import slot

def recover(v,helper,batch,exp,index,ledger,c,n,entries,txt,idr):
    require=helper.require
    names={e['symbol']:e['address'] for e in entries}
    mapped,_=helper.symbols(entries)
    names={e['symbol']:e['address'] for e in entries if len(mapped[e['segment'],e['symbol'].casefold()])==1}
    root=exp.parent.parent
    source=v.D/'recovered/pascal-vcl-142'
    graphics=(source/'Graphics.pas').read_text(encoding='latin1')
    dialogs=(source/'Dialogs.pas').read_text(encoding='latin1')
    scene=helper.source_check.vcl.scene
    cr,nr=relocation_types(c),relocation_types(n)
    output={}
    original=v.load('_window_graphics_original',exp/'official-vcl-142/build.py')
    cells,reports=original.objects.pin(c,n,names,index,original.s)
    for report in reports:
        if report['symbol'] in ('Forms.Application','Forms.Screen'):
            for a in report['compiled_cells']:
                output[a,cells[a]]=dict(kind='initialized_vcl_object',symbol=report['symbol'],width=4)
    import json
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    for cls in ('TBitmap','TMessageForm','TImage','TForm','TLabel','TEdit','TButton'):
        a,b=original.s.class_identity(c,n,cls)
        pc,pn=scene.class_identity(c,a),scene.class_identity(n,b)
        require(pc and pn and pc['name']==pn['name']==cls and pc['instance_size']==pn['instance_size'],
                'Different class layout for '+cls)
        records=[q for q in meta['classes'] if q['name']==cls and q['vmt']==b and q['size']==pn['instance_size']]
        require(len(records)==1 and cr.get(a-76)==nr.get(b-76)==3 and slot(c,a-76)==a and slot(n,b-76)==b,
                'Different native VMT ownership for '+cls)
        output[a-76,b-76]=dict(kind='typed_vmt_self_pointer',symbol=cls,width=4)

    other=exp/'controls-paired-20261119'
    import sys
    before=list(sys.path)
    sys.path.insert(0,str(other))
    try:
        resource=v.load('_stock_resource_loader',exp/'vcl-listbox-text-20261119/listbox.py')
        a,b,report=resource.loader(c,n,mapped,idr,index)
    finally:
        sys.path[:]=before
    output[a,b]=dict(kind='resource_loader_abi',symbol='System.LoadResString',width=4,
                     abi=report['normalized_sha256'])
    rpath=exp/'classes-geometry-20261118/proof.json'
    rdoc=json.loads(rpath.read_bytes())
    b=0x4236A8
    owner,=(q for q in rdoc['functions'] if q['va']==b)
    expected=owner.get('native_sha256',owner.get('baseline_sha256'))
    require(any(q['va']==b and q['ranges']==[[b,b+owner['size']]]
                and rpath.relative_to(root).as_posix() in q['proof_sources'] for q in ledger['functions']),
            'Rectangle helper ledger owner changed')
    raw=image_bytes(n,b,owner['size'])
    require(v.sha(raw)==expected,'Rectangle helper native code changed')
    compiled_leaf,=mapped[1,'types.rect']
    native_leaf=0x407E40
    leaf=bytes.fromhex('558bec538b5d0889038953048b450c89430c894b085b5dc20800')
    require(index['ranges'][str(native_leaf)]['chunks']==[dict(start=native_leaf,end=native_leaf+len(leaf))]
            and image_bytes(c,compiled_leaf,len(leaf))==image_bytes(n,native_leaf,len(leaf))==leaf,
            'Typed four-coordinate leaf contract changed')
    found=[]
    for a in mapped[1,'classes.rect']:
        try:
            code,_=bounded_body(c,a,a+owner['size'],profile='recovery')
            proof=v.prove_body(code,a,c,raw,b,n,{compiled_leaf:native_leaf})
        except ValueError:
            continue
        row=dict(va=b,compiled_va=a,size=len(code),compiled_sha256=v.sha(code),native_sha256=v.sha(raw),patches=proof,
                 profile='ordinary',instruction_sizes=[i.size for i in v.decode(code,a)],compiled_finally_handlers=[])
        require(v.replay_link(code,a,c,b,v.proof(row))==raw,'Rectangle helper replay differs')
        found.append(a)
    require(len(found)==1,'Integer-edge Classes.Rect MAP entry differs')
    output[found[0],b]=dict(kind='replayed_accepted_integer_rect',symbol='Classes.Rect',width=4)
    b=0x43A1F4
    code,ng=bounded_body(n,b,b+8,profile='recovery')
    require(b in idr['math.max'] and code==bytes.fromhex('3bd07c028bc2c3'),
            'Native integer Max signed EAX/EDX contract changed')
    good=[a for a in mapped[1,'math.max'] if image_bytes(c,a,len(code))==code]
    require(len(good)==1,'Integer Max MAP choice differs')
    output[good[0],b]=dict(kind='full_integer_max_abi',symbol='Math.Max',width=4)

    def declaration(text,pattern):
        require(re.search(pattern,text,re.M|re.S) is not None,'Different typed table declaration: '+pattern)
    def initial(image,at,width):
        s=image.get_section_by_rva(at-image.OPTIONAL_HEADER.ImageBase)
        off=at-image.OPTIONAL_HEADER.ImageBase-s.VirtualAddress
        require(not s.Characteristics&0x20000000 and 0<=off<=off+width<=s.Misc_VirtualSize,'Static table placement')
        actual=min(width,max(0,s.SizeOfRawData-off))
        return (image_bytes(image,at,actual) if actual else b'')+bytes(width-actual)
    def plain(symbol,native_at,expected):
        a=names[symbol]
        for im,t,r in ((c,a,cr),(n,native_at,nr)):
            require(initial(im,t,len(expected))==expected and not any(t<=i<t+len(expected) for i in r),
                    'Different full typed data for '+symbol)
        output[a,native_at]=dict(kind='typed_initialized_table',symbol=symbol,width=len(expected),initial=expected.hex())
    declaration(graphics,r'FillStyles\s*:\s*array\[TFillStyle\]\s*of Word\s*=\s*\(FLOODFILLSURFACE, FLOODFILLBORDER\);')
    plain('Graphics.FillStyles',0x8F34A0,struct.pack('<2H',1,0))
    declaration(dialogs,r'IconIDs:\s*array\[TMsgDlgType\] of PChar = \(IDI_EXCLAMATION, IDI_HAND,\s*IDI_ASTERISK, IDI_QUESTION, nil\);')
    plain('Dialogs.IconIDs',0x8F3604,struct.pack('<5I',0x7f03,0x7f01,0x7f04,0x7f02,0))
    declaration(dialogs,r'ModalResults:\s*array\[TMsgDlgBtn\] of Integer = \(\s*mrYes, mrNo, mrOk, mrCancel, mrAbort, mrRetry, mrIgnore, mrAll, mrNoToAll,\s*mrYesToAll, 0\);')
    plain('Dialogs.ModalResults',0x8F3670,struct.pack('<11I',6,7,1,2,3,4,5,8,9,10,0))

    button_names=['Yes','No','OK','Cancel','Abort','Retry','Ignore','All','NoToAll','YesToAll','Help']
    decl=r'ButtonNames:\s*array\[TMsgDlgBtn\] of string = \(\s*'+r',\s*'.join("'"+q+"'" for q in button_names)+r'\);'
    declaration(dialogs,decl)
    a,b=names['Dialogs.ButtonNames'],0x8F3618
    for im,at,rel in ((c,a,cr),(n,b,nr)):
        for i,name in enumerate(button_names):
            site=at+4*i
            literal=slot(im,site)
            raw=name.encode('ascii')
            require(rel.get(site)==3 and image_bytes(im,literal-8,len(raw)+9)==struct.pack('<iI',-1,len(raw))+raw+b'\0',
                    'Different complete Delphi button name literal')
    output[a,b]=dict(kind='typed_ansi_string_array',symbol='Dialogs.ButtonNames',width=44,strings=button_names)
    decl=r'ButtonCaptions:\s*array\[TMsgDlgBtn\] of Pointer = \(\s*'+r',\s*'.join('@SMsgDlg'+q for q in button_names)+r'\);'
    declaration(dialogs,decl)
    a,b=names['Dialogs.ButtonCaptions'],0x8F3644
    modules=names['SysInit.HInstance'],0x8FD668
    caption_texts=[]
    for i in range(len(button_names)):
        ca,va=a+4*i,b+4*i
        cp,np=slot(c,ca),slot(n,va)
        require(cr.get(ca)==nr.get(va)==cr.get(cp)==nr.get(np)==3,'Different button caption relocation')
        cmod,ct=resource_string_identity(c,cp)
        nmod,nt=resource_string_identity(n,np)
        require((cmod,nmod)==modules and ct==nt and ct,'Different localized dialog caption')
        caption_texts.append(ct)
    output[a,b]=dict(kind='complete_dialog_resource_array',symbol='Dialogs.ButtonCaptions',width=44,captions=caption_texts)

    dialog_symbol='Dialogs.CreateMessageDialog'
    dialog_start=names[dialog_symbol],0x4404F4
    require(idr[dialog_symbol.casefold()]=={dialog_start[1]},'Different native dialog owner')
    declaration(dialogs,r'ButtonWidths\s*:\s*array\[TMsgDlgBtn\]\s*of integer;')
    for source_use in ('if ButtonWidths[B] = 0 then','ButtonWidths[B] := Right - Left + 8',
                       'if ButtonWidths[B] > ButtonWidth then'):
        require(source_use in dialogs,'Different dialog width cache access')
    a,b=names['Dialogs.ButtonWidths'],0x8FFF40
    vectors=[]
    for im,start,at,rel in ((c,dialog_start[0],a,cr),(n,dialog_start[1],b,nr)):
        require(initial(im,at,44)==bytes(44) and not any(at<=i<at+44 for i in rel),
                'Dialog width cache requires eleven writable zero-initialized Integers')
        sec=im.get_section_by_rva(at-im.OPTIONAL_HEADER.ImageBase)
        require(sec.Characteristics&0x80000000,'Dialog width cache is outside writable data')
        body=image_bytes(im,start,1409)
        field,=(item for item in address_fields(v.decode(body,start),start,im) if item.target==at)
        require(field.offset==0xef and field.kind=='image_immediate' and rel.get(start+field.offset)==3
                and body[0xee]==0xbe and body[0x109:0x10c]==bytes.fromhex('833e00')
                and body[0x165:0x169]==bytes.fromhex('89068b06')
                and body[0x176:0x179]==bytes.fromhex('83c604'),
                'Dialog width cache requires the ESI load, store and Integer step')
        sites=[field.offset]
        refs=[pos for pos,kind in rel.items() if kind==3
              and im.get_section_by_rva(pos-im.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000
              and image_bytes(im,pos,4)==struct.pack('<I',at)]
        require(set(refs)=={start+offset for offset in sites},'Dialog width cache has a different exclusive owner')
        vectors.append(sites)
    require(vectors[0]==vectors[1],'Dialog width cache sites differ')
    output[a,b]=dict(kind='owned_dialog_width_cache',symbol='Dialogs.ButtonWidths',width=44,sites=vectors[0])
    for offset,va,string in ((0x33a,0x440A80,'Image'),(0x39e,0x440A90,'Message')):
        require("Name := '"+string+"';" in dialogs,'Dialog component name changed')
        values=[]
        for im,start,rel in ((c,dialog_start[0],cr),(n,dialog_start[1],nr)):
            field,=(q for q in address_fields(v.decode(image_bytes(im,start,1409),start),start,im) if q.offset==offset)
            raw=string.encode('ascii')
            require(field.kind=='image_immediate' and rel.get(start+offset)==3
                    and (start+1409+3)&~3<=field.target-8<((start+1409+3)&~3)+32
                    and image_bytes(im,field.target-8,len(raw)+9)==struct.pack('<iI',-1,len(raw))+raw+b'\0',
                    'Different procedure-local dialog component literal')
            values.append(field.target)
        require(values[1]==va,'Different native dialog component literal')
        output[values[0],va]=dict(kind='procedure_local_dialog_literal',symbol=dialog_symbol,width=len(string)+1,
                                  text=string,site=offset)

    # Read only complete adjacent constant tables associated with named callers.
    probes=[
        ('Graphics.TCanvas.BrushCopy',0x4322A8,694,0x3e,0x432560,9,
         'RequiredState([csHandleValid, csBrushValid]);',graphics),
        ('Graphics.TCanvas.BrushCopy',0x4322A8,694,0xec,0x432564,1,
         'Mask.Canvas.RequiredState([csHandleValid]);',graphics),
        ('Graphics.TCanvas.FloodFill',0x43270C,75,0x15,0x432758,9,
         'RequiredState([csHandleValid, csBrushValid]);',graphics),
    ]
    for symbol,va,size,offset,b,val,expr,src in probes:
        a=names[symbol]
        require(idr[symbol.casefold()]=={va} and expr in src,'Different Canvas set declaration or owner')
        for im,at,p,rel in ((c,a,None,cr),(n,va,b,nr)):
            body=image_bytes(im,at,size)
            f,=(z for z in address_fields(v.decode(body,at),at,im) if z.offset==offset)
            require(f.kind=='image_memory' and f.read_width==1 and rel.get(at+offset)==3
                    and (at+size+3)&~3<=f.target<((at+size+3)&~3)+8
                    and image_bytes(im,f.target,4)==struct.pack('<I',val) and f.target not in rel
                    and (p is None or f.target==p),'Different procedure-local Canvas state set')
            if im is c:ca=f.target
        output[ca,b]=dict(kind='procedure_local_canvas_set',symbol=symbol,width=4,value=val,site=offset)
    return output
