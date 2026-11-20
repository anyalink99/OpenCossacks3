"""Require exact retained setter helpers and matching published WideString owners."""
from pathlib import Path

from address_link import relocation_types
from trial import read, require, v

HERE = Path(__file__).resolve().parent
EXP = v.D/'experiments'
TEXT = EXP/'tnt-action-text-20261119/action_text.py'
PROOF = TEXT.with_name('proof.json')
SOURCE = v.D/'recovered/pascal-fast-tnt-112'
main = v.load('_tnt_widestring_property_boundary', TEXT)
INPUTS = (Path(__file__).resolve(), TEXT, PROOF, *main.INPUTS,
          SOURCE/'TntActnList.pas', SOURCE/'TntStdActns.pas')


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    images = compiled,native
    established = read(PROOF)
    for label, va in (('Caption',0x8D8B2C),('Hint',0x8D8C48)):
        symbol = 'TntActnList.TntAction_Set'+label
        owner, = [row for row in established['functions'] if row['va']==va and row['symbol']==symbol]
        ca, = mapped[1,symbol.casefold()]
        left, right = (v.image_bytes(pe,at,owner['size']) for pe,at in zip(images,(ca,va)))
        require(ca==owner['compiled_va'] and v.sha(left)==owner['compiled_sha256']
                and v.sha(right)==owner['native_sha256']
                and v.replay_link(left,ca,compiled,va,v.proof(owner))==right,
                'Different previously accepted WideString setter helper')
        yield ca,va,dict(kind='Accepted exact WideString setter implementation',
                         symbol=symbol, native_sha256=v.sha(right),
                         proof=PROOF.relative_to(v.D).as_posix())


def prove_owner(item, compiled, native, ca, bounds, mapped, index, pairs):
    unit, cls, method = item['symbol'].split('.')
    require(method in ('SetCaption','SetHint'), 'Unexpected published setter')
    contract = dict(cls=cls,unit=unit,property=method[3:],accessor='set',property_type=[11,'WideString'])
    observations = []
    for pe, vm, at in zip((compiled,native),v.s.class_identity(compiled,native,cls),(ca,item['va'])):
        method, cell = main.RTTI.property_slot(pe,vm,contract,relocation_types(pe))
        require(method==at, 'Published WideString property uses a different setter')
        observations.append(dict(vmt=vm,property_cell=cell,setter=method))
    proof = main.REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    proof['ownership'] = dict(contract,compiled=observations[0],native=observations[1])
    return proof
