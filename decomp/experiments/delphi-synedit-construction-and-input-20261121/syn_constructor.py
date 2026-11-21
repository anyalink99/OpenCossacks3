"""Native SynEdit constructor event, class, module and constant identities."""
import re,struct
from address_link import address_fields, image_bytes, relocation_types
from runtime_slots import slot

EVENTS=(
    (0x54,'LinesChanging','OnChanging','89583cc74038'),
    (0x5e,'ListCleared','OnCleared','895844c74040'),
    (0x68,'ListDeleted','OnDeleted','89584cc74048'),
    (0x72,'ListInserted','OnInserted','895854c74050'),
    (0x7c,'ListPutted','OnPutted','89585cc74058'),
    (0xac,'UndoRedoAdded','fUndoList.OnAddedUndo','895e2cc74628'),
    (0xd0,'UndoRedoAdded','fRedoList.OnAddedUndo','895e2cc74628'),
    (0x105,'SelectedColorsChanged','fSelectedColor.OnChange','895e14c74610'),
    (0x125,'BookMarkOptionsChanged','fBookMarkOpt.OnChange','895e1cc74618'),
    (0x14d,'GutterChanged','fGutter.OnChange','895e2cc74628'),
    (0x184,'WordWrapGlyphChange','fWordWrapGlyph.OnChange','895e1cc74618'),
    (0x23d,'SynFontChanged','Font.OnChange','89580cc74008'),
    (0x2eb,'MarkListChange','fMarkList.OnChange','895e1cc74618'),
    (0x3c4,'ScrollTimerHandler','fScrollTimer.OnTimer','5368'),
)
CLASSES=(
    (0x23,'TSynEditStringList'),(0x83,'TFont'),(0x95,'TSynEditUndoList'),(0xb9,'TSynEditUndoList'),
    (0xee,'TSynSelectedColor'),(0x10e,'TSynBookMarkOpt'),(0x136,'TSynGutter'),(0x16d,'TSynGlyph'),
    (0x20f,'TheTextDrawer'),(0x29a,'TList'),(0x2ac,'TSynEditKbdHandler'),(0x2c0,'TSynEditKeyStrokes'),
    (0x2d4,'TSynEditMarkList'),(0x398,'TTimer'),
)

def recover(v,helper,exp,index,ledger,c,n,entries,txt,idr):
    require=helper.require
    m,_=helper.symbols(entries)
    scene=helper.source_check.vcl.scene
    name='synedit.tcustomsynedit.create'
    ca,=m[1,name]
    va=0x8ABA04
    require(idr[name]=={va},'Different independently named editor constructor')
    vmts=v.s.class_identity(c,n,'TCustomSynEdit')
    for im,vm,at in ((c,vmts[0],ca),(n,vmts[1],va)):
        require(slot(im,vm+44)==at,'Different Delphi editor virtual constructor slot')
    img=c,n
    starts=ca,va
    rels=tuple(relocation_types(im) for im in img)
    paths=v.D/'recovered/pascal-synedit79/upstream'
    original=(paths/'SynEdit.pas').read_text(encoding='latin1')
    constructor=original.split('constructor TCustomSynEdit.Create(AOwner: TComponent);')[1].split('procedure TCustomSynEdit.CreateParams')[0]
    code=tuple(image_bytes(im,at,1035) for im,at in zip(img,starts))
    result={}
    def pair(off,kind):
        pointers=[]
        for im,body,at,rel in zip(img,code,starts,rels):
            field,=(f for f in address_fields(v.decode(body,at),at,im) if f.offset==off)
            require(field.kind==kind and (field.relative or rel.get(at+off)==3),'Different editor relocation shape')
            pointers.append(field.target)
        return tuple(pointers)
    for off,handler,prop,prefix in EVENTS:
        a,b=pair(off,'image_immediate')
        symbol='synedit.tcustomsynedit.'+handler.casefold()
        require(m[1,symbol]=={a} and f'{prop} := {handler};' in constructor,'Different Delphi event assignment')
        encoded=bytes.fromhex(prefix)
        for body in code:
            require(body[off-len(encoded):off]==encoded,'Different paired code/Self event storage')
        if handler=='ScrollTimerHandler':
            require(all(body[off+4:off+10]==bytes.fromhex('8b833c030000') for body in code),
                    'Different bound scroll timer receiver')
        old=result.get((a,b))
        receipt=dict(kind='paired_editor_event_storage',symbol=symbol,width=4,
                     assignments=(old.get('assignments',[]) if old else [])+[dict(offset=off,property_name=prop)])
        result[a,b]=receipt
    for off,cls in CLASSES:
        a,b=pair(off,'image_memory')
        rec=scene.class_cell(c,a,n,b)
        require(rec and rec['compiled_class']['name']==rec['native_class']['name']==cls
                and rec['compiled_class']['instance_size']==rec['native_class']['instance_size'],
                'Different class and instance layout in SynEdit constructor')
        result[a,b]=dict(rec,width=4)
    for offset,cls,claim in (
        (0x214,'TheTextDrawer','SynTextDrawer.TheTextDrawer.Create'),
        (0x2b1,'TSynEditKbdHandler','SynEditKbdHandler.TSynEditKbdHandler.Create'),
    ):
        a,b=pair(offset,'relative_branch')
        lower=claim.casefold()
        aliases={z for z,values in idr.items() if values=={b} and z.endswith('.'+cls.casefold()+'.create')}
        require(m[1,lower]=={a} and len(aliases)==1
                and any(cls+suffix in constructor for suffix in ('.Create(','.Create;')),
                'Different class constructor alias')
        cells=pair(offset-5,'image_memory')
        require(result[cells]['native_class']['name']==cls,'Class constructor uses a different VMT')
        for im,entry in zip(img,(a,b)):
            expected=(b'\x84\xd2',b'\x85\xd2')
            require(any(t in image_bytes(im,entry,14) for t in expected),'Different Delphi allocation ABI')
        result[a,b]=dict(kind='identified_editor_class_constructor',symbol=claim,native_alias=next(iter(aliases)),width=4)

    a,b=pair(0x221,'relative_branch')
    require(m[1,'synedit.tcustomsynedit.getfont']=={a} and idr['synedit.tsynedit.getfont']=={b}
            and pair(0x233,'relative_branch')==(a,b)
            and all(image_bytes(im,at,4)==bytes.fromhex('8b4068c3') for im,at in zip(img,(a,b))),
            'Different exact TCustomSynEdit font getter ABI')
    result[a,b]=dict(kind='exact_editor_font_getter',symbol='SynEdit.TCustomSynEdit.GetFont',width=4)

    a,b=pair(0x166,'image_memory')
    require(m[2,'sysinit.hinstance']=={a} and b==0x8FD668
            and "TSynGlyph.Create(HINSTANCE, 'SynEditWrapped', clLime)" in constructor,
            'Different native resource module')
    from address_link import resource_string_identity
    sample=(0x478244,0x8FBE44)
    for im,address,pointer in zip(img,sample,(a,b)):
        owner,text=resource_string_identity(im,slot(im,address))
        require(owner==pointer and bool(text),'SynEdit resource descriptor has different module storage')
    result[a,b]=dict(kind='editor_resource_module',symbol='SysInit.HInstance',width=4)
    control=(v.D/'recovered/pascal-vcl-142/Controls.pas').read_text(encoding='latin1')
    control_enum,=re.findall(r'TControlStyle\s*=\s*set of\s*\((.*?)\);',control,re.S)
    names=re.findall(r'cs[A-Za-z]+',re.sub(r'\{.*?\}','',control_enum,flags=re.S))
    style_bits=sum(1<<names.index(q) for q in ('csOpaque','csSetCaption','csNeedsBorderPaint'))
    optnames,=re.findall(r'TSynEditorOption\s*=\s*\((.*?)\);',original,re.S)
    value,=re.findall(r'SYNEDIT_DEFAULT_OPTIONS\s*=\s*\[(.*?)\];',original,re.S)
    options=re.findall(r'eo[A-Za-z]+',re.sub(r'\{.*?\}|//[^\n]*','',optnames,flags=re.S))
    wanted=re.findall(r'eo[A-Za-z]+',value)
    default=sum(1<<options.index(q) for q in wanted)
    for off,kind,data,skip,expr in (
        (0x15b,'image_immediate',b'SynEditWrapped\0',0,"TSynGlyph.Create(HINSTANCE, 'SynEditWrapped', clLime)"),
        (0x19c,'image_memory',struct.pack('<I',style_bits),0,
         'ControlStyle + [csOpaque, csSetCaption, csNeedsBorderPaint]'),
        (0x1d9,'image_immediate',struct.pack('<iI',-1,11)+b'Courier New\0',8,"fFontDummy.Name := 'Courier New'"),
        (0x208,'image_memory',b'\x01',0,'TheTextDrawer.Create([fsBold], fFontDummy)'),
        (0x389,'image_memory',struct.pack('<I',default),0,'fOptions := SYNEDIT_DEFAULT_OPTIONS'),
    ):
        require(expr in constructor,'Different procedure-local SynEdit constant source')
        a,b=pair(off,kind)
        for im,t,entry,rel in zip(img,(a,b),starts,rels):
            left=t-skip
            require(entry+1035<=left<entry+1035+64 and image_bytes(im,left,len(data))==data
                    and not any(left<=p<left+len(data) for p in rel),
                    'Different full procedure-local SynEdit constant')
        result[a,b]=dict(kind='editor_local_constant',symbol=expr,width=len(data)-skip,offset=off,data=data.hex())
    return result
