from pathlib import Path
import bisect, hashlib, json, subprocess, sys
from collections import Counter
ROOT=Path(__file__).resolve().parents[4]; D=ROOT/'decomp'; HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(D/'toolchain/c3'))
from address_link import load_pe, decode, image_bytes
from graph_link import bounded_body
import capstone
from capstone.x86_const import X86_OP_IMM

def sha(b): return hashlib.sha256(b).hexdigest()
def main():
 paths=['decomp/experiments/native-index-audit-20261116/entries/entries.json','decomp/experiments/native-index-audit-20261116/boundaries/report.json','decomp/game/cossacks.exe','decomp/reference/native_ranges.json','decomp/toolchain/c3/graph_link.py','decomp/toolchain/c3/address_link.py','decomp/toolchain/c3/recovery_seh.py','decomp/experiments/native-index-completion-20261116/entries/analyze.py']
 hashes={p:sha((ROOT/p).read_bytes()) for p in paths}
 blob=subprocess.check_output(['git','show','89952c674c9aa283f433afc452bc097f1c62bf18:decomp/reference/native_index_v2.json'],cwd=ROOT)
 index=json.loads(blob); audit=json.loads((ROOT/paths[0]).read_bytes()); previous=json.loads((ROOT/paths[1]).read_bytes())
 prior={r['root_va'] for r in previous['candidates']}; rows=index['rows']; keys=sorted(r['va'] for r in rows)
 known=sorted((c['start'],c['end'],r['va']) for r in rows for c in r['ranges']) + sorted((c[0],c[1],r['va']) for r in rows for c in r['candidate_ranges'])
 records=audit['records']; pe=load_pe((ROOT/paths[2]).read_bytes()); out=[]
 for r in rows:
  va=r['va']
  if r['ownership_status']!='unbounded_entry' or va in prior: continue
  refs=[records[i] for i in r.get('evidence',{}).get('observations',{}).get('record_ids',[])]
  e={'va':va,'status':'deferred','reason':'','candidate_ranges':[],'evidence':{'audit_records':refs,'unresolved_incoming':'No complete incoming-edge scan; unindexed code, shared tails and indirect transfers remain unknown.'}}
  sec=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
  if not sec or not sec.Characteristics & 0x20000000:
   e['reason']='Entry is outside executable sections.';out.append(e);continue
  nextpos=bisect.bisect_right(keys,va); upper=min(va+4096,pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize,keys[nextpos] if nextpos<len(keys) else va+4096)
  try:
   code,_=bounded_body(pe,va,upper,profile='recovery',finally_handlers=(0x404d1c,));ins=decode(code,va); end=va+len(code)
   conflicts=[{'owner':o,'range':[max(va,a),min(end,b)]} for a,b,o in known if a<end and va<b]
   calls=[]; transfers=[]
   for i in ins:
    if i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP):
     immediate=len(i.operands)==1 and i.operands[0].type==X86_OP_IMM
     item={'site':i.address,'target':(i.operands[0].imm & 0xffffffff) if immediate else None,'kind':i.mnemonic}
     if i.group(capstone.CS_GRP_CALL):calls.append(item)
     elif not immediate or not va<=item['target']<end:transfers.append(item)
   e['candidate_ranges']=[[va,end]];e['evidence'].update(code_sha256=sha(code),profile='graph_link.recovery',search_horizon=upper,direct_and_indirect_calls=calls,external_or_indirect_jumps=transfers,known_extent_conflicts=conflicts)
   e['reason']='Decoder CFG closure is a candidate only; entry ownership, incoming edges, shared tails and semantic nonreturn behavior remain unresolved.'
  except (ValueError,AssertionError,KeyError,IndexError) as ex:
   e['reason']='Recovery CFG did not close within the next known entry or search horizon: '+str(ex)
  out.append(e)
 # Conflicts between all newly observed candidate extents.
 spans=sorted((x['candidate_ranges'][0][0],x['candidate_ranges'][0][1],x) for x in out if x['candidate_ranges'])
 for j,(a,b,x) in enumerate(spans):
  for c,d,y in spans[j+1:]:
   if c>=b: break
   x['evidence'].setdefault('new_candidate_conflicts',[]).append(y['va']);y['evidence'].setdefault('new_candidate_conflicts',[]).append(x['va'])
 # Decode each frozen indexed chunk once; absence outside this scope is unknown.
 frozen=json.loads((ROOT/'decomp/reference/native_ranges.json').read_bytes())['ranges']
 starts=[a for a,b,x in spans]; scanned=0; undecoded=[]
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
 for owner,body in frozen.items():
  for chunk in body['chunks']:
   a,b=chunk['start'],chunk['end']
   try: raw=image_bytes(pe,a,b-a); instructions=list(md.disasm(raw,a))
   except ValueError: undecoded.append([a,b]);continue
   if sum(i.size for i in instructions)!=len(raw): undecoded.append([a,b]);continue
   scanned+=len(raw)
   for i in instructions:
    if not (i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP)) or len(i.operands)!=1 or i.operands[0].type!=X86_OP_IMM: continue
    target=i.operands[0].imm & 0xffffffff
    # Overlapping spans can exist; inspect all starts preceding the target.
    for j in range(bisect.bisect_right(starts,target)-1,-1,-1):
     lo,hi,x=spans[j]
     if target-lo>4096: break
     if lo<=target<hi:
      x['evidence'].setdefault('indexed_incoming',[]).append({'site':i.address,'target':target,'owner':int(owner),'kind':'call' if i.group(capstone.CS_GRP_CALL) else 'jump','interior':target!=lo})
 for x in out:
  ev=x['evidence']; refs=ev.get('indexed_incoming',[])
  independent=any(q['kind']=='call' and not q['interior'] for q in refs)
  idr=any(q['source']=='idr' and q.get('valid_name') for q in ev['audit_records'])
  interior=any(q['interior'] for q in refs)
  if x['candidate_ranges'] and independent and idr and not interior and not ev.get('known_extent_conflicts') and not ev.get('new_candidate_conflicts') and not ev.get('external_or_indirect_jumps'):
   if not ev['direct_and_indirect_calls']:
    x['status']='proposed_direct_entry_cfg_owner';x['reason']='Independent indexed direct call and IDR entry with closed CFG, no calls or external jumps and no observed known conflict; unindexed incoming edges and shared tails remain unresolved.'
   else:
    x['status']='conditional_direct_entry_cfg_candidate';x['reason']='Independent indexed direct call and IDR entry with closed CFG and no observed known conflict; extent depends on call return semantics; unindexed incoming edges and shared tails remain unresolved.'
 report={'input_sha256':hashes,'base_index_provenance':{'commit':'89952c674c9aa283f433afc452bc097f1c62bf18','path':'decomp/reference/native_index_v2.json','sha256':sha(blob)},'entries':out,'summary':{'examined':len(out),'closed_candidates':len(spans),'status_counts':dict(Counter(x['status'] for x in out)),'proved_ranges':0,'indexed_incoming_scanned_bytes':scanned,'indexed_incoming_undecoded_chunks':undecoded}}
 (HERE/'report.json').write_text(json.dumps(report,separators=(',',':'))+'\n',encoding='utf8');print(json.dumps(report['summary']))
if __name__=='__main__':main()

