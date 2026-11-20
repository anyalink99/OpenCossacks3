"""Bind VCL form visibility, MDI creation and recursive action-client dispatch."""
from pathlib import Path
import re
import struct

from address_link import relocation_types, resource_string_identity
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
IME_PATH = BASE / 'vcl-ime-edit-20261119/ime_edit.py'
LIST_PATH = BASE / 'vcl-listbox-text-20261119/listbox.py'
CLIENTS = BASE / 'official-vcl-142/native-idr-evidence.map'
WIN_PAINT = BASE / 'official-vcl-116/proof.json'
REG = v.load('_form_dispatch_extent',REG_PATH)
DMT = v.load('_form_dispatch_dynamic',DMT_PATH)
IME = v.load('_form_dispatch_style',IME_PATH)
LIST = v.load('_form_dispatch_resources',LIST_PATH)
CARRIER = v.D / 'recovered/pascal-vcl-142'
FORMS = CARRIER / 'Forms.pas'
CONTROLS = CARRIER / 'Controls.pas'
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,IME_PATH,LIST_PATH,CLIENTS,WIN_PAINT,FORMS,CONTROLS,
          *IME.INPUTS,*LIST.INPUTS)
prove_owner = REG.prove_owner


def entry(mapped,symbol):
    at,=mapped[1,symbol.casefold()]
    return at


def candidate_entry(item, mapped, compiled):
    name = item['symbol']
    if name != 'Forms.TraverseClients':
        return entry(mapped,name)
    root = entry(mapped,'Forms.TCustomForm.UpdateActions')
    target = REG.direct_call(compiled,root+0x5C)
    require(target in mapped[1,name.casefold()], 'UpdateActions nested overload is absent from Delphi MAP')
    return target


def owners(compiled,native,mapped):
    vmts=v.s.class_identity(compiled,native,'TCustomForm')
    for item in read(HERE/'forecast.json')['bodies']:
        if 'dispatch' not in item:
            continue
        symbol=item['symbol']
        kind,slot=(item['dispatch'][k] for k in ('kind','slot'))
        require(item['dispatch']['cls']=='TCustomForm','Unexpected form class')
        ca=entry(mapped,symbol)
        va=item['va']
        for pe,vm,at in zip((compiled,native),vmts,(ca,va)):
            refs=relocation_types(pe)
            if kind=='VMT':
                require(refs.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'Custom form virtual slot differs')
            else:
                require(kind=='DMT' and DMT.dmt(pe,vm,refs)[slot]['va']==at,'Custom form message selector differs')
        yield ca,va,dict(kind='Same Delphi form slot',symbol=symbol,dispatcher=kind,slot=slot,vmts=vmts)
    child=candidate_entry({'symbol':'Forms.TraverseClients'},mapped,compiled)
    root=entry(mapped,'Forms.TCustomForm.UpdateActions')
    for pe,at,nested in ((compiled,root,child),(native,0x47956C,0x4794FC)):
        require(v.image_bytes(pe,at+0x59,3)==bytes.fromhex('558bc3') and
                REG.direct_call(pe,at+0x5C)==nested,'UpdateActions no longer passes the form frame to its nested helper')
    yield child,0x4794FC,dict(kind='Native child of virtual UpdateActions with its parent frame')


def form_constants(compiled,native,mapped):
    source=FORMS.read_text(encoding='latin1')
    control=(CONTROLS).read_text(encoding='latin1')
    state,=re.findall(r'\bTControlState\s*=\s*set of\s*\(([^)]+)\);',control)
    mask=1<<[s.strip() for s in state.split(',')].index('csCustomPaint')
    require(mask==256 and 'TShowAction = (saIgnore, saRestore, saMinimize, saMaximize);' in source
            and '(SW_SHOWNOACTIVATE, SW_SHOWMINNOACTIVE, SW_SHOWMAXIMIZED);' in source and
            "CreateWindowEx(WS_EX_CLIENTEDGE, 'MDICLIENT'" in source,
            'Form state, show table or Win32 MDI class declarations differ')
    for ca,va,label,adjustment,data in (
        (0x4C5178,0x8F3C88,'FShowAction known ordinals 1 through 3',4,struct.pack('<III',4,7,3)),
        (0x491988,0x477E50,'TControlState set containing csCustomPaint',0,struct.pack('<I',mask)),
        (0x490F78,0x477438,'MDI client class name',0,b'MDICLIENT\0'),
    ):
        require(v.image_bytes(compiled,ca+adjustment,len(data))==v.image_bytes(native,va+adjustment,len(data))==data,
                'VCL literal differs: '+label)
        yield ca,va,dict(kind='Exact scoped form data',symbol=label,adjustment=adjustment,encoded=data.hex())
    callback=entry(mapped,'Forms.TCustomForm.ClientWndProc')
    require('Forms.TCustomForm.ClientWndProc_00476240' in CLIENTS.read_text() and
            'Classes.MakeObjectInstance(ClientWndProc)' in source,'MDI callback owner differs')
    for pe,at,target in ((compiled,entry(mapped,'Forms.TCustomForm.CreateWnd'),callback),(native,0x477300,0x476240)):
        require(relocation_types(pe).get(at+0xDE)==3 and v.s.ptr(pe,at+0xDE)==target,
                'MDI producer passes another callback')
    yield callback,0x476240,dict(kind='Named ClientWndProc passed to the MDI method wrapper')
    vmts=v.s.class_identity(compiled,native,'TWinControl')
    require(all(cell==vm-76 and relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==vm
                for pe,vm,cell in zip((compiled,native),vmts,(0x498DC0,0x487898))),
            'Action recursion no longer type-checks TWinControl')
    yield 0x498DC0,0x487898,dict(kind='Named TWinControl VMT self pointer',vmts=vmts)


def visibility_error(compiled,native,mapped):
    symbol='SMDIChildNotVisible'
    owner,=mapped[2,'sysinit.hinstance']
    text,=re.findall(r"\b"+symbol+r"\s*=\s*'([^']+)';",IME.CONSTS.read_text(encoding='latin1'))
    classes=v.s.class_identity(compiled,native,'EInvalidOperation')
    for pe,vm,resource,exc,module in (
        (compiled,classes[0],0x4C556C,0x4165B0,owner),
        (native,classes[1],0x8FBBF0,0x4222F4,0x8FD668),
    ):
        refs=relocation_types(pe)
        require(refs.get(resource)==refs.get(exc)==3 and vm-76==exc and v.s.ptr(pe,exc)==vm and
                resource_string_identity(pe,v.s.ptr(pe,resource))==(module,{0:text}),
                'MDI visibility error resource or exception differs')
    yield 0x4C556C,0x8FBBF0,dict(kind='Complete MDI child visibility resource',symbol=symbol,text=text)
    yield 0x4165B0,0x4222F4,dict(kind='Named EInvalidOperation class self pointer',vmts=classes)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from owners(compiled,native,mapped)
    yield from form_constants(compiled,native,mapped)
    yield from visibility_error(compiled,native,mapped)
    yield next(IME.window_flags(compiled,native,mapped,idr))
    yield from IME.module_instance(compiled,native,mapped)
    yield LIST.loader(compiled,native,mapped,idr,index)
    row,=[r for r in read(WIN_PAINT)['functions'] if r['va']==0x4904B4]
    symbol='Controls.TWinControl.WMPaint'
    require(row['map_symbol']==symbol and row['status']=='full_pascal_exact' and
            row['native_sha256']==v.sha(v.image_bytes(native,row['va'],row['size'])),
            'Accepted inherited window paint differs')
    yield entry(mapped,symbol),row['va'],dict(kind='Accepted inherited window paint',native_sha256=row['native_sha256'])
