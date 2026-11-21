"""Verify overload signatures from Pascal declarations and both x86 argument layouts."""
import re
from address_link import relocation_types

OVERLOADS = {
    0x43A144: ('math.min', 'int64'),
    0x43A184: ('math.min', 'single'),
    0x43A1AC: ('math.min', 'extended'),
    0x43A1FC: ('math.max', 'int64'),
    0x43A23C: ('math.max', 'single'),
    0x43A264: ('math.max', 'extended'),
    0x43A3BC: ('math.inrange', 'integer'),
    0x43A3CC: ('math.inrange', 'double'),
}

def overload(v, name, va, declaration, code, ca, native_code, idr):
    expected=OVERLOADS.get(va)
    if expected is None or name!=expected[0] or va not in idr[name]:
        return None
    typ=expected[1]
    method=name.rsplit('.',1)[-1]
    arguments='a,b' if method in ('min','max') else 'avalue,amin,amax'
    result=typ if method in ('min','max') else 'boolean'
    compact=re.sub(r'\s+','',declaration.casefold())
    if compact!=f'function{method}(const{arguments}:{typ}):{result};':
        return None
    for body,entry in ((code,ca),(native_code,va)):
        instructions=[(i.mnemonic,i.op_str) for i in v.decode(body,entry)]
        returns={args for mnemonic,args in instructions if mnemonic=='ret'}
        if typ=='int64':
            shape=(returns=={'0x10'} and ('cmp','edx, dword ptr [ebp + 0xc]') in instructions
                   and ('cmp','eax, dword ptr [ebp + 8]') in instructions
                   and ('mov','edx, dword ptr [ebp - 4]') in instructions
                   and ('mov','eax, dword ptr [ebp - 8]') in instructions)
        elif typ=='single':
            shape=(returns=={'8'} and ('fld','dword ptr [ebp + 0xc]') in instructions
                   and ('fcomp','dword ptr [ebp + 8]') in instructions
                   and ('fld','dword ptr [ebp - 4]') in instructions)
        elif typ=='extended':
            shape=(returns=={'0x18'} and ('fld','xword ptr [ebp + 0x14]') in instructions
                   and ('fld','xword ptr [ebp + 8]') in instructions
                   and ('fld','xword ptr [ebp - 0x10]') in instructions)
        elif typ=='integer':
            shape=(returns=={''} and ('cmp','edx, eax') in instructions
                   and ('cmp','ecx, eax') in instructions and ('mov','al, 1') in instructions)
        else:
            shape=(returns=={'0x18'} and ('fld','qword ptr [ebp + 0x18]') in instructions
                   and ('fcomp','qword ptr [ebp + 0x10]') in instructions
                   and ('fcomp','qword ptr [ebp + 8]') in instructions
                   and ('mov','al, 1') in instructions)
        if not shape:
            return None
    return dict(symbol=name,type=typ,source_declaration=declaration)

def class_bindings(v, helper, compiled, native):
    ca,va=0x41275C,0x422354
    scene=helper.source_check.vcl.scene
    result=scene.class_cell(compiled,ca,native,va)
    cr,nr=relocation_types(compiled),relocation_types(native)
    helper.require(result and cr.get(ca)==nr.get(va)==3
                   and result['compiled_class']['name']==result['native_class']['name']=='TList'
                   and result['compiled_class']['instance_size']==result['native_class']['instance_size']==16,
                   'Different paired TList class cell or layout')
    return {(ca,va):dict(result,width=4)}
