from pathlib import Path
import bisect, collections, csv, hashlib, json, re, struct
ROOT=Path(__file__).resolve().parents[4]; HERE=Path(__file__).resolve().parent
paths={'idr':'derived/cossacks_idr.map','index':'decomp/reference/native_ranges.json','ledger':'recovery/accepted.json','metadata':'decomp/reference/delphi_metadata.json','links':'decomp/reference/metadata_links.json','pe':'decomp/reference/pe_inventory.json','claims':str((HERE/'active-claims.json').relative_to(ROOT))}
def read(k):return (ROOT/paths[k]).read_bytes()
def sha(b):return hashlib.sha256(b).hexdigest()
def js(k):return json.loads(read(k))
idx=js('index');ledger=js('ledger');meta=js('metadata');links=js('links');pe=js('pe');claims=js('claims')
assert sha(read('index'))==ledger['index_sha256'] and meta['input_sha256']==links['input_sha256']==pe['input_sha256']==ledger['binary_sha256']
exe=(ROOT/'decomp/game/cossacks.exe').read_bytes();assert sha(exe)==ledger['binary_sha256'];peoff=struct.unpack_from('<I',exe,0x3c)[0];assert exe[peoff:peoff+4]==b'PE\0\0';secbase=peoff+24+struct.unpack_from('<H',exe,peoff+20)[0];rawsections=[]
for i in range(struct.unpack_from('<H',exe,peoff+6)[0]):
 off=secbase+40*i;vs,rva,sz,raw=struct.unpack_from('<IIII',exe,off+8);rawsections.append((pe['image_base']+rva,sz,raw))
def ptr32(va):
 for start,sz,raw in rawsections:
  if start<=va and va+4<=start+sz:return struct.unpack_from('<I',exe,raw+va-start)[0]
 return None
class Spans:
 def __init__(self,rows):
  self.rows=sorted(rows,key=lambda x:x[0]);self.starts=[x[0] for x in self.rows];self.maxend=[];m=0
  for a,b,v in self.rows:m=max(m,b);self.maxend.append(m)
 def at(self,x):
  i=bisect.bisect_right(self.starts,x)-1;out=[]
  while i>=0 and self.maxend[i]>x:
   a,b,v=self.rows[i]
   if a<=x<b:out.append(v)
   i-=1
  return sorted(set(out),key=str)
indexrows=[];envelopes=[]
for va,q in idx['ranges'].items():
 chunks=q['chunks'];indexrows.extend((x['start'],x['end'],int(va)) for x in chunks)
 if len(chunks)>1:envelopes.append((min(x['start'] for x in chunks),max(x['end'] for x in chunks),int(va)))
I=Spans(indexrows);G=Spans(envelopes);A=Spans([(a,b,q['va']) for q in ledger['functions'] for a,b in q['ranges']]);C=Spans([(a,b,x['id']) for x in claims['claims'] for t in x['targets'] for a,b in t['ranges']]); exact={int(v) for v in idx['ranges']}; acc_exact={q['va'] for q in ledger['functions']}
sections=pe['sections']; exports=pe.get('exports',[])
if isinstance(exports,dict):exports=exports.get('symbols',[])
export_addrs={q.get('address') for q in exports if isinstance(q,dict)}
linkby={q['address']:q for q in links['entrypoints']}; linkindex={q['address']:i for i,q in enumerate(links['entrypoints'])};
assert collections.Counter((q['address'],q['kind'],q.get('name'),q.get('unit')) for q in meta['entrypoints']) == collections.Counter((f['address'],f['kind'],f.get('name'),f.get('unit')) for q in links['entrypoints'] for f in q['facts'])
evidence=collections.defaultdict(collections.Counter)
for q in meta['entrypoints']:evidence[q['address']][q['kind']]+=1
for cl in meta['classes']:
 for q in cl['virtual_methods']:evidence[q['address']]['vmt_virtual']+=1
rows=[]; idr_count=0
pat=re.compile(r'^\s*([0-9A-Fa-f]{4}):([0-9A-Fa-f]{8})\s+(.+?)\s*$'); suffix=re.compile(r'^(.*?)_([0-9A-Fa-f]{8})$')
def add(kind,addr,name,source,**extra):
 chunks=I.at(addr);accepted=A.at(addr);gap=G.at(addr) if not chunks else [];section=next((q for q in sections if q['address']<=addr<q['address']+max(q['virtual_size'],q['raw_size'])),None)
 valid=extra.get('valid_name',True)
 if not valid or addr<=0:classification='invalid_name_or_address'
 elif addr in exact:classification='exact_indexed_entry'
 elif chunks:classification='interior_indexed_chunk_possible_alias'
 elif gap:classification='indexed_gap'
 elif accepted:classification='accepted_outside_index_owner'
 elif section and section['flags']&0x20000000:classification='mapped_executable_unindexed_candidate'
 else:classification='non_exec_or_unmapped'
 e=evidence.get(addr,{});link=linkby.get(addr)
 rows.append(dict(record_id=len(rows),source=source,kind=kind,address=addr,address_hex=f'{addr:08X}',name=name,classification=classification,index_owners=chunks,index_gap_owners=gap,accepted_owners=accepted,accepted_exact=addr in acc_exact,active_claims=C.at(addr),section=section['name'] if section else None,metadata_kinds=dict(e),metadata_link_fact_count=len(link['facts']) if link else 0,metadata_link_index=linkindex.get(addr),export_entry=addr in export_addrs,**extra))
for line_no,line in enumerate(read('idr').decode('latin1').splitlines(),1):
 m=pat.match(line)
 if not m:continue
 idr_count+=1;seg=int(m[1],16);offset=int(m[2],16);label=m[3];t=suffix.match(label);valid=bool(t);addr=int(t[2],16) if t else (pe['image_base']+0x1000+offset if seg==1 else 0)
 add('idr_label',addr,t[1] if t else label,'idr',source_line=line_no,segment=seg,offset=offset,valid_name=valid,offset_consistent=(addr==pe['image_base']+0x1000+offset) if seg==1 else None)
for i,q in enumerate(meta['entrypoints']):add(q['kind'],q['address'],q.get('name') or '', 'delphi_metadata.entrypoints',source_index=i,unit=q.get('unit'))
for i,cl in enumerate(meta['classes']):
 for j,q in enumerate(cl['virtual_methods']):
  slot_va=cl['vmt']+q['offset'];self_ok=(cl['vmt_header']==cl['vmt']-76 and ptr32(cl['vmt_header'])==cl['vmt']);slot_ok=ptr32(slot_va)==q['address'];add('vmt_virtual',q['address'],f"{cl['name']}.vmt[{q['offset']}]",'delphi_metadata.classes.virtual_methods',source_index=i,slot_index=j,unit=cl.get('unit'),vmt=cl['vmt'],slot_va=slot_va,vmt_self_pointer_verified=self_ok,slot_bytes_verified=slot_ok)
assert len({r['record_id'] for r in rows})==len(rows) and sum(r['source']=='idr' for r in rows)==idr_count and sum(r['source']=='delphi_metadata.entrypoints' for r in rows)==len(meta['entrypoints']) and sum(r['source']=='delphi_metadata.classes.virtual_methods' for r in rows)==sum(len(q['virtual_methods']) for q in meta['classes'])
# Independent interval sanity checks include exact, interior, endpoint and known camera outside-index owner.
assert I.at(0x407940) and 0x407940 in exact and 0x407940 in I.at(0x407940+1)
assert A.at(0x7a6430) and 0x7a6430 not in exact and not I.at(0x7a6430)
first=indexrows[0];assert first[2] in I.at(first[0]) and first[2] in I.at(first[1]-1)
counts=collections.Counter(r['classification'] for r in rows);summary={'schema':1,'binary_sha256':ledger['binary_sha256'],'frozen_index_sha256':ledger['index_sha256'],'inputs_sha256':{k:sha(read(k)) for k in paths},'records':len(rows),'idr_records':idr_count,'idr_offset_mismatches':[dict(source_line=r['source_line'],name=r['name'],address=r['address'],offset=r['offset']) for r in rows if r['source']=='idr' and r['offset_consistent'] is False],'metadata_entry_records':len(meta['entrypoints']),'vmt_slot_records':sum(len(q['virtual_methods']) for q in meta['classes']),'distinct_addresses':len({r['address'] for r in rows}),'distinct_addresses_by_classification':{k:len({r['address'] for r in rows if r['classification']==k}) for k in sorted(counts)},'classifications':dict(sorted(counts.items())),'vmt_slot_bytes_verified':sum(r['slot_bytes_verified'] for r in rows if r['source']=='delphi_metadata.classes.virtual_methods'),'vmt_header_self_verified':sum(r['vmt_self_pointer_verified'] for r in rows if r['source']=='delphi_metadata.classes.virtual_methods'),'active_claim_count':len(claims['claims']),'active_claim_remote_main':claims['remote_main'],'limitations':'Labels and metadata slots are observations, not proved function entries or lengths; envelope gaps can overlap owners. Claims reflect snapshot only.'}
(HERE/'entries.json').write_text(json.dumps({'summary':summary,'records':rows},ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')
with (HERE/'entries.csv').open('w',encoding='utf-8',newline='') as f:
 fields=list(dict.fromkeys(k for row in rows for k in row));w=csv.DictWriter(f,fieldnames=fields,extrasaction='ignore');w.writeheader()
 for row in rows:w.writerow({k:json.dumps(row.get(k),ensure_ascii=False,separators=(',',':')) if isinstance(row.get(k),(list,dict)) else row.get(k) for k in fields})
(HERE/'summary.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False)+'\n',encoding='utf-8');print(json.dumps(summary,indent=2))
