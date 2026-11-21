"""Reuse the installed Delphi address and native owner checks."""
from hashlib import sha256

NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain'}


def recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents):
    source=v.D/'experiments/delphi-exception-data-bindings-20261121/witnesses.py'
    helper.require(sha256(source.read_bytes()).hexdigest()=='03bbf0eac499fdd8cc89596218e16d15c9b046a584128bb87460a418b856e4b6', 'Different pinned exception address checks')
    binding=v.load('_frame_stack_address_witnesses',source)
    result=binding.recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents)
    if not any(row['va']==0x437c4c for row in rows):
        return result
    entries,mapped,runtimes,abi,original,own=result
    group=v.D/'experiments/official-vcl-127'
    graphics=v.load('_accepted_delphi_graphics_initializer',group/'graphics_globals.py')
    source=(v.D/'recovered/pascal-vcl-142/Graphics.pas').read_text(encoding='latin1')
    inventory=(group/'native-idr-evidence.map').read_text(encoding='latin1')
    names={q['symbol']:q['address'] for q in entries if mapped[q['segment'],q['symbol'].casefold()]=={q['address']}}
    pairs,details=graphics.pin(c,native,names,index,v.s,text,source,inventory)
    lock,=(r for r in details if r['symbol']=='Graphics.BitmapImageLock')
    start,stop=lock['compiled_va'],lock['native_va']
    helper.require(pairs[start]==stop==0x8ffd6c and lock['width']==24,'Different Graphics critical section')

    def peer(a,b):
        if a.kind==b.kind=='image_immediate' and (a.target,b.target)==(start,stop):
            return lock
        return original(a,b)

    return entries,mapped,runtimes,abi,peer,own
