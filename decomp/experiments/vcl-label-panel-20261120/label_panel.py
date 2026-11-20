"""Bind label and panel drawing to Delphi dispatch and layout tables."""
from pathlib import Path
import struct

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
REG = v.load('_label_panel_extent', REG_PATH)
DMT = v.load('_label_panel_dynamic', DMT_PATH)
IME = v.load('_label_panel_style', IME_PATH)
CARRIER = v.D / 'recovered/pascal-vcl-142'
CLASSES = v.D / 'reference/delphi7/Source/Rtl/Common/Classes.pas'
EXT = CARRIER / 'ExtCtrls.pas'
STD = CARRIER / 'StdCtrls.pas'
INPUTS = (Path(__file__).resolve(), REG_PATH, DMT_PATH, IME_PATH, CLASSES, EXT, STD, *IME.INPUTS)
prove_owner = REG.prove_owner


def owners(compiled,native,mapped):
    for item in read(HERE/'forecast.json')['bodies']:
        symbol=item['symbol']
        cls,kind,slot=(item['dispatch'][k] for k in ('cls','kind','slot'))
        ca,=mapped[1,symbol.casefold()]
        va=item['va']
        vmts=v.s.class_identity(compiled,native,cls)
        for pe,vm,at in zip((compiled,native),vmts,(ca,va)):
            refs=relocation_types(pe)
            if kind=='VMT':
                require(refs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'Panel or label virtual slot differs')
            else:
                require(kind=='DMT' and DMT.dmt(pe,vm,refs)[slot]['va']==at,'Label dynamic selector differs')
        yield ca,va,dict(kind='Same VCL class dispatcher',symbol=symbol,cls=cls,dispatcher=kind,slot=slot,vmts=vmts)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    ext,std,classes=(p.read_text(encoding='latin1') for p in (EXT,STD,CLASSES))
    require('TAlignment = (taLeftJustify, taRightJustify, taCenter);' in classes and
            'Alignments: array[TAlignment] of Longint = (DT_LEFT, DT_RIGHT, DT_CENTER);' in ext and
            'Alignments: array[TAlignment] of Word = (DT_LEFT, DT_RIGHT, DT_CENTER);' in std and
            'BorderStyles: array[TBorderStyle] of DWORD = (0, WS_BORDER);' in ext and
            std.count('WordWraps: array[Boolean] of Word = (0, DT_WORDBREAK);')>=2,
            'Delphi label/panel alignment, wrapping or border declarations differ')
    for ca,va,name,code in (
        (0x4C4998,0x8F36A4,'Panel Alignments',struct.pack('<III',0,2,1)),
        (0x4C4F8C,0x8F3AB4,'Label Alignments',struct.pack('<HHH',0,2,1)),
        (0x4C4F94,0x8F3ABC,'Label Paint WordWraps',struct.pack('<HH',0,16)),
        (0x4C4F98,0x8F3AC0,'Label AdjustBounds WordWraps',struct.pack('<HH',0,16)),
        (0x4C4990,0x8F369C,'Panel BorderStyles',struct.pack('<II',0,0x800000)),
    ):
        require(v.image_bytes(compiled,ca,len(code))==v.image_bytes(native,va,len(code))==code,
                'Typed Delphi table contents differ: '+name)
        yield ca,va,dict(kind='Complete Delphi layout table',symbol=name,encoded=code.hex())
    require("FontHeight := TextHeight('W');" in ext,'Panel font metric source literal differs')
    for pe,at in ((compiled,0x43D0D0),(native,0x444B14)):
        require(v.image_bytes(pe,at-8,10)==bytes.fromhex('ffffffff010000005700'),
                'Panel font metric AnsiString differs')
    yield 0x43D0D0,0x444B14,dict(kind='Exact static AnsiString for panel font measurement',text='W')
    vmts=v.s.class_identity(compiled,native,'TCustomLabeledEdit')
    for pe,vm,cell in zip((compiled,native),vmts,(0x43A6AC,0x442EC4)):
        require(vm-76==cell and relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==vm,
                'Bound label independently checks a different owner class')
    yield 0x43A6AC,0x442EC4,dict(kind='Named TCustomLabeledEdit class self pointer',vmts=vmts)
