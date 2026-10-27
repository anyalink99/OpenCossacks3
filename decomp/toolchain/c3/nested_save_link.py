"""Versioned D7 empty-except + managed-finally profile, not a general SEH gate.

The ordinary address linker and its CFG remain unchanged. This profile adds
exactly the implicit handler+5 entry established by the named stock runtime's
verified resume ABI. Every instruction in both bodies must still be reachable,
and every non-address byte must match. Only calls and internal EH labels link.
"""
import struct
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_REG_FS
from address_link import (Field,LinkFailure,address_fields,closed_cfg,decode,
                          image_bytes,relocation_types,sha)
from graph_link import RECOVERY_INTEGER_OPS
from recovery_seh import finally_layout

PROFILE='d7-empty-except-managed-finally-v1'

def _target(ins):
    if len(ins.operands)!=1 or ins.operands[0].type!=X86_OP_IMM:
        raise LinkFailure('nested_direct_target_required')
    return ins.operands[0].imm&0xffffffff

def shape(pe,code,start,upper,runtimes):
    if set(runtimes)!= {'finally','any_except','done_except','array_clear'}:
        raise LinkFailure('nested_runtime_contract_missing')
    outer=finally_layout(pe,code,start,upper,[runtimes['finally']])
    if not outer or outer['end']!=start+len(code):
        raise LinkFailure('nested_outer_finally_bound_changed')
    instructions=decode(code,start);rows={i.address:i for i in instructions}
    if not code.startswith(bytes.fromhex('558bec6a006a006a00')):
        raise LinkFailure('nested_three_managed_locals_required')
    if any(i.mnemonic not in RECOVERY_INTEGER_OPS for i in instructions):
        raise LinkFailure('nested_integer_opcode_required')
    relocs=relocation_types(pe);registrations=[];offset=0
    signature=bytes.fromhex('33c05568')
    while True:
        at=code.find(signature,offset)
        if at<0:break
        offset=at+1
        if code[at+8:at+14]!=bytes.fromhex('64ff30648920'):
            raise LinkFailure('nested_registration_encoding_changed')
        if relocs.get(start+at+4)!=3:
            raise LinkFailure('nested_handler_relocation_missing')
        handler=struct.unpack_from('<I',code,at+4)[0]
        if handler not in rows:raise LinkFailure('nested_handler_not_instruction')
        registrations.append((start+at,handler))
    if len(registrations)!=2 or registrations[0][1]!=outer['handler']:
        raise LinkFailure('nested_exactly_two_frames_required')
    inner=registrations[1][1];jump=rows[inner];done=rows.get(inner+5)
    cleanup=outer['cleanup'];off=cleanup-start;clear=rows.get(cleanup+8)
    if (code[off:off+8]!=bytes.fromhex('8d45f4ba03000000') or not clear or
            clear.mnemonic!='call' or clear.size!=5 or _target(clear)!=runtimes['array_clear'] or
            code[off+13:off+14]!=b'\xc3' or cleanup+14!=outer['handler']):
        raise LinkFailure('nested_managed_string_cleanup_changed')
    if jump.mnemonic!='jmp' or jump.size!=5 or _target(jump)!=runtimes['any_except']:
        raise LinkFailure('nested_any_except_identity_changed')
    if not done or done.mnemonic!='call' or done.size!=5 or _target(done)!=runtimes['done_except']:
        raise LinkFailure('nested_done_except_identity_changed')
    # Normal execution removes the inner registration and jumps over BOTH the
    # runtime-dispatch JMP and the DoneExcept CALL. Exceptional execution resumes
    # at handler+5 and reaches the same outer unlink through DoneExcept.
    unlink=bytes.fromhex('33c05a5959648910')
    normal=[]
    for ins in instructions:
        off=ins.address-start
        if code.startswith(unlink,off):normal.append(ins.address)
    if len(normal)!=2 or normal[1]!=inner+10 or normal[1]+5 not in outer['fs_instructions']:
        raise LinkFailure('nested_unlink_order_changed')
    skip=rows.get(normal[0]+len(unlink))
    if not skip or skip.mnemonic!='jmp' or skip.size!=2 or _target(skip)!=inner+10:
        raise LinkFailure('nested_normal_skip_changed')
    if not registrations[1][0]<normal[0]<inner<normal[1]<outer['handler']:
        raise LinkFailure('nested_frame_order_changed')
    expected_fs={a+8 for a,h in registrations}|{a+11 for a,h in registrations}|{a+5 for a in normal}
    actual_fs=set()
    for ins in instructions:
        for op in ins.operands:
            if op.type==X86_OP_MEM and op.mem.segment:
                if op.mem.segment!=X86_REG_FS:raise LinkFailure('nested_other_segment_forbidden')
                actual_fs.add(ins.address)
    if actual_fs!=expected_fs:raise LinkFailure('nested_unregistered_fs_access')
    fields=address_fields(instructions,start,pe)
    # This is a verified implicit ABI entry, not an invented byte/address operand.
    # It is used only by the existing reachability checker, never by the linker.
    implicit=Field(0,0,'verified_any_except_resume',inner+5,False)
    closed_cfg(instructions,start,fields+[implicit],[runtimes['finally']])
    return {'profile':PROFILE,'outer':outer,'registrations':[list(x)for x in registrations],
            'inner_handler':inner,'implicit_resume':inner+5,'normal_skip':skip.address,
            'fs_instructions':sorted(actual_fs),'size':len(code)}

def bounded(pe,start,upper,runtimes):
    if not start<upper<=start+4096:raise LinkFailure('nested_map_upper_invalid')
    raw=image_bytes(pe,start,upper-start)
    outer=finally_layout(pe,raw,start,upper,[runtimes['finally']])
    if not outer:raise LinkFailure('nested_outer_finally_missing')
    code=raw[:outer['end']-start]
    return code,shape(pe,code,start,outer['end'],runtimes)

def prove(code,at,compiled,original,target,native,bindings,compiled_runtimes,native_runtimes):
    left_shape=shape(compiled,code,at,at+len(code),compiled_runtimes)
    right_shape=shape(native,original,target,target+len(original),native_runtimes)
    if len(code)!=len(original):raise LinkFailure('body_size_differs')
    old=decode(code,at);new=decode(original,target)
    if [i.size for i in old]!=[i.size for i in new]:raise LinkFailure('instruction_boundaries_differ')
    a=address_fields(old,at,compiled);b=address_fields(new,target,native)
    layout=lambda fs:[(f.offset,f.width,f.kind,f.relative,f.read_width,f.literal_read)for f in fs]
    if layout(a)!=layout(b):raise LinkFailure('address_operand_layout_differs')
    boundaries={i.address-at for i in old};linked=bytearray(code);patches=[]
    for left,right in zip(a,b):
        if at<=left.target<at+len(code):
            delta=left.target-at
            if delta not in boundaries or right.target!=target+delta:
                raise LinkFailure('nested_internal_label_changed')
            evidence='same_internal_instruction'
        elif left.kind=='relative_branch' and left.relative and bindings.get(left.target)==right.target:
            evidence='pinned_symbol_binding'
        else:
            raise LinkFailure('nested_unapproved_address_operand')
        ins=next(i for i in old if i.address-at<=left.offset<i.address-at+i.size)
        value=right.target-(target+ins.address-at+ins.size) if left.relative else right.target
        if left.relative and not -(1<<(left.width*8-1))<=value<(1<<(left.width*8-1)):
            raise LinkFailure('branch_out_of_range')
        raw=(value&((1<<(left.width*8))-1)).to_bytes(left.width,'little')
        linked[left.offset:left.offset+left.width]=raw
        patches.append({'offset':left.offset,'width':left.width,'kind':left.kind,
          'compiled_target':left.target,'native_target':right.target,'relative':left.relative,
          'evidence':evidence,'access_width':left.read_width,'literal_read':left.literal_read,
          'native_field_hex':raw.hex(),'dependency':None})
    if bytes(linked)!=original:raise LinkFailure('non_address_bytes_differ')
    return patches,left_shape,right_shape

def replay(code,at,compiled,target,proof,native,allow_changes=False):
    if proof.get('cfg_profile')!=PROFILE:raise LinkFailure('nested_profile_version_changed')
    spans=proof.get('runtime_native_spans',[])
    if len(spans)!=4 or {s['role']for s in spans}!=set(proof['native_runtimes']):
        raise LinkFailure('nested_retained_runtime_pins_missing')
    for span in spans:
        if (span['va']!=proof['native_runtimes'][span['role']] or
                sha(image_bytes(native,span['va'],span['size']))!=span['sha256']):
            raise LinkFailure('nested_retained_runtime_changed')
    if at!=proof['compiled_va'] or target!=proof['native_va'] or len(code)!=proof['size']:
        raise LinkFailure('nested_body_placement_changed')
    if not allow_changes and sha(code)!=proof['compiled_sha256']:raise LinkFailure('compiled_body_changed')
    instructions=decode(code,at)
    if [i.size for i in instructions]!=proof['instruction_sizes']:
        raise LinkFailure('edited_instruction_boundaries_changed')
    shape(compiled,code,at,at+len(code),proof['compiled_runtimes'])
    fields=address_fields(instructions,at,compiled)
    actual=[(f.offset,f.width,f.kind,f.target,f.relative,f.read_width,f.literal_read)for f in fields]
    expected=[(f['offset'],f['width'],f['kind'],f['compiled_target'],f['relative'],f['access_width'],f['literal_read'])for f in proof['patches']]
    if actual!=expected:raise LinkFailure('edited_address_operands_changed')
    result=bytearray(code)
    for patch in proof['patches']:
        if patch.get('dependency'):raise LinkFailure('nested_data_dependency_forbidden')
        result[patch['offset']:patch['offset']+patch['width']]=bytes.fromhex(patch['native_field_hex'])
    result=bytes(result)
    shape(native,result,target,target+len(result),proof['native_runtimes'])
    if not allow_changes and sha(result)!=proof['native_sha256']:
        raise LinkFailure('linked_body_differs_from_proof')
    return result
