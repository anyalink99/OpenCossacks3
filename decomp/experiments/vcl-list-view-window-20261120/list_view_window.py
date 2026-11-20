"""Witness VCL list-view style arrays and Win32 window class data."""
from pathlib import Path
import re
import struct

from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/ComCtrls.pas'
FORMS = v.D / 'recovered/pascal-vcl-142/Forms.pas'
COMMCTRL = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
REG = v.load('_list_view_window_extent', REG_PATH)
IME = v.load('_list_view_window_flags', IME_PATH)
INPUTS = (Path(__file__).resolve(), REG_PATH, IME_PATH, SOURCE, FORMS, COMMCTRL, *IME.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native list view method differs: '+symbol)
        yield ca, na, dict(kind='Paired Delphi MAP and native ListView callable entry', symbol=symbol)
    source = SOURCE.read_text(encoding='latin1')
    literal = b'SysListView32\0'
    chars = 0x467B74, 0x4563BC
    require("WC_LISTVIEW = 'SysListView32';" in COMMCTRL.read_text(encoding='latin1') and
            'CreateSubClass(Params, WC_LISTVIEW);' in source and
            all(v.image_bytes(pe,at,len(literal)) == literal for pe,at in zip(images,chars)), 'Win32 ListView class differs')
    yield *chars, dict(kind='Exact WC_LISTVIEW string supplied to CreateSubClass', text=literal[:-1].decode())
    for name, ca, na, values in (
        ('BorderStyles',0x4C4D2C,0x8F3928,(0,0x800000)), ('EditStyles',0x4C4D34,0x8F3930,(0x200,0)),
        ('MultiSelections',0x4C4D3C,0x8F3938,(4,0)), ('HideSelections',0x4C4D44,0x8F3940,(8,0)),
        ('Arrangements',0x4C4D4C,0x8F3948,(0,0x800)), ('AutoArrange',0x4C4D54,0x8F3950,(0,0x100)),
        ('WrapText',0x4C4D5C,0x8F3958,(0x80,0)), ('ViewStyles',0x4C4D64,0x8F3960,(0,2,3,1)),
        ('ShowColumns',0x4C4D74,0x8F3970,(0x4000,0)), ('ColumnClicks',0x4C4D7C,0x8F3978,(0x8000,0)),
    ):
        expected = struct.pack('<'+'I'*len(values),*values)
        require(re.search(r'\b'+name+r': array\[\w+\] of DWORD =',source) and ca in mapped[2,'comctrls.'+name.casefold()]
                and all(v.image_bytes(pe,at,len(expected))==expected for pe,at in zip(images,(ca,na))),
                'VCL ListView window style array differs: '+name)
        yield ca, na, dict(kind='Typed DWORD Win32 style array for ListView', symbol=name, values=list(values))
    require('function ConvertStates(State: Integer): TItemStates;\n  begin\n    Result := [];' in source and
            all(v.image_bytes(pe,at,4)==bytes(4) for pe,at in zip(images,(0x468EA4,0x4575E0))),
            'ListView empty state set differs')
    yield 0x468EA4, 0x4575E0, dict(kind='Empty typed TItemStates set in ConvertStates')
    yield next(IME.window_flags(compiled,native,mapped,idr))
    ca, = mapped[1,'forms.freeobjectinstance']
    nva, = idr['forms.sub_00473734']
    c_call, = mapped[1,'classes.freeobjectinstance']
    n_call, = idr['classes.freeobjectinstance']
    require('Classes.FreeObjectInstance(ObjectInstance);' in FORMS.read_text(encoding='latin1'),
            'Delphi deprecated FreeObjectInstance wrapper body differs')
    left, right = [v.image_bytes(pe,at,6) for pe,at in zip(images,(ca,nva))]
    require(left[-1]==right[-1]==0xC3,'FreeObjectInstance delegate must return after calling Classes')
    patches = v.prove_body(left,ca,compiled,right,nva,native,{c_call:n_call})
    require(len(patches)==1,'Unexpected operand in toplevel Forms FreeObjectInstance delegate')
    yield ca, nva, dict(kind='Paired exact Forms wrapper and named Classes callee', patches=patches)
