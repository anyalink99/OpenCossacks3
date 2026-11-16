import csv,hashlib,json,struct,re
import capstone,pefile
assert capstone.__version__ == "5.0.7"
from pathlib import Path
from collections import Counter
R=Path(__file__).resolve().parents[4]
physical='decomp/experiments/native-index-audit-20261116/physical/report/physical-ranges.csv'
binary='decomp/game/cossacks.exe'
blob=(R/binary).read_bytes()
assert hashlib.sha256(blob).hexdigest()=='1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
rows=[r for r in csv.DictReader((R/physical).open()) if r['physical_kind']=='executable_unresolved']
# Scan 32-bit values once; a pointer to the first character independently supports use.
refs=Counter(struct.unpack_from('<I',blob,i)[0] for i in range(len(blob)-3))
regions=[]
def add(a,b,va,kind,status,evidence):
 if a<b: regions.append(dict(file_start=a,file_end=b,va_start=va,kind=kind,status=status,evidence=evidence))
for row in rows:
 a,b=int(row['file_start'],16),int(row['file_end'],16); v=int(row['va_start'],16); cursor=a; i=a
 while i+13<=b:
  # Delphi 7 static AnsiString: signed refcount -1, length, bytes, NUL.
  if blob[i:i+4]==b'\xff\xff\xff\xff':
   n=struct.unpack_from('<I',blob,i+4)[0]; end=i+9+n; charva=v+i-a+8
   if 4<=n<=512 and end<=b and blob[end-1]==0 and all(32<=x<=126 or x in (9,10,13) for x in blob[i+8:end-1]) and refs[charva]>=1:
    add(cursor,i,v+cursor-a,'unknown','unresolved',{'section':row['section'],'basis':'physical audit unresolved; no established semantic extent'})
    add(i,end,v+i-a,'delphi_ansistring','structural_candidate',{'basis':'refcount -1, bounded length, printable payload, NUL, and at least one matching little-endian pointer value in image','length':n,'pointer_value_occurrences':refs[charva],'text':blob[i+8:end-1].decode('ascii')})
    cursor=end;i=end;continue
  i+=1
 add(cursor,b,v+cursor-a,'unknown','unresolved',{'section':row['section'],'basis':'physical audit unresolved; no established semantic extent'})
# Merge only contiguous unknown rows with identical section, evidence and VA mapping.
merged=[]
for r in regions:
 if merged and r['kind']=='unknown' and merged[-1]['kind']=='unknown' and merged[-1]['file_end']==r['file_start'] and merged[-1]['va_start']+merged[-1]['file_end']-merged[-1]['file_start']==r['va_start'] and merged[-1]['evidence']==r['evidence']:
  merged[-1]['file_end']=r['file_end']
 else: merged.append(r)
regions=merged
assert blob[0xb395c:0xb3969]==b'glBlendColor\0'
metadata=json.loads((R/'decomp/reference/delphi_metadata.json').read_text())
assert any(x['address']==0x77cc40 and x['name']=='TXTerrainBorders.vmt[38]' for x in metadata['entrypoints'])
assert blob[0x37c040:0x37c043]==bytes.fromhex('558bec')
cls=next(x for x in metadata['classes'] if x['name']=='TXTerrainBorders')
vmt=cls['vmt']; assert struct.unpack_from('<I',blob,vmt-0x400c00-76)[0]==vmt
assert struct.unpack_from('<I',blob,vmt-0x400c00+38*4)[0]==0x77cc40
index=json.loads((R/'decomp/reference/native_ranges.json').read_text())
chunks=[c for x in index['ranges'].values() for c in x['chunks'] if c['start']<=0x4b03d0<c['end']]
assert len(chunks)==1
chunk=chunks[0]; decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
instructions={i.address:i for i in decoder.disasm(blob[chunk['start']-0x400c00:chunk['end']-0x400c00],chunk['start'])}

# Two narrowly bounded byte observations, not function extents.
overrides=[(0x37c040,0x37c043,'vmt_entry_prefix','evidenced',{'basis':'Delphi metadata VMT slot TXTerrainBorders.vmt[38] targets VA 0x77cc40; bytes decode as push ebp; mov ebp,esp','bytes_hex':blob[0x37c040:0x37c043].hex()})]
for a,b,kind,status,evidence in overrides:
 for j,r in enumerate(regions):
  if r['file_start']<=a and b<=r['file_end']:
   assert r['kind']=='unknown'
   start,end,va=r['file_start'],r['file_end'],r['va_start']; replacement=[]
   if start<a: replacement.append({**r,'file_end':a})
   replacement.append(dict(file_start=a,file_end=b,va_start=va+a-start,kind=kind,status=status,evidence=evidence))
   if b<end: replacement.append({**r,'file_start':b,'va_start':va+b-start})
   regions[j:j+1]=replacement;break
 else: raise AssertionError('override outside unresolved range')
# Confirm the static wrapper forwards EAX to the PE import wglGetProcAddress.
pe=pefile.PE(data=blob,fast_load=False)
assert any(d.dll.lower()==b'opengl32.dll' and any(i.address==0x907bbc and i.name==b'wglGetProcAddress' for i in d.imports) for d in pe.DIRECTORY_ENTRY_IMPORT)
assert blob[0xaf6fc:0xaf703]==bytes.fromhex('50e83afcffffc3')
assert blob[0xaf33c:0xaf342]==bytes.fromhex('ff25bc7b9000')
# Bounded GL-name run, anchored by 1114 calls in the adjacent indexed owner.
start,end=0xb395c,0xb98a4
for j,r in enumerate(regions):
 if r['file_start']==start and r['file_end']==end:
  parts=[];pos=start
  while pos<end:
   m=re.match(rb'(?:w?gl)[A-Za-z0-9_]+\x00',blob[pos:end]);assert m
   name=m.group(); va=pos+0x400c00
   site=blob.find(struct.pack('<I',va));assert site>=1 and blob[site-1]==0xb8 and blob[site+4]==0xe8
   target=site+9+struct.unpack_from('<i',blob,site+5)[0]+0x400c00;assert target==0x4b02fc
   instruction_va=site-1+0x400c00
   assert chunk['start']<=instruction_va and instruction_va+10<=chunk['end']
   mov=instructions[instruction_va];call=instructions[instruction_va+5]
   assert mov.mnemonic=='mov' and mov.op_str==f'eax, 0x{va:x}' and mov.size==5
   assert call.mnemonic=='call' and call.op_str=='0x4b02fc' and call.size==5
   finish=pos+len(name)
   parts.append(dict(file_start=pos,file_end=finish,va_start=va,kind='opengl_symbol_name',status='evidenced',evidence={'basis':'NUL-terminated API name; indexed code loads address into EAX, wrapper forwards it to imported opengl32.dll!wglGetProcAddress','name':name[:-1].decode('ascii'),'reference_file_offset':site-1}))
   aligned=(finish+3)&~3
   if finish<aligned: parts.append(dict(file_start=finish,file_end=aligned,va_start=finish+0x400c00,kind='unknown',status='unresolved',evidence={'section':'CODE','basis':'zero bytes between aligned names; padding role not established'}))
   pos=aligned
  assert pos==end and sum(x['kind']=='opengl_symbol_name' for x in parts)==1114
  regions[j:j+1]=parts;break
else: raise AssertionError('GL run outside unresolved range')
assert sum(r['file_end']-r['file_start'] for r in regions)==1391542
assert all(x['file_end']<=y['file_start'] for x,y in zip(regions,regions[1:]))
summary=dict(total_bytes=1391542,classified_observation_bytes=sum(r['file_end']-r['file_start'] for r in regions if r['kind']!='unknown'),unresolved_bytes=sum(r['file_end']-r['file_start'] for r in regions if r['kind']=='unknown'),identified_region_count=sum(r['kind']!='unknown' for r in regions),evidenced_identified_bytes=sum(r['file_end']-r['file_start'] for r in regions if r['status']=='evidenced'),hypothesis_bytes=sum(r['file_end']-r['file_start'] for r in regions if r['status']=='structural_candidate'),uncovered_bytes=0)
out=Path(__file__).parent
report=dict(input_sha256={p:hashlib.sha256((R/p).read_bytes()).hexdigest() for p in [physical,binary,'decomp/reference/delphi_metadata.json','decomp/reference/native_ranges.json','decomp/experiments/native-index-completion-20261116/regions/analyze.py']},regions=regions,summary=summary)
(out/'report.json').write_text(json.dumps(report,separators=(',',':'))+'\n',encoding='utf-8')
with (out/'regions.csv').open('w',newline='',encoding='utf-8') as f:
 w=csv.DictWriter(f,fieldnames=['file_start','file_end','va_start','kind','status','evidence']);w.writeheader()
 for r in regions:w.writerow({**r,'evidence':json.dumps(r['evidence'],ensure_ascii=True,sort_keys=True)})
print(summary)
