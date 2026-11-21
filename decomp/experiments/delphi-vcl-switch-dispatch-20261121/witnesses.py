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
    if not any(r['va']==0x45d4cc for r in rows):
        return result
    entries,mapped,runtimes,abi,original,own=result
    exp=source.parent.parent
    previous=v.load('_accepted_toolbar_address_fields',
                    exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    styles=v.load('_paired_toolbar_style_values',exp/'delphi-vcl-switch-dispatch-20261121/toolbar_styles.py')
    ca,va,table=styles.separator(v,helper,c,native,mapped,installed,accepted_by,previous)

    def peer(a,b):
        if a.kind==b.kind=='image_memory' and a.read_width==b.read_width==2 and (a.target,b.target)==(ca,va):
            return table
        return original(a,b)

    return entries,mapped,runtimes,abi,peer,own
