"""Authenticate the original virtual destructor slots of the 3DS importer."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

REG = v.D/'experiments/tnt-unicode-registration-20261119/registration.py'
SOURCE = v.D/'recovered/pascal-3ds-support/C3File3DS.pas'
PROOF = v.D/'experiments/3ds-support-47/proof.json'
INPUTS = (Path(__file__).resolve(), REG, SOURCE, PROOF)
registration = v.load('_file3ds_destructor_cfg', REG)
OWNERS = {
    'TMaterialList': (0x4127EC,0x54A914,12),
    'TObjectList': (0x41284C,0x54A974,24),
    'TKeyFramer': (0x4128A8,0x54A9D0,28),
    'TFile3DS': (0x412904,0x54AA2C,64),
}


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    owners = {row['va']:row for row in read(PROOF)['functions']}
    for va in (0x54AD20,0x54AF88,0x54B838,0x54B670):
        row = owners[va]
        symbol = row['map_symbol']
        ca, = mapped[1,symbol.casefold()]
        left,right = (v.image_bytes(pe,at,row['size']) for pe,at in ((compiled,ca),(native,va)))
        require(ca==row['compiled_va'] and row['status']=='full_pascal_exact'
                and (v.sha(left),v.sha(right))==(row['compiled_sha256'],row['native_sha256'])
                and (left.hex(),right.hex())==(row['code'],row['native']),
                'Different previously proved 3DS release method')
        yield ca,va,dict(kind='Previously accepted exact 3DS release method',
                         symbol=symbol, proof=PROOF.relative_to(v.D).as_posix())


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    _, cls, name = item['symbol'].split('.')
    require(name=='Destroy' and f'destructor {cls}.Destroy;' in SOURCE.read_text(encoding='latin1'),
            'Different Pascal destructor owner')
    c_vmt, n_vmt, size = OWNERS[cls]
    for pe, vm, target in ((compiled,c_vmt,ca),(native,n_vmt,item['va'])):
        reloc = relocation_types(pe)
        require(vm in v.s.base.meta.vmts(pe,cls) and reloc.get(vm-76)==reloc.get(vm-4)==3
                and v.s.ptr(pe,vm-76)==vm and v.s.ptr(pe,vm-40)==size
                and v.s.ptr(pe,vm-4)==target, 'Different typed 3DS virtual destructor')
    row = registration.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    row['ownership'] = dict(kind='Paired Delphi virtual destructor slot', class_name=cls,
                            instance_size=size, compiled_vmt=c_vmt, native_vmt=n_vmt, slot=-4)
    return row
