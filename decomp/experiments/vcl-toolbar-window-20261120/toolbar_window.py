"""Witness toolbar window styles, action-link type and dispatch ownership."""
from pathlib import Path
import re
import struct

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/ComCtrls.pas'
REF = v.D / 'reference/delphi7/Source/Rtl/Win/CommCtrl.pas'
REG = v.load('_toolbar_window_extent',REG_PATH)
DMT = v.load('_toolbar_window_dmt',DMT_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,SOURCE,REF)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        disp = row.get('dispatch')
        if disp:
            cls,kind,slot = (disp[key] for key in ('cls','kind','slot'))
            for pe,vm,at in zip(images,v.s.class_identity(compiled,native,cls),(ca,na)):
                refs = relocation_types(pe)
                if kind=='VMT':
                    require(refs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'Toolbar VMT method differs')
                else:
                    require(kind=='DMT' and DMT.dmt(pe,vm,refs)[slot]['va']==at,'Toolbar dynamic selector differs')
            yield ca,na,dict(kind='Paired VCL toolbar dispatcher',symbol=symbol, dispatch=disp)
        else:
            require(idr[symbol.casefold()]=={na},'Named native toolbar method differs: '+symbol)
            yield ca,na,dict(kind='Paired Delphi MAP and native toolbar entry',symbol=symbol)
    source = SOURCE.read_text(encoding='latin1')
    params = source.split('procedure TToolBar.CreateParams(var Params: TCreateParams);', 1)[1].split('procedure TToolBar.CreateWnd;', 1)[0]
    definitions = REF.read_text(encoding='latin1')
    literal = b'ToolbarWindow32\0'
    require("TOOLBARCLASSNAME = 'ToolbarWindow32';" in definitions and 'CreateSubClass(Params, TOOLBARCLASSNAME);' in source
            and all(v.image_bytes(pe,at,len(literal))==literal for pe,at in zip(images,(0x46D3CC,0x45ADEC))),
            'Win32 Toolbar subclass identifier differs')
    yield 0x46D3CC,0x45ADEC,dict(kind='Exact Win32 ToolbarWindow32 class identifier')
    for name, ca, na in (('ListStyles',0x4C4E38,0x8F39F8),('FlatStyles',0x4C4E40,0x8F3A00),
                         ('FlatOnXp',0x4C4E48,0x8F3A08),('TransparentStyles',0x4C4E50,0x8F3A10),
                         ('CustomizeStyles',0x4C4E58,0x8F3A18)):
        const, = re.findall(r'\b'+name+r': array\[Boolean\] of DWORD = \(0, (\w+)\);',params)
        number, = re.findall(r'\b'+const+r'\s*=\s*\$([0-9A-Fa-f]+);',definitions)
        flag = int(number,16)
        expected = struct.pack('<II',0,flag)
        require(ca in mapped[2,'comctrls.'+name.casefold()] and
                all(v.image_bytes(pe,at,8)==expected for pe,at in zip(images,(ca,na))),
                'Toolbar Boolean DWORD style selection differs: '+name)
        yield ca,na,dict(kind='Exact Boolean toolbar style table',symbol=name,flags=[0,flag])
    vmts = v.s.class_identity(compiled,native,'TToolButtonActionLink')
    require('Result := TToolButtonActionLink;' in source and
            all(relocation_types(pe).get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm for pe,vm in zip(images,vmts)),
            'Toolbar button action link factory class differs')
    yield vmts[0]-76,vmts[1]-76,dict(kind='Named TToolButtonActionLink class VMT',vmts=vmts)
