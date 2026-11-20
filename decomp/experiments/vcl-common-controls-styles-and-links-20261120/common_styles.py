"""Witness VCL dispatcher slots, class-valued links and typed style arrays."""
from pathlib import Path
import re
import struct

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
D = v.D / 'recovered/pascal-vcl-142'
COMMCTRL = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
REG = v.load('_common_style_extent',REG_PATH)
DMT = v.load('_common_style_dmt',DMT_PATH)
IME = v.load('_common_style_flag',IME_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,IME_PATH,COMMCTRL,*IME.INPUTS,
          *(D/(unit+'.pas') for unit in ('Buttons','Controls','ComCtrls','Forms','ExtDlgs')))
prove_owner = REG.prove_owner


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    images = compiled,native
    refs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'],row['va']
        ca, = mapped[1,symbol.casefold()]
        disp = row['dispatch']
        cls,kind,slot = (disp[name] for name in ('cls','kind','slot'))
        for pe,rel,vm,at in zip(images,refs,v.s.class_identity(compiled,native,cls),(ca,na)):
            if kind=='VMT':
                require(rel.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'VCL common-control virtual owner differs')
            else:
                require(kind=='DMT' and DMT.dmt(pe,vm,rel)[slot]['va']==at,'VCL common-control dynamic owner differs')
        yield ca,na,dict(kind='Paired Delphi VCL dispatch owner',symbol=symbol,dispatcher=disp)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    for unit,cls in (('Buttons','TSpeedButtonActionLink'),('Controls','TControlActionLink'),
                     ('Controls','TWinControlActionLink'),('ComCtrls','TListViewActionLink')):
        vmts = v.s.class_identity(compiled,native,cls)
        source = (D/(unit+'.pas')).read_text(encoding='latin1')
        require(f'Result := {cls};' in source and all(rel.get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm
                        for pe,rel,vm in zip(images,refs,vmts)), 'Named VCL action-link class differs: '+cls)
        yield vmts[0]-76,vmts[1]-76,dict(kind='Named action-link class VMT self pointer',cls=cls,vmts=vmts)
    source = (D/'ComCtrls.pas').read_text(encoding='latin1')
    definitions = COMMCTRL.read_text(encoding='latin1')
    for symbol, payload, ca, na in (('TRACKBAR_CLASS',b'msctls_trackbar32',0x461C6C,0x453594),
                                     ('PROGRESS_CLASS',b'msctls_progress32',0x46257C,0x453EB0)):
        require(f'CreateSubClass(Params, {symbol});' in source and f"{symbol} = '{payload.decode()}';" in definitions and
                all(v.image_bytes(pe,at,len(payload)+1)==payload+b'\0' for pe,at in zip(images,(ca,na))),
                'Win32 common-control class literal differs: '+symbol)
        yield ca,na,dict(kind='Exact Win32 common-control class identifier',text=payload.decode())
    for name,ca,na,values in (('OrientationStyle',0x4C4CD8,0x8F38EC,(0,2)),
                              ('TickStyles',0x4C4CE0,0x8F38F4,(0x10,1,0,0x10,0,0)),
                              ('ATickMarks',0x4C4CF8,0x8F390C,(0,4,8))):
        expected = struct.pack('<'+'I'*len(values),*values)
        require(name+': array[' in source and ca in mapped[2,'comctrls.'+name.casefold()] and
                all(v.image_bytes(pe,at,len(expected))==expected for pe,at in zip(images,(ca,na))),
                'Typed trackbar style table differs: '+name)
        yield ca,na,dict(kind='Exact typed trackbar style array',symbol=name,values=list(values))
    border = 0x4C5168,0x8F3C78
    require('BorderStyles: array[TBorderStyle] of DWORD = (0, WS_BORDER);' in (D/'Forms.pas').read_text(encoding='latin1') and
            border[0] in mapped[2,'forms.borderstyles'] and
            all(v.image_bytes(pe,at,8)==struct.pack('<II',0,0x800000) for pe,at in zip(images,border)),
            'Scroll box WS_BORDER table differs')
    yield *border,dict(kind='Exact TBorderStyle Win32 bit table',values=[0,0x800000])
    state = 0x4C4BD4,0x8F386C
    buttons = (D/'Buttons.pas').read_text(encoding='latin1')
    require('NewState: array[Boolean] of TButtonState = (bsDisabled, bsUp);' in buttons and
            re.search(r'\bTButtonState\s*=\s*\(bsUp,\s*bsDisabled,',buttons) and
            mapped[2,'buttons.newstate']=={state[0]} and all(v.image_bytes(pe,at,2)==bytes((1,0))
                                                            for pe,at in zip(images,state)),
            'Speed button enabled-state ordinal table differs')
    yield *state,dict(kind='Exact Boolean-to-TButtonState ordinal table',ordinals=[1,0])
    template = 0x447C08,0x4499D8
    require("Template := 'DLGTEMPLATE'" in (D/'ExtDlgs.pas').read_text(encoding='latin1') and
            all(v.image_bytes(pe,at,12)==b'DLGTEMPLATE\0' for pe,at in zip(images,template)),
            'Picture dialog template identifier differs')
    yield *template,dict(kind='Exact Win32 picture-dialog template identifier',text='DLGTEMPLATE')
