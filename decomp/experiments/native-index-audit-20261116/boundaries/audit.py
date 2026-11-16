"""Reproduce native-only missing-boundary inventory; no index mutation or credit."""
from pathlib import Path
import bisect, hashlib, json, sys, re
from collections import Counter
ROOT=Path(__file__).resolve().parents[4]; D=ROOT/'decomp'; HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(D/'toolchain/c3'))
from address_link import load_pe, sha, decode, image_bytes, relocation_types
from graph_link import bounded_body
import capstone
from capstone.x86_const import X86_OP_IMM

def read(p): return json.loads(p.read_bytes())
def merge(rs):
 out=[]
 for a,b in sorted(rs):
  if not out or a>out[-1][1]:out.append([a,b])
  else:out[-1][1]=max(out[-1][1],b)
 return out

def diff(a,b):
 out=[]
 for lo,hi in a:
  for x,y in b:
   if y<=lo:continue
   if x>=hi:break
   if x>lo:out.append([lo,min(x,hi)])
   lo=max(lo,y)
   if lo>=hi:break
  if lo<hi:out.append([lo,hi])
 return out

def overlaps(ranges,other):
 return [[max(a,c),min(b,d)] for a,b in ranges for c,d in other if a<d and c<b]

def main():
 paths={'index':D/'reference/native_ranges.json','ledger':ROOT/'recovery/accepted.json','idr':ROOT/'derived/cossacks_idr.map','survey':HERE/'network-survey.json','metadata':D/'reference/delphi_metadata.json','exe':D/'game/cossacks.exe','graph':D/'toolchain/c3/graph_link.py','address':D/'toolchain/c3/address_link.py','seh':D/'toolchain/c3/recovery_seh.py','script':Path(__file__)}
 hashes={k:sha(p.read_bytes()) for k,p in paths.items()}; assert hashes['exe']=='1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
 index=read(paths['index'])['ranges']; ledger=read(paths['ledger']); assert hashes['index']==ledger['index_sha256'] and hashes['exe']==ledger['binary_sha256']
 global_index=merge((c['start'],c['end']) for x in index.values() for c in x['chunks']); rows=[]
 for q in ledger['functions']:
  outside=diff(merge(q['ranges']),global_index)
  if not outside:continue
  own_index=merge((x['start'],x['end']) for x in index.get(str(q['va']),{}).get('chunks',[]))
  conflict=[]
  for va,owner in index.items():
   if int(va)==q['va']:continue
   found=overlaps(q['ranges'],[(x['start'],x['end']) for x in owner['chunks']])
   if found: conflict.append({'root':int(va),'ranges':found})
  rows.append({'root_va':q['va'],'kind':'indexed_owner_outside_chunks' if own_index else 'missing_root_accepted_proof','full_proved_ranges':q['ranges'],'indexed_owner_ranges':own_index,'outside_all_index_ranges':outside,'outside_bytes':sum(b-a for a,b in outside),'other_index_owner_overlaps':conflict,'proof_sources':q['proof_sources']})
 assert sum(q['outside_bytes'] for q in rows)==ledger['source']['outside_index_bytes']
 proof_hashes={}
 for source in sorted({x for row in rows for x in row['proof_sources']}):
  path=ROOT/source.split(':',1)[0]
  if not path.is_file():path=D/source.split(':',1)[0]
  assert path.is_file(),source
  proof_hashes[source]=sha(path.read_bytes())
 survey=read(paths['survey']);native=load_pe(paths['exe'].read_bytes()); entries=[]
 idr_rows=[(name,int(va,16)) for name,va in re.findall(r'^\s*0001:[0-9a-fA-F]+\s+(\S+)_([0-9a-fA-F]{8})\s*$',paths['idr'].read_text(),re.M)]; idr_set=set(idr_rows)
 metadata=read(paths['metadata']); reloc=relocation_types(native); vmt={}
 for cls in metadata['classes']:
  for method in cls['virtual_methods']:
   at=method['address']; slot=cls['vmt']+method['offset']; header=cls['vmt_header']
   valid=(header==cls['vmt']-76 and int.from_bytes(image_bytes(native,header,4),'little')==cls['vmt'] and int.from_bytes(image_bytes(native,slot,4),'little')==at and reloc.get(slot)==3)
   if valid:vmt.setdefault(at,[]).append({'class':cls['name'],'vmt':cls['vmt'],'header':header,'slot':slot,'offset':method['offset'],'relocation':'HIGHLOW','header_self_pointer_verified':True,'slot_value_verified':True})
 pool=list(survey['entries']);seen={q['va'] for q in pool}; accepted_ranges=merge(r for row in ledger['functions'] for r in row['ranges'])
 idr_by_va={}
 for name,va in idr_rows:idr_by_va.setdefault(va,[]).append(name)
 for va in sorted(vmt):
  sec=native.get_section_by_rva(va-native.OPTIONAL_HEADER.ImageBase)
  if va in seen or not sec or not(sec.Characteristics & 0x20000000) or overlaps([[va,va+1]],global_index) or overlaps([[va,va+1]],accepted_ranges):continue
  names=idr_by_va.get(va,[]);pool.append({'va':va,'symbol':names[0] if names else None,'pool':'unindexed_vmt'})
 for q in pool:
  va=q['va'];assert q['symbol'] is None or (q['symbol'],va) in idr_set;entry={'root_va':va,'symbol':q['symbol'],'entry_evidence':'tracked IDR named entry; VMT evidence is recorded separately' if q['symbol'] else 'VMT entry only; no IDR name', 'pool':q.get('pool','network_survey'), 'idr_names':idr_by_va.get(va,[]),'vmt_entry_evidence':vmt.get(va,[]),'in_index':str(va) in index,'accepted_root':any(x['va']==va for x in ledger['functions'])}
  sec=native.get_section_by_rva(va-native.OPTIONAL_HEADER.ImageBase)
  if not sec or not(sec.Characteristics & 0x20000000):entry.update(status='deferred',reason='entry not in executable section');entries.append(entry);continue
  upper=min(va+4096,native.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize)
  try:
   code,fields=bounded_body(native,va,upper,profile='recovery',finally_handlers=(0x404d1c,));ins=decode(code,va)
   ext_jumps=[];calls=[];indirect=[]
   for i in ins:
    if i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP):
     imm=len(i.operands)==1 and i.operands[0].type==X86_OP_IMM
     if not imm:indirect.append(hex(i.address))
     elif i.group(capstone.CS_GRP_CALL):calls.append(hex(i.operands[0].imm & 0xffffffff))
     elif not va<=i.operands[0].imm<va+len(code):ext_jumps.append(hex(i.operands[0].imm & 0xffffffff))
   span=[[va,va+len(code)]];index_overlap=overlaps(span,global_index)
   accepted_overlap=[{'root_va':r['va'],'ranges':overlaps(span,r['ranges'])} for r in ledger['functions'] if overlaps(span,r['ranges'])]
   entry.update(status='deferred',reason='CFG profile closed under bounded search, but entry ownership, incoming edges, shared tails, external transfers and nonreturn call behavior require independent evidence',candidate_cfg={'range':span[0],'size':len(code),'sha256':sha(code),'code_hex':code.hex(),'profile':'graph_link.recovery','search_horizon':upper,'instruction_count':len(ins),'instructions':[{'va':i.address,'size':i.size,'mnemonic':i.mnemonic,'operands':i.op_str} for i in ins],'external_jumps':ext_jumps,'direct_calls':calls,'indirect_transfers':indirect,'index_overlaps':index_overlap,'accepted_overlaps':accepted_overlap,'other_idr_labels_in_span':[{'symbol':name,'va':at} for name,at in idr_rows if va<=at<va+len(code) and (name,at)!=(q['symbol'],va)]},proved_ranges=[])
  except (ValueError,AssertionError,KeyError,IndexError) as e:entry.update(status='deferred',reason='existing CFG profile did not close: '+str(e),proved_ranges=[])
  entries.append(entry)
 # Decode indexed instructions once; retain sorted direct targets and sites.
 strong=[q for q in entries if q.get('candidate_cfg') and q['vmt_entry_evidence']]
 ranges=sorted((q['candidate_cfg']['range'][0],q['candidate_cfg']['range'][1],q) for q in strong)
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 targets={};undecoded=[];scanned=0
 for va,owner in index.items():
  for chunk in owner['chunks']:
   a,b=chunk['start'],chunk['end']
   try: raw=image_bytes(native,a,b-a); ins=list(md.disasm(raw,a))
   except ValueError:undecoded.append([a,b]);continue
   if sum(i.size for i in ins)!=len(raw):undecoded.append([a,b]);continue
   scanned+=len(raw)
   for i in ins:
    if (i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP)) and len(i.operands)==1 and i.operands[0].type==X86_OP_IMM:
     target=i.operands[0].imm & 0xffffffff
     targets.setdefault(target,[]).append({'instruction_va':i.address,'target':target,'indexed_owner':int(va)})
 target_keys=sorted(targets);vmt_keys=sorted(vmt)
 for lo,hi,q in ranges:
  c=q['candidate_cfg']; inner_vmt=[{'va':at,'slots':vmt[at]} for at in vmt_keys[bisect.bisect_right(vmt_keys,lo):bisect.bisect_left(vmt_keys,hi)]]
  refs=[dict(x,into_interior=(t!=lo)) for t in target_keys[bisect.bisect_left(target_keys,lo):bisect.bisect_left(target_keys,hi)] for x in targets[t]];interior=[x for x in refs if x['into_interior']]
  q['indexed_incoming_scan']={'scanned_bytes':scanned,'undecoded_chunks':undecoded,'direct_transfers':refs,'vmt_entries_into_interior':inner_vmt,'scope':'Frozen indexed chunks only; unindexed code and undecoded chunks are not covered.'}
  if q['idr_names'] and not any(c[k] for k in ('external_jumps','index_overlaps','accepted_overlaps','other_idr_labels_in_span')) and not interior and not inner_vmt:
   if not c['direct_calls'] and not c['indirect_transfers']:
    q['status']='proposed_vmt_cfg_owner';q['reason']='Validated VMT entry and complete contiguous terminal CFG; no calls, external jumps, known overlaps, or observed interior entry. Unindexed incoming references remain unknown.'
   else:
    q['status']='conditional_vmt_cfg_candidate';q['reason']='Validated VMT entry and contiguous terminal CFG without known conflicts; proposed extent is conditional on the listed direct and indirect calls returning. Nonreturn behavior and unindexed incoming references remain unresolved.'
 # Reject both sides of overlapping candidate extents, including when one side
 # had already been deferred for a different reason.
 closed=sorted((q['candidate_cfg']['range'][0],q['candidate_cfg']['range'][1],q) for q in entries if 'candidate_cfg' in q)
 for i,(a,b,q) in enumerate(closed):
  for c,d,r in closed[i+1:]:
   if c>=b:break
   if a<d:
    q.setdefault('candidate_extent_conflicts',[]).append({'root_va':c,'range':[max(a,c),min(b,d)]})
    r.setdefault('candidate_extent_conflicts',[]).append({'root_va':a,'range':[max(a,c),min(b,d)]})
 for q in entries:
  if q.get('candidate_extent_conflicts') and q['status'] in ('proposed_vmt_cfg_owner','conditional_vmt_cfg_candidate'):
   q['status']='deferred';q['reason']='Candidate CFG extent overlaps another candidate owner; resolve aliases/shared tails before proposing ownership.'
 report={'schema':1,'input_sha256':hashes,'accepted_proof_source_sha256':proof_hashes,'capstone_version':capstone.__version__,'method':'Accepted ledger range differences against union of frozen index chunks; search horizon is a limit, not a boundary. All executable VMT roots outside accepted and index were examined, alongside the network survey. Survey IDR names alone cannot establish function extent. No native candidates promoted on decoder closure alone.','accepted_outside':{'entries':rows,'outside_bytes':sum(q['outside_bytes'] for q in rows),'kind_counts':dict(Counter(q['kind'] for q in rows))},'candidates':entries,'candidate_pool_counts':dict(Counter(q['pool'] for q in entries)),'candidate_status_counts':dict(Counter(q['status'] for q in entries))}
 proposal={'schema':1,'status':'review_only_not_applied','input_sha256':hashes,'ranges':[{'root_va':q['root_va'],'kind':q['kind'],'ranges':q['outside_all_index_ranges'],'proof_sources':q['proof_sources'],'other_index_owner_overlaps':q['other_index_owner_overlaps']} for q in rows], 'new_native_candidates':[{'root_va':q['root_va'],'range':q['candidate_cfg']['range'],'status':q['status'],'reason':q['reason']} for q in entries if q['status'] in ('proposed_vmt_cfg_owner','conditional_vmt_cfg_candidate')], 'rule':'Existing accepted proof ranges are evidence for an owner-aware extension after independent ownership/conflict audit; VMT/CFG proposed owners and conditional call-dependent candidates are review proposals, not source credit; unindexed incoming completeness remains unknown.'}
 for name,value in [('report.json',report),('index-extension-proposal.json',proposal)]: (HERE/name).write_text(json.dumps(value,indent=2,sort_keys=True)+'\n',encoding='utf8')
 print(json.dumps({'accepted_entries':len(rows),'outside_bytes':report['accepted_outside']['outside_bytes'],'kinds':report['accepted_outside']['kind_counts'],'candidates':len(entries),'status':report['candidate_status_counts']}))
if __name__=='__main__':main()
