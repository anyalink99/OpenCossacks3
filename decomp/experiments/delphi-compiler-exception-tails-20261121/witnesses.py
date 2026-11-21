"""Reuse the installed Delphi address and native owner checks."""
from hashlib import sha256

NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c,'exit_finally':0x404e00}
RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain','exit_finally':'system.@tryfinallyexit'}



def recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents):
    exp=v.D/'experiments'
    earlier=exp/'delphi-early-finally-unwind-20261121/witnesses.py'
    helper.require(sha256(earlier.read_bytes()).hexdigest()=='4a5daf8f2c6e7aed0b5345e91749b9cb07afc5e9dc3659af406a93ab76aeb307','Different frozen unwind ABI checker')
    previous=v.load('_compiler_tails_existing_runtime',earlier)
    result=previous.recover(v,helper,c,native,text,index,stock,idr,accepted_by,installed,rows,allowed_parents)
    tnt=next((row for row in rows if row['va']==0x8e6448),None)
    if tnt is None:
        return result
    entries,mapped,runtimes,abi,existing,owner=result
    styles=v.load('_tnt_lexical_boolean_edge_arrays',exp/'delphi-compiler-exception-tails-20261121/tnt_styles.py')
    tables=styles.recover(v,helper,c,native,mapped,tnt)

    def peer(a,b):
        if a.kind==b.kind=='image_memory' and (a.target,b.target) in tables:
            return tables[a.target,b.target]
        return existing(a,b)

    return entries,mapped,runtimes,abi,peer,owner
