"""Prove TNT glyph ownership using the button class and its draw callbacks."""
from pathlib import Path
import re
from uuid import UUID

from address_link import address_fields, relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REGISTRATION = BASE / 'tnt-unicode-registration-20261119/registration.py'
REG = v.load('_tnt_glyph_extent',REGISTRATION)
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
DMT = v.load('_tnt_glyph_dynamic_slots',DMT_PATH)
METADATA = v.D / 'reference/delphi_metadata.json'
SOURCE = v.D / 'recovered/pascal-fast-tnt-112/TntButtons.pas'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
GLYPH = BASE / 'fast-tnt-131/proof.json'
DRAWING = BASE / 'unicode-ui-20261116b/proof.json'
THEME = BASE / 'vcl-theme-detail-conversions-20261118/proof.json'
RECT = BASE / 'classes-geometry-20261118/proof.json'
INPUTS = (Path(__file__).resolve(), REGISTRATION, DMT_PATH, METADATA, CLASSES, GLYPH, DRAWING, THEME, RECT,
          *REG.INPUTS)
prove_owner = REG.prove_owner


def retained_methods(compiled,native,mapped,idr,index):
    for path, symbol, va in (
        (GLYPH,'TntButtons.GetButtonGlyph',0x8E59F8),
        (DRAWING,'TntButtons.TButtonGlyph_DrawButtonText',0x8E5D44),
        (DRAWING,'TntWindows.Tnt_DrawTextW',0x8D3C88),
    ):
        row, = (r for r in read(path)['functions'] if r['va']==va and r.get('map_symbol',r.get('symbol'))==symbol)
        ca, = mapped[1,symbol.casefold()]
        raw = v.image_bytes(native,va,row['size'])
        require(row['status']=='full_pascal_exact' and v.sha(raw)==row['native_sha256'],
                'Accepted TNT dependency changed: '+symbol)
        fingerprints = []
        for pe,at in ((compiled,ca),(native,va)):
            code,fields = REG.code_fields(pe,at,row['size'])
            masked = bytearray(code)
            for field in fields.values():
                masked[field.offset:field.offset+field.width] = bytes(field.width)
            fingerprints.append((bytes(masked),[(f.offset,f.kind,f.width) for f in fields.values()]))
        require(fingerprints[0]==fingerprints[1], 'Current Delphi dependency body differs: '+symbol)
        yield ca,va,dict(kind='Accepted named implementation with identical complete address layout',
                         symbol=symbol,native_sha256=v.sha(raw),size=len(raw))

    theme, = (row for row in read(THEME)['functions'] if row['va']==0x460EE0)
    candidates = mapped[1,'themes.tthemeservices.getelementdetails']
    ca = 0x442974
    require(ca in candidates and 0x460EE0 in idr['themes.tthemeservices.getelementdetails']
            and theme['element']=='teButton' and theme['abi']['span']==12,
            'Themed button overload identity differs')
    code,raw = (v.image_bytes(pe,at,theme['size']) for pe,at in ((compiled,ca),(native,0x460EE0)))
    require(code==raw and v.sha(raw)==theme['native_sha256'], 'Themed button result body differs')
    patches = v.prove_body(code,ca,compiled,raw,0x460EE0,native,{})
    yield ca,0x460EE0,dict(kind='Accepted teButton overload and 12-byte theme result',patches=patches,abi=theme['abi'])

    declared = CLASSES.read_text(encoding='latin1')
    require('Result := Types.Rect(ALeft, ATop, ARight, ABottom);' in declared,'TRect wrapper source changed')
    leaf, = mapped[1,'types.rect']
    native_leaf = 0x407E40
    primitive = bytes.fromhex('558bec538b5d0889038953048b450c89430c894b085b5dc20800')
    require(index['ranges'][str(native_leaf)]['chunks']==[dict(start=native_leaf,end=native_leaf+len(primitive))]
            and v.image_bytes(compiled,leaf,len(primitive))==v.image_bytes(native,native_leaf,len(primitive))==primitive,
            'Four-coordinate TRect leaf differs')
    ca, = mapped[1,'classes.rect']
    va = 0x4236A8
    code,raw = (v.image_bytes(pe,at,38) for pe,at in ((compiled,ca),(native,va)))
    yield ca,va,dict(kind='Four-coordinate Classes.Rect with verified Types.Rect writes',
                     patches=v.prove_body(code,ca,compiled,raw,va,native,{leaf:native_leaf}))


def constants(compiled,native):
    source = SOURCE.read_text(encoding='latin1')
    guid, = re.findall(r"ITntGlyphButton = interface\s*\['(\{[0-9A-F-]+\})'\]",source)
    message, = set(re.findall(r"ETntInternalError\.Create\('([^']+ITntGlyphButton\.)'\)",source))
    for ca,va,raw,label in (
        (0x4852AC,0x8E5B38,UUID(guid).bytes_le,'ITntGlyphButton GUID'),
        (0x4852C4,0x8E5B50,b'\xff'*4+len(message).to_bytes(4,'little')+message.encode()+b'\0',
         'Glyph interface error Delphi string'),
    ):
        header = 8 if label.startswith('Glyph') else 0
        for pe,at in ((compiled,ca),(native,va)):
            begin = at-header
            require(v.image_bytes(pe,begin,len(raw))==raw and
                    not any(begin+i in relocation_types(pe) for i in range(len(raw))), 'TNT constant differs: '+label)
        yield ca,va,dict(kind=label,sha256=v.sha(raw),size=len(raw))

    meta = read(METADATA)
    require(meta['input_sha256']==v.sha(native.__data__),'Native Delphi metadata source differs')
    for klass,parent,wanted in (('ETntInternalError','Exception',0x8E535C),('EAbortPaint','EAbort',0x8E59A0)):
        cv,nv = v.s.class_identity(compiled,native,klass)
        record, = (row for row in meta['classes'] if row['vmt']==nv and row['name']==klass)
        require(nv-76==wanted and record['parent_name']==parent,'Delphi exception hierarchy differs')
        require(all(relocation_types(pe).get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm
                    and v.s.ptr(pe,vm-40)==record['size'] for pe,vm in ((compiled,cv),(native,nv))),
                'Delphi exception VMT differs')
        yield cv-76,nv-76,dict(kind='Delphi exception self pointer, class and layout',name=klass,parent=parent,
                             instance_size=record['size'])


def glyph_dispatch(compiled,native,mapped,index):
    new_vmts = v.s.class_identity(compiled,native,'TTntSpeedButton')
    base_vmts = v.s.class_identity(compiled,native,'TSpeedButton')
    paint, = mapped[1,'tntbuttons.ttntspeedbutton.paint']
    stock, = mapped[1,'buttons.tspeedbutton.paint']
    update, = mapped[1,'tntbuttons.ttntspeedbutton.updateinternalglyphlist']
    paint_button, = mapped[1,'tntbuttons.ttntspeedbutton.paintbutton']
    draw, = mapped[1,'tntbuttons.tbuttonglyph_draw']
    records = []
    for pe,new,base,new_paint,base_paint,new_update,new_paint_button,new_draw in (
        (compiled,new_vmts[0],base_vmts[0],paint,stock,update,paint_button,draw),
        (native,new_vmts[1],base_vmts[1],0x8E642C,0x4482F8,0x8E63C4,0x8E6448,0x8E6228),
    ):
        relocs = relocation_types(pe)
        require(relocs.get(new+140)==relocs.get(base+140)==3
                and v.s.ptr(pe,new+140)==new_paint and v.s.ptr(pe,base+140)==base_paint,
                'TSpeedButton Paint slot and TNT override differ')
        handlers = DMT.dmt(pe,new,relocs)
        require(handlers[-57]['va']==new_update and handlers[-58]['va']==new_paint_button,
                'TTntSpeedButton dynamic selectors differ')
        decoded = v.decode(v.image_bytes(pe,new_paint_button,0x439),new_paint_button)
        by_offset = {ins.address-new_paint_button:ins for ins in decoded}
        for offset in (0x280,0x434):
            ins = by_offset[offset]
            require(ins.mnemonic=='call' and ins.operands[0].imm==new_draw,'PaintButton must call the glyph draw helper')
        records.append(dict(class_vmt=new,base_vmt=base,paint_slot=new+140,
                            update_slot=handlers[-57],paint_button_slot=handlers[-58],draw=new_draw))
    yield stock,0x4482F8,dict(kind='Inherited TSpeedButton Paint virtual slot',slot=140,records=records)
    yield draw,0x8E6228,dict(kind='Two PaintButton calls from the checked TTntSpeedButton dynamic selector',
                            selector=-58,records=records)


def child_calls(compiled,native,mapped):
    source = SOURCE.read_text(encoding='latin1')
    for caller, va, size, target, n_target, offset, expression in (
        ('TButtonGlyph_Draw',0x8E6228,124,'TButtonGlyph_CalcButtonLayout',0x8E5EC4,0x42,
         'TButtonGlyph_CalcButtonLayout(Control, Canvas.Handle, Client'),
        ('TButtonGlyph_Draw',0x8E6228,124,'TButtonGlyph_DrawButtonGlyph',0x8E5BCC,0x56,
         'TButtonGlyph_DrawButtonGlyph(Control, Canvas, GlyphPos, State, Transparent);'),
        ('TButtonGlyph_DrawButtonGlyph',0x8E5BCC,376,'TButtonGlyph_CreateButtonGlyph',0x8E5B8C,0x4E,
         'TButtonGlyph_CreateButtonGlyph(Control, State)'),
        ('TButtonGlyph_CreateButtonGlyph',0x8E5B8C,64,'UpdateInternalGlyphList',0x8E5AC4,0x32,
         'UpdateInternalGlyphList(Control);'),
    ):
        c_caller, = mapped[1,'tntbuttons.'+caller.casefold()]
        ca, = mapped[1,'tntbuttons.'+target.casefold()]
        require(expression in source, 'TNT glyph source call changed: '+target)
        for pe,at,expected in ((compiled,c_caller,ca),(native,va,n_target)):
            ins = v.decode(v.image_bytes(pe,at,size),at)
            call, = (i for i in ins if i.address==at+offset)
            require(call.mnemonic=='call' and call.operands[0].imm==expected,'Glyph ownership call differs: '+target)
        yield ca,n_target,dict(kind='Named source call in checked TNT glyph graph',symbol=target,caller=caller,offset=offset)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from retained_methods(compiled,native,mapped,idr,index)
    yield from constants(compiled,native)
    yield from glyph_dispatch(compiled,native,mapped,index)
    yield from child_calls(compiled,native,mapped)
