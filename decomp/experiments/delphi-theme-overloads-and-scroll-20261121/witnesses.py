"""Reuse the installed Delphi address and native owner checks."""
from hashlib import sha256

NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain'}


def recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents):
    source=v.D/'experiments/delphi-exception-data-bindings-20261121/witnesses.py'
    helper.require(sha256(source.read_bytes()).hexdigest()=='03bbf0eac499fdd8cc89596218e16d15c9b046a584128bb87460a418b856e4b6', 'Different pinned exception address checks')
    binding=v.load('_frame_stack_address_witnesses',source)
    entries,mapped,runtimes,abi,existing,own=binding.recover(
        v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents)
    exp=source.parent.parent
    scope=v.load('_detailed_theme_overload_and_scroll_abi',
                 exp/'delphi-theme-overloads-and-scroll-20261121/scopes.py')
    owners,extra=scope.extra(v,helper,c,native,mapped,idr,rows)

    def peer(a,b):
        return existing(a,b) or extra.get((a.target,b.target))

    def owner(va,ca,label):
        return own(va,ca,label) or owners.get(va)

    return entries,mapped,runtimes,abi,peer,owner
