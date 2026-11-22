"""Exact fixed-slot linking for Delphi exception frames with two-level sparse case tables (v2 + sparse)."""
from d7_except_sparse_cfg import bounded, require
from address_link import image_bytes


PROFILE = 'd7-except-sparse-case-v6'


def _signature(field):
    return (field.offset, field.width, field.kind, field.relative, field.read_width,field.literal_read)


def _receipt_signature(patch):
    return (patch['offset'],patch['width'],patch['kind'],patch['relative'],
            patch['access_width'],patch['literal_read'])


def prove(compiled_code, compiled_va, compiled, native_code, native_va, native, bindings, *,
          compiled_runtimes, native_runtimes):
    """Link only paired executable fields, validated exception cells and address identities."""
    from address_link import ansi_literal, readonly_literal, resource_string_identity, sha

    lbody,lshape,ins,lfields=bounded(compiled,compiled_va,compiled_va+len(compiled_code),compiled_runtimes)
    rbody,rshape,_,rfields=bounded(native,native_va,native_va+len(native_code),native_runtimes)
    require(lbody==compiled_code and rbody==native_code and lshape==rshape,'paired_complete_extent')
    require([_signature(f) for f in lfields]==[_signature(f) for f in rfields],'paired_address_roles')
    boundaries={i.address-compiled_va for i in ins}
    branch_cells={table['operand']:table['offset'] for table in lshape['branch_tables']}
    # The sparse selector operand addresses its in-body byte table, not an instruction.
    branch_cells.update({table['sparse']['operand']:table['sparse']['offset'] for table in lshape['branch_tables']
                         if table.get('sparse')})
    output=bytearray(lbody)
    patches=[]
    for a,b in zip(lfields,rfields):
        evidence=None
        dependency=None
        if compiled_va<=a.target<compiled_va+len(lbody):
            offset=a.target-compiled_va
            if b.target==native_va+offset and (offset in boundaries or branch_cells.get(a.offset)==offset):
                evidence='same_internal_instruction'
        elif bindings.get(a.target)==b.target:
            evidence='pinned_symbol_binding'
        elif a.literal_read and a.kind=='image_memory':
            ls=readonly_literal(compiled,a.target,a.read_width)
            rs=readonly_literal(native,b.target,b.read_width)
            if ls is not None and ls==rs:
                evidence='readonly_literal_'+sha(ls)
                dependency=dict(va=a.target,size=len(ls),sha256=sha(ls))
        elif a.kind=='image_immediate':
            ls,rs=ansi_literal(compiled,a.target),ansi_literal(native,b.target)
            if ls is not None and ls==rs:
                evidence='immortal_ansi_string_'+sha(ls)
                dependency=dict(va=a.target-8,size=len(ls),sha256=sha(ls))
            else:
                x,y=resource_string_identity(compiled,a.target),resource_string_identity(native,b.target)
                if x and y and x[1]==y[1] and bindings.get(x[0])==y[0]:
                    evidence='resourcestring_all_languages_'+sha(repr(sorted(x[1].items())).encode())
                    dependency=dict(resource_descriptor=a.target,module=x[0],texts=x[1])
        require(evidence is not None,'unbound_operand_'+hex(a.target)+'_'+hex(b.target)+'_'+str(a.offset))
        value=b.target
        if a.relative:
            i=next(i for i in ins if i.address-compiled_va<=a.offset<i.address+i.size-compiled_va)
            value-=native_va+i.address-compiled_va+i.size
            require(-(1<<(a.width*8-1))<=value<(1<<(a.width*8-1)),'branch_width')
        encoded=(value&((1<<(8*a.width))-1)).to_bytes(a.width,'little')
        output[a.offset:a.offset+a.width]=encoded
        patches.append(dict(offset=a.offset,width=a.width,kind=a.kind,relative=a.relative,
                            compiled_target=a.target,native_target=b.target,access_width=a.read_width,
                            literal_read=a.literal_read,native_field_hex=encoded.hex(),
                            dependency=dependency,evidence=evidence))
    require(bytes(output)==rbody,'non_address_bytes')
    return dict(cfg_profile=PROFILE,compiled_va=compiled_va,native_va=native_va,size=len(lbody),
                compiled_sha256=sha(lbody),native_sha256=sha(rbody),compiled_graph=lshape,native_graph=rshape,
                compiled_runtimes=compiled_runtimes,native_runtimes=native_runtimes,
                instruction_sizes=[i.size for i in ins],patches=patches)


def replay(code,at,pe,target,proof,allow_changes=False):
    from address_link import resource_string_identity, sha

    require(proof.get('cfg_profile')==PROFILE and (at,target,len(code))==
            (proof['compiled_va'],proof['native_va'],proof['size']),'replay_identity')
    # The current ABI attestation is exact. Source edits need a new paired proof.
    require(sha(code)==proof['compiled_sha256'],'edited_body_requires_fresh_exception_proof')
    body,shape,ins,fields=bounded(pe,at,at+len(code),proof['compiled_runtimes'])
    require(body==code and shape==proof['compiled_graph'] and
            [i.size for i in ins]==proof['instruction_sizes'],'replay_complete_graph')
    expected=[(*_receipt_signature(p),p['compiled_target']) for p in proof['patches']]
    require([(*_signature(f),f.target) for f in fields]==expected,'replay_address_fields')
    result=bytearray(body)
    for patch in proof['patches']:
        dep=patch['dependency']
        if dep and 'resource_descriptor' in dep:
            texts={int(k):v for k,v in dep['texts'].items()}
            require(resource_string_identity(pe,dep['resource_descriptor'])==(dep['module'],texts),
                    'replay_resource_identity')
        elif dep:
            require(sha(image_bytes(pe,dep['va'],dep['size']))==dep['sha256'],'replay_literal_identity')
        a,b=patch['offset'],patch['offset']+patch['width']
        result[a:b]=bytes.fromhex(patch['native_field_hex'])
    require(sha(result)==proof['native_sha256'],'replay_exact_native_digest')
    return bytes(result)
