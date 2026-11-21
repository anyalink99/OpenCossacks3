"""Reuse proven Delphi CFG, ownership, and address identities."""
from hashlib import sha256
from pathlib import Path

NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain'}


def recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents):
    source=v.D/'experiments/delphi-exception-data-bindings-20261121/witnesses.py'
    helper.require(sha256(source.read_bytes()).hexdigest()=='03bbf0eac499fdd8cc89596218e16d15c9b046a584128bb87460a418b856e4b6',
                   'Different pinned exception address checks')
    binding=v.load('_indy_service_address_witnesses',source)
    entries,mapped,runtimes,abi,original,own=binding.recover(
        v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents)
    indy=v.load('_indy_typed_service_data',Path(__file__).with_name('winsock_types.py'))
    pairs=indy.recover(v,helper.require,c,native,mapped,idr)
    previous=v.D/'experiments/zlib-104/verify.py'
    helper.require(sha256(previous.read_bytes()).hexdigest()=='7c2a03e5a7310c53efdb5ce49ae4d6486f96486eb2d12de95e01eefa1311502b', 'Different retained LoadResString identity')
    symbol='system.loadresstring'
    c_load,=mapped[1,symbol]
    n_load,=idr['system.loadstr']
    helper.require(n_load==0x407AE0, 'Different retained resource loader address')
    pairs[c_load,n_load]=dict(kind='retained_resource_loader_abi', symbol=symbol,
                               native_symbol='system.loadstr', evidence='zlib-104/verify.py')

    def peer(a,b):
        if (a.kind==b.kind=='image_memory' or
                a.kind==b.kind=='relative_branch' and (a.target,b.target)==(c_load,n_load)) and (a.target,b.target) in pairs:
            return pairs[a.target,b.target]
        return original(a,b)

    return entries,mapped,runtimes,abi,peer,own
