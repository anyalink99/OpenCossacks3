"""Independent retained ABI for the two observed TObject.ClassType bodies."""
import re
from address_link import address_fields, closed_cfg, decode, relocation_types, sha

SOURCE='System.TObject.ClassType'
NATIVE=0x4044B8
NEXT=0x4044C4
COMPILED_BYTES=bytes.fromhex('8b0089c28bc2c3')
NATIVE_BYTES=bytes.fromhex('518b008904248b04245ac3')

def pin(c,n,names,prior,idr):
    assert re.search(r'\bSystem\.TObject\.ClassType_004044B8\b',idr,re.I)
    assert re.search(r'\bSystem\.TObject\.ClassName_004044C4\b',idr,re.I)
    at=names[SOURCE]
    upper=min(a for a in names.values() if a>at)
    cb,cg=prior.managed.bounded(c,at,upper,names['System.@HandleFinally'])
    nb,ng=prior.managed.bounded(n,NATIVE,NEXT,0x404D1C)
    # EAX is Self. Both complete bodies read only [Self] and return the same
    # dword in EAX/EDX with no change to flags, ECX or any callee-saved register.
    # The native body uses one owned stack word between PUSH and POP.
    assert cb==COMPILED_BYTES and nb==NATIVE_BYTES
    for pe,code,start in ((c,cb,at),(n,nb,NATIVE)):
        instructions=decode(code,start)
        fields=address_fields(instructions,start,pe)
        assert not fields
        assert not any(start<=va<start+len(code) for va in relocation_types(pe))
        closed_cfg(instructions,start,fields)
    report=dict(symbol=SOURCE,compiled_va=at,native_va=NATIVE,compiled_code=cb.hex(),native_code=nb.hex(),
                compiled_sha256=sha(cb),native_sha256=sha(nb),compiled_graph=cg,native_graph=ng,
                register_contract={'input':'EAX=Self','output':'EAX and EDX = dword[Self+0]',
                                   'scratch_stack_dwords':1,'preserves_flags':True,'preserves_ecx':True},
                storage_contract='One native scratch word within the current stack frame.',
                kind='independently_named_retained_Delphi_method_abi',source_credit=0)
    return {at:NATIVE},report
