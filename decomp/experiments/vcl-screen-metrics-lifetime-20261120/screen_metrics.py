"""Witness Forms.Application and TScreen-owned data-module callbacks."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
BASE = v.D / 'experiments'
REG_PATH = BASE / 'tnt-unicode-registration-20261119/registration.py'
GLOBAL_PATH = BASE / 'fast-vcl-117/global_contracts.py'
SOURCE = v.D / 'recovered/pascal-vcl-142/Forms.pas'
CONTROL_SOURCE = v.D / 'recovered/pascal-vcl-107/Controls.pas'
REG = v.load('_screen_metrics_extent',REG_PATH)
GLOBAL = v.load('_screen_metrics_app',GLOBAL_PATH)
INPUTS = (Path(__file__).resolve(),REG_PATH,GLOBAL_PATH,SOURCE,CONTROL_SOURCE)
prove_owner = REG.prove_owner


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled, native
    refs = tuple(relocation_types(pe) for pe in images)
    for row in read(HERE/'forecast.json')['bodies']:
        symbol, na = row['symbol'], row['va']
        ca, = mapped[1,symbol.casefold()]
        require(idr[symbol.casefold()] == {na}, 'Native TScreen method differs: '+symbol)
        yield ca, na, dict(kind='Named native TScreen method with paired Delphi MAP',symbol=symbol)
    names = {q['symbol']:q['address'] for q in v.s.base.b.b.b.map_entries(map_text,compiled) if q['segment'] in (1,2)}
    found, observations = GLOBAL.pin(compiled,native,names,index,v.s)
    app, = mapped[2,'forms.application']
    require(found.get(app)==0x900034,'Screen uses a different Forms.Application variable')
    witness, = [q for q in observations if q['symbol']=='Forms.Application']
    yield app,0x900034,dict(kind='Named TApplication allocation owned by Controls.InitControls',report=[witness])
    source = SOURCE.read_text(encoding='latin1')
    c_create, = mapped[1,'forms.tscreen.create']
    n_create, = idr['forms.tscreen.create']
    for name, off, ca, na in (('AddDataModule',0x21,0x4C5608,0x8FBE74),('RemoveDataModule',0x2F,0x4C5618,0x8FBE88)):
        require(f'Classes.{name} := {name};' in source and f'Classes.{name} := nil;' in source,
                'Screen data-module callback source changed')
        method = 'forms.tscreen.'+name.casefold()
        c_code, = mapped[1,method]
        n_code, = idr[method]
        c_slot, = mapped[2,'classes.'+name.casefold()]
        slots = []
        for pe,rel,entry,cell,code in zip(images,refs,(c_create,n_create),(ca,na),(c_code,n_code)):
            site = entry+off
            require(rel.get(site)==rel.get(site+9)==rel.get(cell)==3 and v.s.ptr(pe,site)==cell and
                    v.image_bytes(pe,site-1,1)==b'\xa1' and
                    v.image_bytes(pe,site+4,5)==bytes.fromhex('895804c700') and v.s.ptr(pe,site+9)==code,
                    'TScreen construction does not install callback with expected Self and code')
            slots.append(v.s.ptr(pe,cell))
        require(slots[0]==c_slot,'TScreen callback does not use named Delphi storage')
        yield ca,na,dict(kind='Constructor links Classes TMethod to TScreen callback and Self',symbol=name,
                          constructor=(c_create,n_create), sites=slots)
