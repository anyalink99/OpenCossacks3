"""Native service/data preimages and complete ordinary-frame contracts; no credit."""
import copy,json,capstone
from pathlib import Path
from address_link import image_bytes,sha,load_pe
EXP=Path(__file__).resolve().parent

def check(n,index):
 pins=json.loads((EXP/'retained-native.json').read_bytes());rows=[]
 for q in pins['services']:
  assert index['ranges'][str(q['va'])]['chunks']==q['chunks']
  raw=b''.join(image_bytes(n,x['start'],x['end']-x['start'])for x in q['chunks']);assert sha(raw)==q['sha256'];rows.append(q)
 for q in pins['data']:assert image_bytes(n,q['va'],q['width']).hex()==q['baseline_hex']
 return {'complete_owned_native_spans':rows,'data_preimages':pins['data'],'contract':'Borrowed native services retain their original ABI and implementation; data pins describe file preimages, not immutable runtime state. Game global uses two pointer loads, settings+5C and distribution byte+14. Native/model facades and stock helpers are excluded from installed source credit.'}

def negative_checks(n,index):
 pins=json.loads((EXP/'retained-native.json').read_bytes());checks=[]
 for q in pins['services']+pins['data']:
  raw=bytearray(n.__data__);raw[n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase)]^=1;bad=load_pe(bytes(raw))
  try:check(bad,index)
  except(AssertionError,ValueError):checks.append({'case':'native_preimage_%08X'%q['va'],'rejected':True})
  else:raise AssertionError('Accepted changed native preimage')
 return checks

def frame_contract(c,n,names):
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True;result={}
 for label,pe,at,game in [('compiled',c,names['C3RoutePlanning.TPlanner.Plan'],names['C3RoutePlanning.PlannerGame']),('native',n,0x7e0d8c,0x8fc414)]:
  code=image_bytes(pe,at,10044);assert code[:9]==bytes.fromhex('558bec81c4e0feffff')and code[-3:]==bytes.fromhex('c20400')
  ins=list(md.disasm(code,at));assert len(ins)==2807 and sum(i.size for i in ins)==10044
  actual=[(i.mnemonic,i.op_str)for i in ins]
  for store in [('mov','dword ptr [ebp - 8], ecx'),('mov','dword ptr [ebp - 4], edx'),('mov','ebx, eax')]:assert store in actual
  uses=[];escaped=[]
  for i in ins:
   for o in i.operands:
    if o.type!=capstone.x86.X86_OP_MEM or o.mem.base!=capstone.x86.X86_REG_EBP:continue
    assert o.mem.index==0;disp=o.mem.disp;width=o.size
    if i.mnemonic=='lea':width=8 if disp==-0x7d else 12;escaped.append(disp)
    for lo,hi in [(-0x34,-0x30),(-0x70,-0x6c)]:assert not(disp<hi and lo<disp+width),'unreferenced frame word overlap'
    uses.append([disp,width])
  assert escaped.count(-0x7d)==6
  pattern=[('mov','eax, dword ptr [0x%x]'%game),('mov','eax, dword ptr [eax]'),('mov','eax, dword ptr [eax + 0x5c]'),('movzx','eax, byte ptr [eax + 0x14]')]
  assert any(actual[k:k+4]==pattern for k in range(len(actual)-3))
  result[label]={'frame_bytes':288,'instructions':len(ins),'ebp_operand_count':len(uses),'escaped_grid_addresses':6,'reserved_unreferenced_words':[[-52,-48],[-112,-108]],'game_global_pointer_loads':2,'flags_stack_bytes':4}
 assert result['compiled']==result['native']
 return result

def frame_negative_checks(c,n,names):
 at=names['C3RoutePlanning.TPlanner.Plan'];raw=image_bytes(c,at,10044);md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True;ins=list(md.disasm(raw,at));tests=[]
 tests.append(('frame_size',4,raw[4]^4))
 grid=next(i for i in ins if i.mnemonic=='lea'and i.op_str.endswith('[ebp - 0x7d]'));tests.append(('grid_slot',grid.address-at+grid.disp_offset,0x84))
 word=next(i for i in ins if i.disp==-0x18 and i.disp_size==1);tests.append(('reserved_word_access',word.address-at+word.disp_offset,0xcc))
 game=next(i for i in ins if i.mnemonic=='mov'and i.op_str=='eax, dword ptr [eax]');tests.append(('game_indirection',game.address-at+1,0x01))
 checks=[]
 for name,off,value in tests:
  data=bytearray(c.__data__);data[c.get_offset_from_rva(at-c.OPTIONAL_HEADER.ImageBase)+off]=value
  try:frame_contract(load_pe(bytes(data)),n,names)
  except(AssertionError,ValueError):checks.append({'case':name,'rejected':True})
  else:raise AssertionError('Accepted changed frame contract '+name)
 return checks

def bounds_negative_checks(c,row,bounds):
 from address_link import LinkFailure
 at=row['compiled_va'];upper=row['map_upper_bound'];checks=[]
 def reject(name,fn):
  try:fn()
  except(ValueError,AssertionError):checks.append({'case':name,'rejected':True})
  else:raise AssertionError('Accepted invalid ordinary body '+name)
 def changed(offset,replacement):
  raw=bytearray(c.__data__);off=c.get_offset_from_rva(at-c.OPTIONAL_HEADER.ImageBase)+offset;raw[off:off+len(replacement)]=replacement;return load_pe(bytes(raw))
 def owned(pe):
  code,g=bounds.bounded(pe,at,upper);assert len(code)==10044
 reject('truncated_MAP_upper',lambda:bounds.bounded(c,at,at+10043))
 reject('oversized_MAP_upper',lambda:bounds.bounded(c,at,at+50001))
 reject('wrong_frame_header',lambda:owned(changed(0,b'\x90')))
 reject('unsupported_opcode',lambda:owned(changed(9,b'\xcc')))
 reject('SEH_segment_access',lambda:owned(changed(9,bytes.fromhex('64a100000000'))))
 reject('external_tail',lambda:owned(changed(9,b'\xe9'+int(10044-14).to_bytes(4,'little',signed=True))))
 reject('indirect_jump',lambda:owned(changed(9,bytes.fromhex('ffe0'))))
 reject('branch_into_instruction',lambda:owned(changed(9,b'\xe9'+int(2-14).to_bytes(4,'little',signed=True))))
 reject('call_into_instruction',lambda:owned(changed(9,b'\xe8'+int(2-14).to_bytes(4,'little',signed=True))))
 reject('early_return_loses_owned_bytes',lambda:owned(changed(9,b'\xc3')))
 reject('unrelocated_image_immediate',lambda:owned(changed(9,b'\xb8'+at.to_bytes(4,'little'))))
 return checks
