"""Pair unique native symbols and the IME message slot in Delphi 7."""
from struct import unpack
import json

from runtime_slots import slot


def messages(v, image, vmt):
    base = slot(image,vmt-48)
    count, = unpack('<H',v.image_bytes(image,base,2))
    if not 1 <= count <= 512:
        raise ValueError('Invalid Delphi DMT count')
    ids = unpack('<'+'h'*count,v.image_bytes(image,base+2,2*count))
    if len(set(ids)) != count:
        raise ValueError('Duplicate Delphi message selector')
    return {number:slot(image,base+2+2*count+4*i) for i,number in enumerate(ids)}


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require = helper.require
    mapped, _ = helper.symbols(entries)
    owners={}
    for case in selection['candidates']:
        va,label=case['va'],case['symbol']
        name=label.casefold()
        ca,=mapped[1,name]
        if va==0x8AC94C:
            cv,nv=v.s.class_identity(compiled,native,'TCustomSynEdit')
            metadata=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
            require(metadata['input_sha256']==v.sha(native.__data__), 'Different Delphi metadata image')
            owner,=(q for q in metadata['classes'] if q['name']=='TCustomSynEdit' and q['vmt']==nv)
            left,right=messages(v,compiled,cv),messages(v,native,nv)
            require(right=={q['index']:q['address'] for q in owner['dynamic_methods']}
                    and left.keys()==right.keys() and left[0x10f]==ca and right[0x10f]==va,
                    'Different IME owner or native message layout')
            source=(v.D/'recovered/pascal-synedit79/upstream/SynEdit.pas').read_text(encoding='latin1')
            require('procedure WMImeComposition(var Msg: TMessage); message WM_IME_COMPOSITION;' in source,
                    'Different Pascal IME dispatch declaration')
            evidence=dict(kind='paired_d7_message_entry',symbol=label,message=0x10f,width=4,
                          compiled_vmt=cv,native_vmt=nv,instance_size=owner['size'])
        else:
            require(idr[name]=={va},'Different unique native MAP owner')
            evidence=dict(kind='unique_native_and_compiled_map_symbol',symbol=label,width=4)
        known[ca][va].append(evidence)
        owners[va]=ca,evidence
    return owners
