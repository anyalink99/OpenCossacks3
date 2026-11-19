"""Verify the TSpeedButton virtual receiver, typed style masks and Rect ABI."""
from pathlib import Path
import re
import struct

from address_link import relocation_types
from trial import require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_FILE = BASE/'tnt-unicode-registration-20261119/registration.py'
THEME_FILE = BASE/'vcl-themed-button-paint-20261119/verify.py'
REG = v.load('_stock_speed_button_extent',REG_FILE)
THEME = v.load('_stock_speed_button_overloads',THEME_FILE)
WINDOWS = v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
CLASSES = v.D/'reference/delphi7/Source/Rtl/Common/Classes.pas'
SOURCE = v.D/'recovered/pascal-vcl-142/Buttons.pas'
INPUTS = (Path(__file__).resolve(),REG_FILE,THEME_FILE,WINDOWS,CLASSES,*REG.INPUTS,
          *(path for path,_ in THEME.PREVIOUS),THEME.RETAINED)
prove_owner = REG.prove_owner


def styles(compiled,native,mapped):
    code = SOURCE.read_text(encoding='latin1')
    owner = code.split('procedure TSpeedButton.Paint;',1)[1].split('\nvar',1)[0]
    windows = WINDOWS.read_text(encoding='latin1')
    ca, = mapped[1,'buttons.tspeedbutton.paint']
    for name,va,offset in (('DownStyles',0x8F385C,0x2F9),('FillStyles',0x8F3864,0x2DE)):
        expr,=re.findall(r'\b'+name+r'\s*:\s*array\[Boolean\] of Integer\s*=\s*\(([^)]+)\);',owner)
        values=[]
        for item in (token.strip() for token in expr.split(',')):
            if item.isdecimal():
                values.append(int(item))
                continue
            literal,=re.findall(r'^\s*'+item+r'\s*=\s*(\$?[0-9A-Fa-f]+);',windows,re.M)
            values.append(int(literal[1:],16) if literal.startswith('$') else int(literal))
        raw=struct.pack('<2i',*values)
        addresses=[]
        for pe,start in ((compiled,ca),(native,0x4482F8)):
            code,fields=REG.code_fields(pe,start,1080)
            field=fields[offset]
            relocs=relocation_types(pe)
            require(field.kind=='image_memory' and code[offset-3:offset]==b'\x8b\x04\x85'
                    and relocs.get(start+offset)==3
                    and v.image_bytes(pe,field.target,len(raw))==raw
                    and not any(field.target+n in relocs for n in range(len(raw))), 'Wrong button state style table')
            addresses.append(field.target)
        require(addresses[0] in mapped[2,'buttons.'+name.casefold()] and addresses[1]==va,
                'Delphi style asset ownership differs: '+name)
        yield *addresses,dict(kind='Whole declared Boolean-indexed Win32 style table', name=name, masks=values)


def rectangle(compiled,native,mapped,index):
    source = CLASSES.read_text(encoding='latin1')
    require('Result := Types.Rect(ALeft, ATop, ARight, ABottom);' in source,'Classes.Rect source differs')
    leaf, = mapped[1,'types.rect']
    native_leaf = 0x407E40
    exact=bytes.fromhex('558bec538b5d0889038953048b450c89430c894b085b5dc20800')
    require(index['ranges'][str(native_leaf)]['chunks']==[dict(start=native_leaf,end=native_leaf+len(exact))]
            and v.image_bytes(compiled,leaf,len(exact))==v.image_bytes(native,native_leaf,len(exact))==exact,
            'Types.Rect must store all four supplied coordinates')
    ca, = mapped[1,'classes.rect']
    va = 0x4236A8
    code,raw = (v.image_bytes(pe,at,38) for pe,at in ((compiled,ca),(native,va)))
    return ca,va,dict(kind='Delphi Classes.Rect wrapper around complete four-coordinate leaf',
                      patches=v.prove_body(code,ca,compiled,raw,va,native,{leaf:native_leaf}))


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    vmts=v.s.class_identity(compiled,native,'TSpeedButton')
    ca, = mapped[1,'buttons.tspeedbutton.paint']
    for pe,vm,at in ((compiled,vmts[0],ca),(native,vmts[1],0x4482F8)):
        require(relocation_types(pe).get(vm+140)==3 and v.s.ptr(pe,vm+140)==at,
                'TSpeedButton virtual Paint method differs')
    yield ca,0x4482F8,dict(kind='Same TSpeedButton virtual Paint slot', vmt_slot=140, vmts=vmts)
    yield from THEME.anchored_overloads(compiled,native,mapped)
    yield from styles(compiled,native,mapped)
    yield rectangle(compiled,native,mapped,index)
