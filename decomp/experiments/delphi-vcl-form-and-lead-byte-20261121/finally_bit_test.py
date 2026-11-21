"""Recognize a bounded 256-bit Delphi LeadBytes test in a complete finally CFG."""
import importlib.util
from pathlib import Path

from address_link import LinkFailure, address_fields, decode, relocation_types

BASE=Path(__file__).resolve().parent.parent/'delphi-vcl-drawing-and-window-finally-20261121/finally_extents.py'
spec=importlib.util.spec_from_file_location('_lead_byte_finally_extent',BASE)
ordinary=importlib.util.module_from_spec(spec)
spec.loader.exec_module(ordinary)
ordinary.RECOVERY_INTEGER_OPS=ordinary.RECOVERY_INTEGER_OPS|{'bt'}


def bounded(pe,start,top,handler):
    code,report=ordinary.bounded(pe,start,top,handler)
    ins=decode(code,start)
    relocs=relocation_types(pe)
    fields=address_fields(ins,start,pe)
    sites=[]
    for i,test in enumerate(ins):
        if test.mnemonic!='bt':
            continue
        if i<3 or bytes(test.bytes)!=bytes.fromhex('0fa302'):
            raise LinkFailure('unsupported_bit_test')
        load,base,mask=ins[i-3:i]
        if (bytes(load.bytes)!=bytes.fromhex('8a4418ff')
                or bytes(base.bytes[:2])!=bytes.fromhex('8b15') or base.size!=6
                or bytes(mask.bytes)!=bytes.fromhex('25ff000000')
                or relocs.get(base.address+2)!=3):
            raise LinkFailure('unproved_256_bit_set_index')
        inner={base.address,mask.address,test.address}
        if any(field.target in inner for field in fields):
            raise LinkFailure('branch_bypasses_bit_test_index_mask')
        target=next(f.target for f in fields if f.offset==base.address-start+2 and f.kind=='image_memory')
        sites.append(dict(test_offset=test.address-start,load_offset=base.address-start+2,reference_cell=target,width=32))
    report['bounded_bit_tests']=sites
    return code,report
