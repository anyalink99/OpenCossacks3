"""Full stock-runtime span identities plus the exact constructor exception ABI.

No helper is installed or credited. Existing masked catalog entries only supply
names/addresses; every byte outside address fields and every field layout must
match a fresh complete MAP span and have one native correspondence. Critical
frame stores and handler+5 continuation are checked explicitly.
"""
import importlib.util,json
from pathlib import Path
from address_link import image_bytes,decode,address_fields,sha,LinkFailure
EXP=Path(__file__).resolve().parent;D=EXP.parents[1]
spec=importlib.util.spec_from_file_location('_mnemonic_stock_normalized',D/'experiments/save-replay-01/runtime_identity.py')
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
SPECS=[('System.@ClassCreate',0x4048ec,77),('System.@AfterConstruction',0x404944,14),('System.@HandleAnyException',0x404a68,300)]

def unique(code,at,c,n,target):
 key,layout=old.normalized(c,code,at);raw=image_bytes(n,target,len(code));other,fields=old.normalized(n,raw,target)
 if(key,layout)!=(other,fields):raise LinkFailure('constructor_full_runtime_span_differs',hex(target))
 masked=set()
 for f in address_fields(decode(code,at),at,c):
  if not(at<=f.target<at+len(code))or not f.relative:masked.update(range(f.offset,f.offset+f.width))
 runs=[];begin=0
 for pos in range(len(code)+1):
  if pos==len(code)or pos in masked:
   if pos>begin:runs.append((begin,code[begin:pos]))
   begin=pos+1
 offset,needle=max(runs,key=lambda q:len(q[1]));assert len(needle)>=8
 candidates=set()
 for section in n.sections:
  if not section.Characteristics&0x20000000:continue
  data=section.get_data();hit=data.find(needle)
  while hit>=0:
   address=n.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+hit-offset
   if address>=n.OPTIONAL_HEADER.ImageBase+section.VirtualAddress:
    try:
     candidate=image_bytes(n,address,len(code))
     if old.normalized(n,candidate,address)==(key,layout):candidates.add(address)
    except ValueError:pass
   hit=data.find(needle,hit+1)
 if candidates!={target}:raise LinkFailure('constructor_runtime_span_not_unique',str(sorted(candidates)))
 return dict(compiled_sha256=sha(code),native_sha256=sha(raw),normalized_sha256=sha(key),field_layout=[list(q)for q in layout],unique_native_correspondence=True,source_credit=0)

def verify(c,n,names,entries):
 rows=[]
 for symbol,target,size in SPECS:
  at=names[symbol];upper=min(q['address']for q in entries if q['segment']==1 and q['address']>at)
  assert upper-at==(size+3)//4*4,(symbol,upper-at,size)
  code=image_bytes(c,at,size)
  if symbol!='System.@HandleAnyException':assert code[-1]==0xc3,(symbol,'complete return suffix')
  # The already certified300-byte AnyException MAP span includes its two-byte
  # alignment suffix. Preserve it in full; it is an ABI span, not body credit.
  row=dict(symbol=symbol,compiled_va=at,native_va=target,size=size,map_upper=upper,compiled_code=code.hex(),native_code=image_bytes(n,target,size).hex())
  row.update(unique(code,at,c,n,target));rows.append(row)
 # Full77-byte ClassCreate: sixteen caller-reserved bytes, saved EBP/self,
 # installed handler41 and exception continuation46, not an ordinary tail JMP.
 for pe,at,any_except in[(c,names['System.@ClassCreate'],names['System.@HandleAnyException']),(n,0x4048ec,0x404a68)]:
  code=image_bytes(pe,at,77)
  assert code[12:16]==bytes.fromhex('8d4c2410')and code[21:24]==bytes.fromhex('896908')
  assert code[31:37]==bytes.fromhex('89410c64890a')
  assert int.from_bytes(code[27:31],'little')==at+41
  ins,=decode(code[41:46],at+41);assert ins.mnemonic=='jmp'and ins.op_str==hex(any_except)
  assert code[46:50]==bytes.fromhex('8b44242c')and code[-1]==0xc3
 prior_path=D/'experiments/ds-stream-growth-20261117/proof.json';prior=json.loads(prior_path.read_bytes())
 identity,=[q for q in prior['runtime_identity']if q['role']=='any_except']
 assert identity['resume_delta']==5 and identity['source_credit']is False
 assert identity['native_span_sha256']==rows[2]['native_sha256']
 return dict(spans=rows,constructor_frame_bytes=16,handler_offset=41,implicit_resume_offset=46,saved_self_offset=12,saved_ebp_offset=8,prior_resume_report='experiments/ds-stream-growth-20261117/proof.json',prior_resume_sha256=sha(prior_path.read_bytes()),catalog_masks_used_as_proof=False,source_credit=0)
