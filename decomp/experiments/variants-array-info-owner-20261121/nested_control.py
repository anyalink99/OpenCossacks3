"""Explain the two Increment matches without crediting either as an installation."""
from address_link import decode, image_bytes, prove_body, replay_link
from graph_link import bounded_body


def inspect(compiled,native,bounds,owners,lines,parsed,source_owner,names,source_lines):
    unit='c3stockvariants.'
    target=0x419c3c
    raw,_=bounded_body(native,target,owners[target],profile='recovery')
    matches=[]
    for at,row in bounds.items():
        if row['name'].lower()!='increment':
            continue
        code,_=bounded_body(compiled,at,row['upper_bound'],profile='recovery')
        # The two Pascal declarations have the same internal recursive call and body.
        prove_body(code,at,compiled,raw,target,native,{})
        desc=source_owner(parsed,lines,unit+'increment',at,len(code))
        matches.append(dict(entry=at,parent=desc['parent'],first_line=desc['first_line'],size=len(code)))
    if len(matches)!=2 or len({r['parent'] for r in matches})!=2:
        raise ValueError('Expected two byte-compatible nested source owners')
    pc,=[at for at,r in bounds.items() if r['name'].lower()=='vararraycopyforeach']
    pn,=names['variants.vararraycopyforeach']
    parent_upper=bounds[pc]['upper_bound']
    ends=[i for i in decode(image_bytes(native,pn,owners[pn]-pn),pn) if i.mnemonic=='call' and i.op_str==hex(target)]
    call,=ends
    selected,=[r for r in matches if 'VarArrayCopyForEach' in r['parent']]
    # Delphi may put alignment bytes in the compiled MAP extent.
    import capstone
    dec=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    ci,=[i for i in dec.disasm(image_bytes(compiled,pc,parent_upper-pc),pc)
         if i.mnemonic=='call' and i.op_str==hex(selected['entry'])]
    line=max((addr,n) for addr,n in lines if pc<=addr<=ci.address)[1]
    if 'until not Increment' not in source_lines[line-1]:
        raise ValueError('Expected the array traversal loop')
    return dict(target=target,candidates=matches,caller='Variants.VarArrayCopyForEach',
                compiled_map_extent=parent_upper-pc,native_owned_size=owners[pn]-pn,
                compiled_call_offset=ci.address-pc,native_call_offset=call.address-pn,
                compiled_source_line=line,source_statement=source_lines[line-1].strip(),
                installed=False)
