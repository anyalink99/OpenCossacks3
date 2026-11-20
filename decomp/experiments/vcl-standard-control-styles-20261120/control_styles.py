"""Witness standard Win32 control styles and Delphi VCL class dispatch."""
from pathlib import Path
import re
import struct

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
DIALOGS_PATH = BASE / 'vcl-file-find-dialogs-20261120/file_find_dialogs.py'
CONTROL = v.D / 'recovered/pascal-vcl-142/Controls.pas'
SOURCE = v.D / 'recovered/pascal-vcl-142/StdCtrls.pas'
WINDOWS = v.D / 'reference/delphi7/Source/Rtl/Win/Windows.pas'
REG = v.load('_std_styles_extent',REG_PATH)
DMT = v.load('_std_styles_dmt',DMT_PATH)
DIALOGS = v.load('_std_edit_platform',DIALOGS_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,DIALOGS_PATH,CONTROL,SOURCE,WINDOWS,*DIALOGS.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled,native
    refs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'],row['va']
        ca, = mapped[1,symbol.casefold()]
        dispatcher = row.get('dispatch')
        if dispatcher:
            cls,kind,slot = (dispatcher[k] for k in ('cls','kind','slot'))
            for pe,rel,vm,at in zip(images,refs,v.s.class_identity(compiled,native,cls),(ca,na)):
                if kind=='VMT':
                    require(rel.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'Standard control virtual slot differs')
                else:
                    require(kind=='DMT' and DMT.dmt(pe,vm,rel)[slot]['va']==at,'Standard control dynamic slot differs')
            yield ca,na,dict(kind='Paired Delphi VCL method dispatcher',symbol=symbol,dispatch=dispatcher)
        else:
            require(idr[symbol.casefold()]=={na}, 'Native standard control entry differs: '+symbol)
            yield ca,na,dict(kind='Paired Delphi MAP and named native standard control entry',symbol=symbol)
    yield next(DIALOGS.platform(images,refs,mapped,idr))
    source = SOURCE.read_text(encoding='latin1')
    controls = CONTROL.read_text(encoding='latin1')
    for ca,na,win_name in ((0x487FA0,0x46DED0,'STATIC'),(0x485788,0x46BFA8,'BUTTON'),(0x4853CC,0x46BBEC,'BUTTON')):
        encoded = win_name.encode('ascii')+b'\0'
        require(f"CreateSubClass(Params, '{win_name}');" in source and
                all(v.image_bytes(pe,at,len(encoded))==encoded for pe,at in zip(images,(ca,na))),
                'Standard Win32 class literal differs')
        yield ca,na,dict(kind='Exact Win32 subclass literal',text=win_name)
    declarations = WINDOWS.read_text(encoding='latin1')
    for ca,na,name,constants in (
        (0x4C50E0,0x8F3BF0,'Alignments',('SS_LEFT','SS_RIGHT','SS_CENTER','SS_RIGHT','SS_LEFT','SS_CENTER')),
        (0x4C50F8,0x8F3C08,'Borders',('0','WS_BORDER','SS_SUNKEN')),
        (0x4C5064,0x8F3B8C,'Alignments',('BS_LEFTTEXT','0','0','BS_LEFTTEXT')),
        (0x4C505C,0x8F3B84,'ButtonStyles',('BS_PUSHBUTTON','BS_DEFPUSHBUTTON')),
    ):
        values = []
        for label in constants:
            if label=='0': values.append(0); continue
            number, = re.findall(r'\b'+label+r'\s*=\s*(\$[0-9A-Fa-f]+|[0-9]+);',declarations)
            values.append(int(number[1:],16) if number.startswith('$') else int(number))
        expected = struct.pack('<'+'I'*len(values),*values)
        require(ca in mapped[2,'stdctrls.'+name.casefold()] and
                all(v.image_bytes(pe,at,len(expected))==expected for pe,at in zip(images,(ca,na))),
                'Standard Win32 style array differs: '+name)
        yield ca,na,dict(kind='Complete Win32 VCL control DWORD style table',symbol=name,values=values)
    enum, = re.findall(r'TControlStyle = set of \(([^)]+)\);',controls)
    style = 1<<[name.strip() for name in enum.split(',')].index('csOpaque')
    for ca,na in ((0x481E0C,0x4684D8),(0x4882A8,0x46E1D8)):
        require('ControlStyle := ControlStyle - [csOpaque]' in source and
                all(v.image_bytes(pe,at,4)==struct.pack('<I',style) for pe,at in zip(images,(ca,na))),
                'Standard control csOpaque literal differs')
        yield ca,na,dict(kind='Ordinal-set mask for VCL csOpaque',mask=style)
    ca, = mapped[2,'stdctrls.empty']
    na = 0x8F3AF0
    require("Empty: PChar = '';" in source and
            all(r.get(at)==3 and v.image_bytes(pe,v.s.ptr(pe,at),1)==b'\0' for pe,r,at in zip(images,refs,(ca,na))),
            'Memo EM_REPLACESEL empty PChar differs')
    yield ca,na,dict(kind='Relocated empty PChar used to delete a selected memo line')
    vmts = v.s.class_identity(compiled,native,'TButtonActionLink')
    require('Result := TButtonActionLink;' in source and all(r.get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm
                for pe,r,vm in zip(images,refs,vmts)), 'Standard button action-link class differs')
    yield vmts[0]-76,vmts[1]-76,dict(kind='Named TButtonActionLink class VMT',vmts=vmts)
