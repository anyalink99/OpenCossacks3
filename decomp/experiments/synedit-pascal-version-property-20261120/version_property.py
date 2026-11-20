"""Bind the highlighter version setter across the original RTTI spelling."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

REG = v.D/'experiments/tnt-unicode-registration-20261119/registration.py'
RTTI = v.D/'experiments/vcl-property-and-named-methods-20261118/verify.py'
SOURCE = v.D/'recovered/pascal-synedit78/upstream/SynHighlighterPas.pas'
CHANGE_PROOF = v.D/'experiments/synedit-dispatch-and-editor-helpers-20261120/proof.json'
INPUTS = (Path(__file__).resolve(), REG, RTTI, SOURCE, CHANGE_PROOF)
registration = v.load('_syn_pascal_version_cfg', REG)
properties = v.load('_syn_pascal_version_rtti', RTTI)


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    row, = [r for r in read(CHANGE_PROOF)['functions'] if r['va']==0x8A29B4]
    ca,va = row['compiled_va'],row['va']
    require(ca==0x459278 and mapped[1,row['symbol'].casefold()]=={ca},
            'Different highlighter change notification')
    observed = tuple(v.sha(v.image_bytes(pe,at,row['size'])) for pe,at in ((compiled,ca),(native,va)))
    require(observed==(row['compiled_sha256'],row['native_sha256']),
            'Changed accepted highlighter notification body')
    yield ca,va,dict(kind='Previously accepted exact highlighter notification',symbol=row['symbol'])


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    source = SOURCE.read_text(encoding='latin1')
    require('property DelphiVersion: TDelphiVersion read fDelphiVersion write SetDelphiVersion' in source,
            'Different editable version property')
    cls = 'TSynPasSyn'
    labels = ('1','2','3','4','5','6','7','8','2005')
    metadata = []
    for pe, vm, at, name, type_name, stem in zip(
        (compiled,native),v.s.class_identity(compiled,native,cls),(ca,item['va']),
        ('DelphiVersion','SynpasVersion'),('TDelphiVersion','TSynpasVersion'),('dvDelphi','dvSynpas'),
    ):
        contract = dict(cls=cls,unit='SynHighlighterPas',property=name,accessor='set',property_type=[3,type_name])
        setter, site = properties.property_slot(pe,vm,contract,relocation_types(pe))
        info = v.s.ptr(pe,v.s.ptr(pe,site-8))
        _, data = properties.short(pe,info+1)
        require(setter==at and v.image_bytes(pe,data,9)==bytes.fromhex('010000000008000000')
                and v.s.ptr(pe,site+12)==8, 'Different enum setter, range or default')
        enum_values = []
        data += 13
        for label in labels:
            value,data = properties.short(pe,data)
            require(value==stem+label, 'Different highlighter enum ordinal')
            enum_values.append(value)
        metadata.append(dict(property_name=name,enum_values=enum_values,getter=v.s.ptr(pe,site-4),setter=setter))
    require(metadata[0]['getter']==metadata[1]['getter'], 'Different original version storage field')
    proof = registration.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    proof['ownership'] = dict(kind='Paired published highlighter version property and positional enum ABI',
                              compiled=metadata[0],native=metadata[1])
    return proof
