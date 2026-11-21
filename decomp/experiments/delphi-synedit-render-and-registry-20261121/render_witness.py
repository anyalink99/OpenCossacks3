"""Local ABI and scope witnesses for linked SynEdit paint and registry closures."""
import struct
import json
import re
from address_link import address_fields, image_bytes, relocation_types
from runtime_slots import slot,call

RENDER_OWNERS={
    0x8A27F4:('TSynCustomHighlighter','SynEditHighlighter.TSynCustomHighlighter.LoadFromRegistry'),
    0x8A28CC:('TSynCustomHighlighter','SynEditHighlighter.TSynCustomHighlighter.SaveToRegistry'),
    0x8AD820:('TCustomSynEdit','SynEdit.TCustomSynEdit.DoOnGutterClick'),
    0x8AF904:('TCustomSynEdit','SynEdit.TCustomSynEdit.PaintTextLines'),
}
CALLERS=(
    (0x8BD108,'SynEdit.TSynEditMarkList.GetMarksForLine',0x8AD820,0x53,'Marks.GetMarksForLine(line, allmrk)'),
    (0x8A23A4,'SynEditHighlighter.TSynHighlighterAttributes.SaveToRegistry',0x8A28CC,0x80,
     'Attribute[i].SaveToRegistry(r)'),
    (0x8AF048,'SynEdit.PaintLines',0x8AF904,0x1dd,'    PaintLines;'),
    (0x8AEEC0,'SynEdit.AddHighlightToken',0x8AF048,1681,'AddHighlightToken(sToken, nTokenPos, nTokenLen'),
)

def recover(v,helper,exp,index,ledger,manifest,c,n,entries,txt,idr):
    require=helper.require
    m,_=helper.symbols(entries)
    rg=relocation_types(c),relocation_types(n)
    images=c,n
    result={}
    def at(label):
        address,=m[1,label.casefold()]
        return address
    def assertion(a,b,basis):
        require(result.setdefault((a,b),basis)==basis,'Inconsistent retained editor alias')
    def named(label,va):
        require(idr[label.casefold()]=={va},'Different native label '+label)
        return at(label),va

    accepted={q['va']:q for q in ledger['functions']}
    installed={q['va']:q for layer in [manifest['pascal'],*manifest['pascal_layers']] for q in layer['functions']}
    wanted={
        0x8ab4ec:'SynEdit.TCustomSynEdit.PixelsToRowColumn',
        0x8ae448:'SynEdit.colEditorBG',0x8ae4ac:'SynEdit.ComputeSelectionInfo',
        0x8acac4:'SynEdit.TCustomSynEdit.InvalidateGutter',
        0x8a226c:'SynEditHighlighter.TSynHighlighterAttributes.LoadFromRegistry',
        0x8a24a0:'SynEditHighlighter.TSynHighlighterAttributes.GetStyleFromInt',
        0x8a6070:'SynEditTextBuffer.TSynEditStringList.GetRange',
        0x8ae678:'SynEdit.SetDrawingColors',0x8ae71c:'SynEdit.PaintToken',
        0x8aea90:'SynEdit.PaintHighlightToken',0x8aee60:'SynEdit.TokenIsSpaces',
        0x8b8fc0:'SynEdit.TCustomSynEdit.MBCSGetSelRangeInLineWhenColumnSelectionMode',
    }
    def normalized(image,start,size):
        data=image_bytes(image,start,size)
        fields=address_fields(v.decode(data,start),start,image)
        masked=bytearray(data)
        for f in fields:
            if not f.relative or not start<=f.target<start+size:
                masked[f.offset:f.offset+f.width]=bytes(f.width)
        return bytes(masked)
    for va,label in wanted.items():
        record=installed[va]
        ca=at(label)
        size=record['size']
        digest=v.sha(image_bytes(n,va,size))
        require(record['map_symbol']==label and accepted[va]['ranges']==[[va,va+size]]
                and digest==record['baseline_sha256'] and normalized(c,ca,size)==normalized(n,va,size),
                'Different accepted Pascal alias '+label)
        assertion(ca,va,dict(kind='accepted_exact_editor_alias',symbol=label,width=4,size=size,native_sha256=digest))
    home=v.D/'recovered/pascal-synedit79/upstream'
    syn=(home/'SynEdit.pas').read_text(encoding='latin1')
    hl=(home/'SynEditHighlighter.pas').read_text(encoding='latin1')
    types=(home/'SynEditTypes.pas').read_text(encoding='latin1')
    from graph_link import bounded_body
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    owners={}
    for va,(cls,label) in RENDER_OWNERS.items():
        ca=at(label)
        cv,nv=v.s.class_identity(c,n,cls)
        info,=(q for q in meta['classes'] if q['name']==cls and q['vmt']==nv)
        offsets=[row['offset'] for row in info['virtual_methods'] if row['address']==va]
        require(len(offsets)==1 and v.s.ptr(c,cv-40)==v.s.ptr(n,nv-40)==info['size'],
                'Different owned editor instance layout')
        offset=offsets[0]
        require(slot(c,cv+offset)==ca and slot(n,nv+offset)==va,'Different editor entry VMT slot')
        owners[va]=(ca,dict(kind='replayed_editor_virtual_slot',class_name=cls,compiled_vmt=cv,native_vmt=nv,
                           offset=offset,symbol=label))
    for va,label,parent,site,source in CALLERS:
        aa=at(label)
        require(source in (hl if label.startswith('SynEditHighlighter.') else syn),'Different lexical Delphi call')
        for image,root,target in zip(images,(owners[parent][0],parent),(aa,va)):
            require(call(image,root+site-1)==target,'Different paired scoped call')
        basis=dict(kind='paired_scoped_editor_call',parent=parent,offset=site,symbol=label,width=4)
        assertion(aa,va,basis)
        owners[va]=(aa,basis)

    near=at('SynEdit.TSynEditMarkList.Get')
    base=0x8BD0F4
    target=named('Classes.TList.Get',0x424D50)
    require('Result := inherited Get(Index);' in syn or 'result := inherited Get(Index)' in syn,
            'Different mark-list getter source')
    for im,root,next_at in zip(images,(near,base),target):
        data,graph=bounded_body(im,root,root+18,profile='recovery')
        require(len(data)==18 and data[:10]==bytes.fromhex('53568bf28bd88bd68bc3')
                and call(im,root+10)==next_at and data[-3:]==bytes.fromhex('5e5bc3'),
                'Different typed inherited mark retrieval')
    parent=owners[0x8BD108][0],0x8BD108
    require(all(all(call(im,root+off)==item for off in (49,67))
                for im,root,item in zip(images,parent,(near,base))),
            'Different typed GetMarksForLine calls to its mark getter')
    assertion(near,base,dict(kind='paired_mark_list_getter',symbol='SynEdit.TSynEditMarkList.Get',width=4))
    owners[base]=(near,result[near,base])

    fam='Registry.TRegistry.Create'
    ca,=m[1,fam.casefold()]
    va=0x449EF8
    baseline=json.loads((exp/'delphi-wide-strings-and-math-20261121/proof.json').read_bytes())
    prev,=(q for q in baseline['functions'] if q['va']==va and q['symbol']==fam)
    size=prev['size']
    require(va in idr[fam.casefold()] and accepted[va]['ranges']==[[va,va+size]]
            and v.sha(image_bytes(n,va,size))==prev['native_sha256']
            and normalized(c,ca,size)==normalized(n,va,size),'Different default-access Registry constructor')
    assertion(ca,va,dict(kind='accepted_registry_constructor_abi',symbol=fam,width=4))
    require('TBetterRegistry = TRegistry;' in (home/'SynEditMiscClasses.pas').read_text(encoding='latin1'),
            'Missing Delphi TRegistry alias declaration')
    cv,nv=v.s.class_identity(c,n,'TRegistry')
    pair=cv-76,nv-76
    require(v.s.ptr(c,cv-40)==v.s.ptr(n,nv-40) and slot(c,pair[0])==cv and slot(n,pair[1])==nv
            and all(slot(im,root+0x29)==cls and call(im,root+0x2d)==ctor
                    for im,root,cls,ctor in ((c,owners[0x8A27F4][0],pair[0],ca),(n,0x8A27F4,pair[1],va))),
            'Different typed registry class allocation')
    assertion(*pair,dict(kind='paired_registry_vmt',symbol='TBetterRegistry',width=4))
    ca,va=owners[0x8A23A4][0],0x8A23A4
    for off,value in ((0x3a,'Background'),(0x49,'Foreground'),(0x5e,'Style'),(0x70,'\\')):
        source=hl[hl.index('function TSynHighlighterAttributes.SaveToRegistry'):hl.index('function TSynHighlighterAttributes.LoadFromFile')]
        require("'"+value+"'" in source,'Missing Pascal registry key literal')
        raw=value.encode('ascii')
        slots=tuple(slot(im,root+off) for im,root in zip(images,(ca,va)))
        for im,ptr,root,rel in zip(images,slots,(ca,va),rg):
            require(root+181<=ptr<root+181+96 and image_bytes(im,ptr-8,len(raw)+9)==struct.pack('<iI',-1,len(raw))+raw+b'\0'
                    and not any(ptr-8<=r<ptr+len(raw)+1 for r in rel),'Different registry attribute key literal')
        assertion(*slots,dict(kind='typed_registry_key_literal',symbol=value,width=len(raw)+1))

    # The renderer's local slot is the same 28-byte record in both carriers.
    render=owners[0x8AF904][0],0x8AF904
    require('Len, MaxLen, CharsBefore: integer;' in syn and 's: string;' in syn
            and 'FG, BG: TColor;' in syn and 'Style: TFontStyles;' in syn,
            'Different TokenAccu Pascal record fields')
    cells=tuple(slot(im,root+0x2b) for im,root in zip(images,render))
    for im,root,ptr in zip(images,render,cells):
        typ=slot(im,ptr)
        expected=b'\x0e\x02.9'+struct.pack('<II',28,1)
        require(slot(im,root+701)==ptr and image_bytes(im,typ,12)==expected and v.s.ptr(im,typ+16)==12
                and image_bytes(im,slot(im,slot(im,typ+12)),1)==b'\x0a',
                'Different TokenAccu RTTI size, kind or AnsiString field')
    assertion(*cells,dict(kind='paired_renderer_record_rtti',symbol='TokenAccu',width=4,record_size=28))
    a,b=at('System.@InitializeRecord'),0x406154
    record_abi=json.loads((exp/'object-graph-04/bindings.json').read_bytes())['System.@InitializeRecord']
    require(record_abi==b and image_bytes(c,a,47)==image_bytes(n,b,47)
            and all(call(im,root+47)==entry for im,root,entry in zip(images,render,(a,b))),
            'Different exact retained InitializeRecord entry')
    assertion(a,b,dict(kind='retained_renderer_record_init',symbol='System.@InitializeRecord',width=4))
    require('SynTabGlyph = Chr($BB)' in types and 'SynLineBreakGlyph = Chr($B6)' in types
            and 'SynTabGlyphString := SynTabGlyph;' in syn,'Different glyph declaration')
    lines=owners[0x8AF048][0],0x8AF048
    for roots,off,expected,size,label in (
        (render,105,b'\xbb',735,'SynTabGlyph'),
        (lines,1022,b'\xb6',2220,'SynLineBreakGlyph'),
    ):
        loc=tuple(slot(im,root+off) for im,root in zip(images,roots))
        for im,where,root in zip(images,loc,roots):
            require(root+size<=where<root+size+48
                    and image_bytes(im,where-8,10)==struct.pack('<iI',-1,1)+expected+b'\0',
                    'Different procedure-local glyph string')
        assertion(*loc,dict(kind='typed_editor_glyph',symbol=label,width=2))
    require('attr.Background, []);' in syn and
            'AddHighlightToken( SynLineBreakGlyph, nTokenPos + nTokenLen, 1,' in syn,
            'Different empty TFontStyles source')
    for image,root,rel in zip(images,lines,rg):
        raw=image_bytes(image,root,2220)
        fields={f.offset:f for f in address_fields(v.decode(raw,root),root,image)}
        slots=[fields[off] for off in (1979,2040)]
        require(all(f.kind=='image_memory' and f.read_width==1 and rel.get(root+f.offset)==3 for f in slots)
                and slots[0].target==slots[1].target and root+2220<=slots[0].target<root+2236
                and image_bytes(image,slots[0].target,4)==bytes(4)
                and not any(slots[0].target+j in rel for j in range(4)),
                'Different local zero-valued TFontStyles masks')
        require(all(call(image,root+off-1)==(owners[0x8AEEC0][0] if image is c else 0x8AEEC0)
                    for off in (1681,1727,1992,2059)),'Different scoped AddHighlightToken calls')
    fs=tuple(slot(im,root+1979) for im,root in zip(images,lines))
    assertion(*fs,dict(kind='paired_empty_font_style_set',symbol='TFontStyles',width=4))
    return result,owners
