"""Bind drag-object class identities and the Delphi resource module."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
DMT_PATH = BASE / 'vcl-control-message-dispatch-20261118/verify.py'
STARTUP_PATH = BASE / 'vcl-forms-window-startup-20261119/forms_startup.py'
D = v.D / 'recovered/pascal-vcl-142'
SOURCE = D / 'Controls.pas'
REG = v.load('_drag_ownership_extent',REG_PATH)
DMT = v.load('_drag_ownership_dmt',DMT_PATH)
STARTUP = v.load('_drag_resource_module',STARTUP_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,DMT_PATH,STARTUP_PATH,SOURCE,D/'Forms.pas',*STARTUP.INPUTS)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled,native
    relocs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'],row['va']
        ca, = mapped[1,symbol.casefold()]
        dispatcher = row.get('dispatch')
        if dispatcher:
            cls,kind,slot = (dispatcher[k] for k in ('cls','kind','slot'))
            for pe,rel,vm,at in zip(images,relocs,v.s.class_identity(compiled,native,cls),(ca,na)):
                if kind=='VMT':
                    require(rel.get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at,'Drag object virtual slot differs')
                else:
                    require(kind=='DMT' and DMT.dmt(pe,vm,rel)[slot]['va']==at,'Drag object dynamic slot differs')
            yield ca,na,dict(kind='Paired VCL drag-object dispatcher',symbol=symbol,dispatcher=dispatcher)
        else:
            require(idr[symbol.casefold()]=={na}, 'Native drag object entry differs: '+symbol)
            yield ca,na,dict(kind='Paired Delphi MAP and independent native drag object method',symbol=symbol)
    vmts = v.s.class_identity(compiled,native,'TDragDockObject')
    require('if Source is TDragDockObject then' in SOURCE.read_text(encoding='latin1') and
            all(r.get(vm-76)==3 and v.s.ptr(pe,vm-76)==vm for pe,r,vm in zip(images,relocs,vmts)),
            'Named TDragDockObject type test VMT differs')
    yield vmts[0]-76,vmts[1]-76,dict(kind='Named TDragDockObject VMT self pointer',vmts=vmts)
    for a,b,witness in STARTUP.bindings(compiled,native,mapped,idr,map_text,pairs,index):
        if b==0x8FD668:
            yield a,b,witness
            break
