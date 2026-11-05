"""Narrow D7 3DS material typed-except inside managed-string finally.

All 517 body bytes are owned as reachable instructions or one 12-byte table.
The fixed envelope permits only texture-mode immediate edits. It deliberately
does not generalize arbitrary exception tables, FS access, captures or cleanup.
Older checkers are not imported or modified.
"""
from pathlib import Path
from collections import deque
import struct,capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_REG_FS
import address_link as a
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
PROFILE='d7-3ds-material-typed-except-finally-v1'
SIZE=517
DATA=(419,431)

def bounded(pe,start,upper,handlers=()):
 if not start+SIZE<=upper<=start+8192:raise a.LinkFailure('typed_material_MAP_bound')
 raw=a.image_bytes(pe,start,SIZE);relocs=a.relocation_types(pe)
 def require(ok,label):
  if not ok:raise a.LinkFailure('typed_material_'+label)
 def exact(off,value):require(raw[off:off+len(value)]==value,'envelope_encoding')
 def ptr(off):return struct.unpack_from('<I',raw,off)[0]
 exact(0,bytes.fromhex('558bec83c4d453565733db895dd4894dfc8bfa'))
 for off,h in [(19,503),(348,414)]:
  exact(off,bytes.fromhex('33d25568'));exact(off+8,bytes.fromhex('64ff32648922'))
  require(ptr(off+4)==start+h and relocs.get(start+off+4)==3,'registration_or_HIGHLOW')
 for off in [404,481]:exact(off,bytes.fromhex('33c05a5959648910'))
 exact(412,b'\xeb\x43');exact(461,b'\xeb\x12')
 exact(489,b'\x68');require(ptr(490)==start+510 and relocs.get(start+490)==3,'continuation_HIGHLOW')
 exact(494,bytes.fromhex('8d45d4e8'));exact(502,b'\xc3');exact(508,b'\xeb\xf0')
 exact(510,bytes.fromhex('5f5e5b8be55dc3'))
 require(ptr(419)==1,'single_typed_table_count')
 require(ptr(427)==start+431,'typed_target')
 for off in [423,427]:
  require(relocs.get(start+off)==3 and not any(start+off+k in relocs for k in [1,2,3]),'typed_cell_HIGHLOW')
 require(not any(start+419+k in relocs for k in range(4)),'count_not_address')
 decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);decoder.detail=True
 pending=deque([start,start+414,start+431,start+503,start+508,start+510]);seen={};edges=[]
 while pending:
  at=pending.popleft()
  if at in seen:continue
  require(start<=at<start+SIZE and not start+DATA[0]<=at<start+DATA[1],'CFG_bound_or_table_entry')
  i=next(decoder.disasm(raw[at-start:],at,count=1),None)
  require(i is not None and at+i.size<=start+SIZE,'decode')
  require(not any(lo<at+i.size and at<lo+q.size for lo,q in seen.items()),'instruction_overlap')
  require(i.mnemonic in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS,'opcode')
  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands):
   require(at-start in [27,30,356,359,409,486] and all(op.type!=X86_OP_MEM or not op.mem.segment or op.mem.segment==X86_REG_FS for op in i.operands),'FS_access')
  seen[at]=i
  if i.group(capstone.CS_GRP_RET):
   require(at-start in [502,516],'return');continue
  if i.group(capstone.CS_GRP_JUMP)or i.group(capstone.CS_GRP_CALL):
   require(len(i.operands)==1,'control_operand');op=i.operands[0]
   if op.type==X86_OP_IMM:
    dest=op.imm&0xffffffff;edges.append((at,dest))
    if start<=dest<start+SIZE:pending.append(dest)
    elif i.group(capstone.CS_GRP_JUMP):require(at-start in [414,503] and dest in handlers,'runtime_thunk')
    if i.mnemonic=='jmp':continue
   else:require(bytes(i.bytes)==bytes.fromhex('ff5124'),'image_virtual_slot')
  pending.append(at+i.size)
 require(set(seen).issuperset(start+off for off in [19,348,404,414,431,451,456,481,494,503,510]),'missing_frame_part')
 for src,dst in edges:require(not start<=dst<start+SIZE or dst in seen,'edge_into_data_or_instruction')
 covered=set(range(start+DATA[0],start+DATA[1]))
 for at,i in seen.items():
  require(not covered.intersection(range(at,at+i.size)),'code_data_overlap');covered.update(range(at,at+i.size))
 require(covered==set(range(start,start+SIZE)),'unowned_bytes')
 # The two runtime thunks and rethrow/completion/managed cleanup calls are
 # separately bound identities, never accepted merely because they are calls.
 calls={off:seen[start+off] for off in [414,451,456,497,503]}
 require(all(i.operands[0].type==X86_OP_IMM and i.operands[0].imm in handlers for i in calls.values()),'runtime_identity')
 require(len(set(i.operands[0].imm for i in calls.values()))==5,'distinct_runtimes')
 ins=[i for at,i in sorted(seen.items())];fields=a.address_fields(ins,start,pe)
 fields+=[a.Field(423,4,'typed_exception_class',ptr(423),False),a.Field(427,4,'typed_catch_target',ptr(427),False)]
 fields.sort(key=lambda f:f.offset)
 normalized=bytearray(raw)
 for f in fields:normalized[f.offset:f.offset+f.width]=b'\0'*f.width
 # The only supported fixed-slot edit: tmModulate -> another enum immediate.
 exact(395,b'\xb2');require(raw[396]<=3,'texture_mode_enum');normalized[396]=0
 shape={'profile':PROFILE,'instructions':[[i.address-start,i.size]for i in ins],
  'tables':[{'offset':419,'count':1,'class_cell':423,'targets':[431]}],
  'size':SIZE,'non_address_envelope':normalized.hex()}
 return raw,shape,ins,fields

from address_link import LinkFailure,address_fields,readonly_literal,ansi_literal,resource_string_identity,sha
def prove(compiled_code, compiled_va, compiled_pe, native_code, native_va,
               native_pe, bindings, spans=(), finally_handlers=()):
    if len(compiled_code) != len(native_code):
        raise LinkFailure('body_size_differs')
    compiled_raw, left_shape, old, old_fields = bounded(compiled_pe, compiled_va, compiled_va+len(compiled_code), [k for k,v in bindings.items() if v in finally_handlers])
    native_raw, right_shape, new, new_fields = bounded(native_pe, native_va, native_va+len(native_code), finally_handlers)
    if compiled_raw!=compiled_code or native_raw!=native_code:raise LinkFailure('case_image_code_mismatch')
    if left_shape['instructions'] != right_shape['instructions'] or left_shape['tables'] != right_shape['tables']:raise LinkFailure('case_layout_differs')
    if [i.size for i in old] != [i.size for i in new]:
        raise LinkFailure('instruction_boundaries_differ')
    shape = lambda fields: [(f.offset, f.width, f.kind, f.relative, f.read_width,f.literal_read) for f in fields]
    if shape(old_fields) != shape(new_fields):
        raise LinkFailure('address_operand_layout_differs')
    compiled_handlers = {a for a, b in bindings.items() if b in finally_handlers}
    linked, patches = bytearray(compiled_code), []
    boundaries = {i.address - compiled_va for i in old}
    table_offsets = {t['offset'] for t in left_shape['tables']}
    for left, right in zip(old_fields, new_fields):
        evidence = None
        dependency = None
        if compiled_va <= left.target < compiled_va + len(compiled_code):
            offset = left.target - compiled_va
            if (offset in boundaries or (left.kind=='image_memory' and offset in table_offsets)) and right.target == native_va + offset:
                evidence = 'same_internal_instruction'
        elif bindings.get(left.target) == right.target:
            evidence = 'pinned_symbol_binding'
        elif not left.relative:
            owners = [s for s in spans if s['rebuilt'] <= left.target < s['rebuilt'] + s['size']
                      and s['native'] + left.target - s['rebuilt'] == right.target
                      and left.target - s['rebuilt'] + max(left.read_width, 1) <= s['size']]
            if len(owners) == 1:
                evidence = 'typed_symbol_span_' + str(owners[0]['size'])
        if evidence is None and left.literal_read and left.kind == 'image_memory':
            a = readonly_literal(compiled_pe, left.target, left.read_width)
            b = readonly_literal(native_pe, right.target, right.read_width)
            if a is not None and a == b:
                evidence = 'readonly_literal_' + sha(a)
                dependency = {'va': left.target, 'size': len(a), 'sha256': sha(a)}
        if evidence is None and left.kind == 'image_immediate':
            a, b = ansi_literal(compiled_pe, left.target), ansi_literal(native_pe, right.target)
            if a is not None and a == b:
                evidence = 'immortal_ansi_string_' + sha(a)
                dependency = {'va': left.target - 8, 'size': len(a), 'sha256': sha(a)}
            else:
                a = resource_string_identity(compiled_pe, left.target)
                b = resource_string_identity(native_pe, right.target)
                if a and b and bindings.get(a[0]) == b[0] and a[1] == b[1]:
                    evidence = 'resourcestring_all_languages_' + sha(repr(sorted(a[1].items())).encode())
                    dependency = {'resource_descriptor': left.target, 'module': a[0], 'texts': a[1]}
        if evidence is None:
            raise LinkFailure('unresolved_address_identity',
                              '%08x -> %08x (%s)' % (left.target, right.target, left.kind))
        instruction = next((i for i in old if i.address - compiled_va <= left.offset < i.address - compiled_va + i.size),None)
        if instruction is None and left.kind not in ('typed_catch_target','typed_exception_class'):raise LinkFailure('typed_unowned_field')
        value = right.target
        if left.relative:
            value -= native_va + instruction.address - compiled_va + instruction.size
            low, high = -(1 << (left.width*8-1)), (1 << (left.width*8-1)) - 1
            if not low <= value <= high:
                raise LinkFailure('branch_out_of_range')
        encoded = (value & ((1 << (left.width*8)) - 1)).to_bytes(left.width, 'little')
        linked[left.offset:left.offset + left.width] = encoded
        patches.append({'offset': left.offset, 'width': left.width, 'kind': left.kind,
                        'compiled_target': left.target, 'native_target': right.target,
                        'relative': left.relative, 'evidence': evidence,
                        'access_width':left.read_width,'literal_read':left.literal_read,
                        'native_field_hex': encoded.hex(), 'dependency': dependency})
    if bytes(linked) != native_code:
        raise LinkFailure('non_address_bytes_differ')
    return patches,left_shape,right_shape


def replay(code,at,pe,target,proof,allow_changes=False):
 from pathlib import Path
 import hashlib
 actual={p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in [Path(__file__)]}
 if proof.get('checker_sha256')!=actual:raise a.LinkFailure('case_finally_checker_pin_changed')
 if proof.get('cfg_profile')!=PROFILE:raise a.LinkFailure('case_profile_version')
 if at!=proof['compiled_va']or target!=proof['native_va']or len(code)!=proof['size']:raise a.LinkFailure('case_placement_changed')
 if not allow_changes and a.sha(code)!=proof['compiled_sha256']:raise a.LinkFailure('compiled_body_changed')
 raw,shape,ins,fields=bounded(pe,at,at+len(code),proof['compiled_finally_handlers'])
 if raw!=code:raise a.LinkFailure('case_image_code_mismatch')
 if shape!=proof['compiled_typed_shape']:raise a.LinkFailure('case_control_or_table_changed')
 actual=[(f.offset,f.width,f.kind,f.target,f.relative,f.read_width,f.literal_read)for f in fields]
 expected=[(f['offset'],f['width'],f['kind'],f['compiled_target'],f['relative'],f['access_width'],f['literal_read'])for f in proof['patches']]
 if actual!=expected:raise a.LinkFailure('edited_address_operands_changed')
 result=bytearray(code)
 for patch in proof['patches']:
  dep=patch.get('dependency')
  if dep:
   if 'resource_descriptor'in dep:
    texts={int(k):v for k,v in dep['texts'].items()}
    if a.resource_string_identity(pe,dep['resource_descriptor'])!=(dep['module'],texts):raise a.LinkFailure('referenced_resource_string_changed')
   elif a.sha(a.image_bytes(pe,dep['va'],dep['size']))!=dep['sha256']:raise a.LinkFailure('referenced_literal_changed')
  result[patch['offset']:patch['offset']+patch['width']]=bytes.fromhex(patch['native_field_hex'])
 if not allow_changes and a.sha(result)!=proof['native_sha256']:raise a.LinkFailure('linked_body_differs_from_proof')
 return bytes(result)
