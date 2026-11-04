"""Strict D7 unsigned dense-case tables, with complete code/data coverage.

This separate profile keeps the ordinary CFG/linker unchanged. A table is
admitted only after an adjacent CMP register, bound / JA default guard and
JMP [same-register*4 + immediately-following-table]. Every cell has a HIGHLOW
relocation and targets a reachable instruction in this owned body.
"""
from collections import deque
import struct
import capstone
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM,X86_OP_REG
import address_link as a
from graph_link import RECOVERY_INTEGER_OPS,RECOVERY_X87_OPS
import importlib.util
from pathlib import Path
_envelope=Path(__file__).resolve().parents[2]/'experiments/save-replay-19/case_finally_envelope.py'
import hashlib
if hashlib.sha256(_envelope.read_bytes()).hexdigest()!='30166839bea691faf9b678be952006bb559c0d17fcdab45ea9dc7bc9040dd6e7':raise ValueError('Pinned strict case/finally envelope changed')
_spec=importlib.util.spec_from_file_location('_case_copy_finally19',_envelope)
_module=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_module)
finally_layout=_module.layout
PROFILE='d7-guarded-dense-case-copy-v1'
PRIOR_SHA256='9ac5cfdfde868ee70fc2dfaaf7aada953cfb3b77607bc3ce5714b3e41975f7e2'
FROZEN_BASE_SHA256='10db449806cff31d7dd39e8120058beaade08d73fb747ce577f7d7927df13a58'

def _envelope_contract(raw,start,seh,fields):
 if not seh:raise a.LinkFailure('case_copy_finally_required')
 spans=[(0,seh['registration']+14-start),(seh['cleanup']-start,seh['handler']-start),(seh['handler']-start,seh['end']-start)]
 result=[]
 for lo,hi in spans:
  assert 0<=lo<hi<=len(raw)
  value=bytearray(raw[lo:hi])
  for f in fields:
   if lo<f.offset+f.width and f.offset<hi:
    if not lo<=f.offset<f.offset+f.width<=hi:raise a.LinkFailure('case_copy_envelope_field_boundary')
    value[f.offset-lo:f.offset-lo+f.width]=b'\0'*f.width
  result.append({'offset':lo,'size':hi-lo,'non_address_hex':value.hex()})
 return result

def bounded(pe,start,upper,handlers=()):
 if not start<upper<=start+32768:raise a.LinkFailure('case_map_bound_invalid')
 raw=a.image_bytes(pe,start,upper-start);seh=finally_layout(pe,raw,start,upper,handlers)
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 pending=deque([start]);seen={};tables={};edges=[];relocs=a.relocation_types(pe)
 if seh:pending.extend([seh['handler'],seh['continuation']])
 while pending:
  at=pending.popleft()
  if at in seen:continue
  if not start<=at<upper or len(seen)>8192:raise a.LinkFailure('case_cfg_bound')
  i=next(md.disasm(raw[at-start:],at,count=1),None)
  if i is None or at+i.size>upper:raise a.LinkFailure('case_decode')
  if any(lo<at+i.size and at<lo+q.size for lo,q in seen.items()):raise a.LinkFailure('case_overlapping_instructions')
  string_copy=(i.mnemonic,bytes(i.bytes))in(('movsd',b'\xa5'),('rep movsd',b'\xf3\xa5'))
  if i.mnemonic in ('movsd','rep movsd')and not string_copy:raise a.LinkFailure('case_copy_encoding')
  if i.mnemonic not in RECOVERY_INTEGER_OPS|RECOVERY_X87_OPS and not string_copy:raise a.LinkFailure('case_opcode',i.mnemonic)
  if any(op.type==X86_OP_MEM and op.mem.segment for op in i.operands):
   if not string_copy and(not seh or at not in seh['fs_instructions']):raise a.LinkFailure('case_unregistered_segment')
  seen[at]=i
  if i.group(capstone.CS_GRP_RET):continue
  jump=i.group(capstone.CS_GRP_JUMP);call=i.group(capstone.CS_GRP_CALL)
  if jump or call:
   op=i.operands[0]if len(i.operands)==1 else None
   if op is None:raise a.LinkFailure('case_bad_control_operand')
   if op.type==X86_OP_IMM:
    target=op.imm&0xffffffff;edges.append((at,target))
    if start<=target<upper:pending.append(target)
    elif jump and i.mnemonic!='jmp':raise a.LinkFailure('case_external_condition')
    if i.mnemonic=='jmp':
     if seh and at==seh['handler']and target==seh['runtime']:pending.append(at+i.size)
     continue
   elif jump:
    if op.type!=X86_OP_MEM or op.size!=4 or op.mem.base or not op.mem.index or op.mem.scale!=4 or op.mem.segment:raise a.LinkFailure('case_dispatch_encoding')
    table=op.mem.disp&0xffffffff
    if table!=at+i.size or relocs.get(at+i.disp_offset)!=3:raise a.LinkFailure('case_table_location_or_relocation')
    prev=[q for q in seen.values()if q.address+q.size==at]
    if len(prev)!=1 or prev[0].mnemonic!='ja':raise a.LinkFailure('case_unsigned_guard_missing')
    guard=prev[0];cmp=[q for q in seen.values()if q.address+q.size==guard.address]
    if len(cmp)!=1:raise a.LinkFailure('case_compare_missing')
    cmp=cmp[0]
    if cmp.mnemonic!='cmp'or len(cmp.operands)!=2 or cmp.operands[0].type!=X86_OP_REG or cmp.operands[0].size!=4 or cmp.operands[0].reg!=op.mem.index or cmp.operands[1].type!=X86_OP_IMM:raise a.LinkFailure('case_guard_register')
    count=cmp.operands[1].imm+1
    if not 2<=count<=256 or table+count*4>upper:raise a.LinkFailure('case_table_count')
    targets=[]
    for cell in range(table,table+4*count,4):
     if relocs.get(cell)!=3 or any(q in relocs for q in range(cell+1,cell+4)):raise a.LinkFailure('case_cell_relocation')
     target=struct.unpack_from('<I',raw,cell-start)[0]
     if not start<=target<upper:raise a.LinkFailure('case_cell_outside_body')
     targets.append(target);edges.append((at,target));pending.append(target)
    tables[table]={'dispatch':at,'compare':cmp.address,'guard':guard.address,'count':count,'targets':targets};continue
   else:
    dynamic=op.size==4 and(op.type==X86_OP_REG or(op.type==X86_OP_MEM and(op.mem.base or op.mem.index)))
    if not dynamic:raise a.LinkFailure('case_indirect_call_encoding')
  pending.append(at+i.size)
 if not tables:raise a.LinkFailure('case_table_required')
 end=max(i.address+i.size for i in seen.values());covered={}
 for at,i in seen.items():
  for b in range(at,at+i.size):
   if b in covered:raise a.LinkFailure('case_overlap')
   covered[b]='code'
 for at,t in tables.items():
  for b in range(at,at+4*t['count']):
   if b in covered:raise a.LinkFailure('case_code_data_overlap')
   covered[b]='data'
  if any(dst in (t['guard'],t['dispatch'])for src,dst in edges):raise a.LinkFailure('case_guard_bypassed')
  if any(dst not in seen for dst in t['targets']):raise a.LinkFailure('case_cell_not_instruction')
 if set(covered)!=set(range(start,end)):raise a.LinkFailure('case_unowned_gap')
 for src,dst in edges:
  if start<=dst<end and dst not in seen:raise a.LinkFailure('case_edge_into_data')
 if seh and(end!=seh['end']or not set(seh['fs_instructions']).issubset(seen)):raise a.LinkFailure('case_incomplete_finally')
 if not seh:raise a.LinkFailure('case_finally_required')
 for q in [seh['registration'],seh['unlink'],seh['cleanup'],seh['handler'],seh['continuation']]:
  if q not in seen:raise a.LinkFailure('case_finally_boundary_missing')
 for at,width in seh['envelope_instructions']:
  if at not in seen or seen[at].size!=width:raise a.LinkFailure('case_finally_envelope_cfg_disagrees')
 seh['instructions']=[[i.address,i.size]for at,i in sorted(seen.items())]
 ins=[i for at,i in sorted(seen.items())];fields=a.address_fields(ins,start,pe)
 for i in ins:
  if not(i.group(capstone.CS_GRP_CALL)or i.group(capstone.CS_GRP_JUMP)):
   relocated=any(not f.relative and f.offset==i.address-start+i.imm_offset and f.kind=='image_immediate'for f in fields)
   if not relocated and any(op.type==X86_OP_IMM and a.image_contains(pe,op.imm&0xffffffff)for op in i.operands):raise a.LinkFailure('case_unrelocated_image_immediate')
 for at,t in tables.items():
  for k,target in enumerate(t['targets']):fields.append(a.Field(at-start+4*k,4,'d7_case_target',target,False))
 fields.sort(key=lambda f:f.offset)
 shape={'profile':PROFILE,'instructions':[[i.address-start,i.size]for i in ins],'tables':[{'offset':at-start,'dispatch':t['dispatch']-start,'compare':t['compare']-start,'guard':t['guard']-start,'count':t['count'],'targets':[q-start for q in t['targets']]}for at,t in sorted(tables.items())],'seh':seh,'size':end-start}
 copies=[{'offset':i.address-start,'hex':bytes(i.bytes).hex()}for i in ins if i.mnemonic in ('movsd','rep movsd')]
 if not copies:raise a.LinkFailure('case_copy_required')
 shape['string_copies']=copies
 shape['envelope_bytes']=_envelope_contract(raw,start,seh,fields)
 return raw[:end-start],shape,ins,fields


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
        if instruction is None and left.kind!='d7_case_target':raise LinkFailure('case_unowned_field')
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
 actual={p.name:hashlib.sha256(p.read_bytes()).hexdigest()for p in [Path(__file__),_envelope]}
 if proof.get('checker_sha256')!=actual:raise a.LinkFailure('case_finally_checker_pin_changed')
 if proof.get('cfg_profile')!=PROFILE:raise a.LinkFailure('case_profile_version')
 if at!=proof['compiled_va']or target!=proof['native_va']or len(code)!=proof['size']:raise a.LinkFailure('case_placement_changed')
 if not allow_changes and a.sha(code)!=proof['compiled_sha256']:raise a.LinkFailure('compiled_body_changed')
 raw,shape,ins,fields=bounded(pe,at,at+len(code),proof['compiled_finally_handlers'])
 if raw!=code:raise a.LinkFailure('case_image_code_mismatch')
 if shape!=proof['compiled_case_shape']:raise a.LinkFailure('case_control_or_table_changed')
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
