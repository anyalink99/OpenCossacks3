"""Bind combo box rendering styles and list box mouse-state layout."""
from pathlib import Path
import struct

from address_link import relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
REG = v.load('_combo_list_extent',REG_PATH)
DMT = v.load('_combo_list_dynamic',DMT_PATH)
IME = v.load('_combo_list_style',IME_PATH)
CARRIER = v.D/'recovered/pascal-vcl-142'
STD = CARRIER/'StdCtrls.pas'
CONTROLS = CARRIER/'Controls.pas'
_INHERITED = BASE/'official-vcl-116/proof.json'
IDR = BASE/'official-vcl-142/native-idr-evidence.map'
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,IME_PATH,STD,CONTROLS,_INHERITED,IDR,*IME.INPUTS)
prove_owner = REG.prove_owner


def owners(compiled,native,mapped):
    for row in read(HERE/'forecast.json')['bodies']:
        symbol=row['symbol']
        ca,=mapped[1,symbol.casefold()]
        va=row['va']
        if 'dispatch' not in row:
            require(symbol=='StdCtrls.TCustomCombo.EditWndProc' and
                    'StdCtrls.TCustomCombo.EditWndProc_00469ED0' in IDR.read_text(),
                    'TCustomCombo edit window procedure lacks native name evidence')
            yield ca,va,dict(kind='Paired Delphi MAP and native IDR name for edit window procedure')
            continue
        cls,kind,slot=(row['dispatch'][key] for key in ('cls','kind','slot'))
        vmts=v.s.class_identity(compiled,native,cls)
        for pe,vm,at in zip((compiled,native),vmts,(ca,va)):
            refs=relocation_types(pe)
            if kind=='VMT':
                require(refs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'VCL combo or list virtual slot differs')
            else:
                require(kind=='DMT' and DMT.dmt(pe,vm,refs)[slot]['va']==at,'VCL combo message selector differs')
        yield ca,va,dict(kind='Same VCL class dispatcher',symbol=symbol,cls=cls,dispatcher=kind,slot=slot,vmts=vmts)


def styles(compiled,native):
    text=STD.read_text(encoding='latin1')
    require(all(s in text for s in (
        'InnerStyles: array[TBevelCut] of Integer = (0, BDR_SUNKENINNER, BDR_RAISEDINNER, 0);',
        'OuterStyles: array[TBevelCut] of Integer = (0, BDR_SUNKENOUTER, BDR_RAISEDOUTER, 0);',
        'EdgeStyles: array[TBevelKind] of Integer = (0, 0, BF_SOFT, BF_FLAT);',
        'Ctl3DStyles: array[Boolean] of Integer = (BF_MONO, 0);',
        'ComboBoxStyles: array[TComboBoxStyle] of DWORD',
        'CharCases: array[TEditCharCase] of DWORD = (0, CBS_UPPERCASE, CBS_LOWERCASE);',
        'Sorts: array[Boolean] of DWORD = (0, CBS_SORT);',
        "CreateSubClass(Params, 'COMBOBOX');",
        'ControlState := ControlState + [csLButtonDown];',
    )), 'Delphi combo box style or list mouse-state source differs')
    tables=(
        (0x4C5024,0x8F3B4C,'InnerStyles',(0,8,4,0)),
        (0x4C5034,0x8F3B5C,'OuterStyles',(0,2,1,0)),
        (0x4C5044,0x8F3B6C,'EdgeStyles',(0,0,4096,16384)),
        (0x4C5054,0x8F3B7C,'Ctl3DStyles',(32768,0)),
        (0x4C4FFC,0x8F3B24,'ComboBoxStyles',(2,1,3,19,35)),
        (0x4C501C,0x8F3B44,'Sorts',(0,256)),
        (0x4C5010,0x8F3B38,'CharCases',(0,8192,16384)),
        (0x486F38,0x46D438,'TControlState csLButtonDown',(1,)),
    )
    require('TControlState = set of (csLButtonDown,' in CONTROLS.read_text(encoding='latin1'),
            'Mouse button state bit order differs')
    for c,n,name,values in tables:
        data=struct.pack(f'<{len(values)}I',*values)
        require(v.image_bytes(compiled,c,len(data))==v.image_bytes(native,n,len(data))==data,
                'Native typed VCL constant differs: '+name)
        yield c,n,dict(kind='Exact Delphi style or state table',name=name,values=values)
    require(v.image_bytes(compiled,0x484328,9)==v.image_bytes(native,0x46AB48,9)==b'COMBOBOX\0',
            'Win32 combo class literal differs')
    yield 0x484328,0x46AB48,dict(kind='Exact COMBOBOX Win32 subclass identifier')


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    yield from styles(compiled,native)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    for cls,naddr in (('TControlCanvas',0x4865E4),('TComboBoxStrings',0x4678C4)):
        vmts=v.s.class_identity(compiled,native,cls)
        require(vmts[1]-76==naddr and all(relocation_types(pe).get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm
                                        for pe,vm in zip((compiled,native),vmts)), 'Combo class self pointer differs')
        yield vmts[0]-76,naddr,dict(kind='Named class VMT self pointer',cls=cls,vmts=vmts)
    symbol='Controls.TWinControl.WMPaint'
    ca,=mapped[1,symbol.casefold()]
    row,=[r for r in read(_INHERITED)['functions'] if r['va']==0x4904B4]
    require(row['map_symbol']==symbol and row['status']=='full_pascal_exact' and
            row['native_sha256']==v.sha(v.image_bytes(native,row['va'],row['size'])),
            'Previously admitted inherited WMPaint differs')
    yield ca,row['va'],dict(kind='Admitted inherited WMPaint',native_sha256=row['native_sha256'])
