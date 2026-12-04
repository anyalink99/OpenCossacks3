"""Fresh proof, interval ownership and installed-layer check of the InitWinColors source revision (no credit).

    python decomp/experiments/glscene-bitmap-wincolors-20261203/verify.py            # check
    python decomp/experiments/glscene-bitmap-wincolors-20261203/verify.py --freeze   # first install only

Source revision v1 (tools/recovery_source_revision.py): the accepted row 0x8919C4 of glscene-bitmap-44 is installed
again with the identical interval from the layer pascal-bitmap-wincolors, whose C3ColorSlots declares the 25 colour
vectors as GLScene's writable typed constants. Besides the byte-exact body this proves that each of the 25 compiled
indirection cells read by the body holds the address of its named typed constant C3ColorSlots.clr* (MAP), that the
16 compiled bytes of that constant equal the native vector at the native cell's value, and that corrupting either side
is rejected.
"""
import argparse,copy,json,struct,sys
if sys.flags.optimize:raise RuntimeError('WinColors revision requires enabled assertions')
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(EXP));import build
from address_link import image_bytes,sha,load_pe,replay_link,relocation_types
COUNT,BYTES=1,811
REVISES={(build.REVISES,build.TARGET[1])}
PROOF='decomp/experiments/glscene-bitmap-wincolors-20261203/proof.json'
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True,default=vars)+'\n').encode()
u32=lambda pe,at:struct.unpack('<I',image_bytes(pe,at,4))[0]

def link_proof(q):
 return {k:q[k]for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']}|{'schema':1,'native_va':q['va']}

def prepare(r,c,n,index):
 rows=r['functions'];assert len(rows)==COUNT and all(q['status']=='MATCH'for q in rows)
 for q in rows:
  code=bytes.fromhex(q['code']);raw=bytes.fromhex(q['native']);assert len(code)==len(raw)==q['size']
  q.update(map_symbol=q['symbol'],name=q['symbol'].split('.',1)[1],status='full_pascal_exact',compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in build.p.decode(code,q['compiled_va'])],compiled_finally_handlers=[])
  chunks=index['ranges'][str(q['va'])]['chunks'];assert all(q['va']<=x['start']<x['end']<=q['va']+q['size']for x in chunks)
  q.update(native_chunks=chunks,indexed_bytes=sum(x['end']-x['start']for x in chunks));q['outside_index_bytes']=q['size']-q['indexed_bytes']
  assert replay_link(code,q['compiled_va'],c,q['va'],link_proof(q))==raw
 assert sum(q['size']for q in rows)==BYTES
 return rows

def colour_constants(c,n,names):
 """Each compiled cell -> its MAP typed constant (relocated, DATA); constant bytes == native vector at the native cell."""
 bs=json.loads((EXP/'bindings.json').read_bytes());cr=relocation_types(c);nr=relocation_types(n);out=[];seen=[]
 for key in sorted(k for k in bs if k.startswith('C3WinColors.Import_')):
  label=key.split('_',1)[1];cs=names[key];ns=bs[key];obj=names['C3ColorSlots.'+label]
  assert cr.get(cs)==nr.get(ns)==3 and u32(c,cs)==obj
  nt=u32(n,ns);cb=image_bytes(c,obj,16);nb=image_bytes(n,nt,16);assert cb==nb==struct.pack('<4f',0,0,0,1)
  section=next(s for s in n.sections if s.VirtualAddress<=nt-n.OPTIONAL_HEADER.ImageBase<s.VirtualAddress+max(s.Misc_VirtualSize,s.SizeOfRawData))
  assert section.Name.rstrip(b'\0')==b'DATA' and section.Characteristics&0x80000000
  csec=next(s for s in c.sections if s.VirtualAddress<=obj-c.OPTIONAL_HEADER.ImageBase<s.VirtualAddress+s.SizeOfRawData)
  assert csec.Name.rstrip(b'\0')==b'DATA'
  assert all(not(nt<a+16 and a<nt+16)for a in seen);seen.append(nt)
  out.append({'name':'C3ColorSlots.'+label,'compiled_cell':cs,'compiled_object':obj,'native_cell':ns,'native_object':nt,'bytes_sha256':sha(nb),'width':16})
 assert len(out)==25
 return out

def negatives(c,n,rows,names,bindings):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,StopIteration):checks.append({'case':label,'rejected':True})
  else:raise AssertionError('Invalid evidence accepted: '+label)
 def corrupt(pe,at,data):
  raw=bytearray(pe.__data__);off=pe.get_offset_from_rva(at-pe.OPTIONAL_HEADER.ImageBase);raw[off:off+len(data)]=data;return load_pe(bytes(raw))
 for q in rows:
  code=bytes.fromhex(q['code']);at=q['compiled_va'];proof=link_proof(q)
  reject('truncated',lambda:replay_link(code[:-1],at,c,q['va'],proof))
  first=corrupt(c,at,b'\x90')
  reject('opcode_baseline',lambda:replay_link(image_bytes(first,at,len(code)),at,first,q['va'],proof))
  reject('opcode_native_exact',lambda:build.p.prove_body(image_bytes(first,at,len(code)),at,first,bytes.fromhex(q['native']),q['va'],n,bindings,spans=[],finally_handlers=()))
  bad=copy.deepcopy(proof);bad['patches'][0]['native_field_hex']='00'*bad['patches'][0]['width']
  reject('binding',lambda:replay_link(code,at,c,q['va'],bad))
 bs=json.loads((EXP/'bindings.json').read_bytes())
 for label in ['clrScrollBar','clrInfoBk']:
  cs=names['C3WinColors.Import_'+label];ns=bs['C3WinColors.Import_'+label];obj=names['C3ColorSlots.'+label]
  reject('compiled_cell_'+label,lambda:colour_constants(corrupt(c,cs,bytes(4)),n,names))
  reject('native_cell_'+label,lambda:colour_constants(c,corrupt(n,ns,bytes(4)),names))
  reject('compiled_constant_'+label,lambda:colour_constants(corrupt(c,obj,b'\xA5'*16),n,names))
  reject('native_vector_'+label,lambda:colour_constants(c,corrupt(n,u32(n,ns),b'\xA5'*16),names))
 return checks

def sources():
 home=D/'recovered'/build.UNIT
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(home.iterdir())if p.suffix in('.pas','.dpr')}

def inputs():
 paths=set(EXP.glob('*.py'))|set(EXP.glob('*.json'))-{EXP/'proof.json',EXP/'inputs-sha256.json'}
 paths|={EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 paths.update(D/'recovered'/p for p in sources())
 paths.update(D/'reference'/s for s in ['native_ranges.json','library_matches.json'])
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py' and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D.resolve()).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows):
 spans=[(q['va'],q['va']+q['size'])for q in rows];vas={q['va']for q in rows}
 overlaps=lambda lo,hi:any(lo<b and a<hi for a,b in spans)
 index=json.loads((D/'reference/native_ranges.json').read_bytes())
 for k,q in index['ranges'].items():
  for part in q['chunks']:
   if overlaps(part['start'],part['end']):assert int(k)in vas,k
 m=json.loads((D/'recovered/project.json').read_bytes());revised=0
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for q in layer.get('functions',[]):
    if layer.get('origin')=='recovered_pascal' and (layer.get('module'),q['va'])in REVISES:
     row=next(r for r in rows if r['va']==q['va']);assert q['size']==row['size'] and q['baseline_sha256']==row['native_sha256'];revised+=1;continue
    assert not overlaps(q['va'],q['va']+q['size']),hex(q['va'])
 for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if q['va']in{va for _,va in REVISES}:
   assert all(any(a<=lo and hi<=b for a,b in spans)for lo,hi in q['ranges']),hex(q['va'])
  else:
   for lo,hi in q['ranges']:assert not overlaps(lo,hi),hex(q['va'])
 return revised

def layer_functions(rows,n,m):
 return [dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
              file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=link_proof(q))for q in rows]

def install(rows,n,cfg,write):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes())
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.carrier_compile.PROFILE,source_directory=build.UNIT,
            entry_point=build.ENTRY,output_image=build.IMAGE,functions=layer_functions(rows,n,m),sources=[dict(path=k,sha256=v)for k,v in sorted(sources().items())])
 for k in ['skipped','unit_directories']:layer.pop(k,None)
 layer['source_revision']=dict(schema=1,retires=[dict(module=k,va=va)for k,va in sorted(REVISES,key=lambda x:x[1])])
 layer['claim']='InitWinColors with the colour vectors declared as GLScene writable typed constants; source revision, no credit; edited behavior pending'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if write:
  assert not old
  for q in m['pascal_layers']:
   if q.get('origin')=='recovered_pascal' and q.get('module')!=build.MODULE:
    q['functions']=[r for r in q['functions']if(q.get('module'),r['va'])not in REVISES]
  m['pascal_layers'].append(layer);p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:
  assert not any((q.get('module'),r['va'])in REVISES for q in m['pascal_layers']for r in q.get('functions',[])if q.get('module')!=build.MODULE)
  assert old==[json.loads(json.dumps(layer))]

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 before=inputs()
 r,c,n,index,names,bindings,out,cfg,entries=build.run();rows=prepare(r,c,n,index)
 if a.freeze:assert ownership(rows)==1
 else:ownership(rows)
 after=inputs();assert all(after[k]==v for k,v in before.items())
 if not a.freeze:
  pinned=json.loads((EXP/'inputs-sha256.json').read_bytes())
  assert all(sha((D/k).read_bytes())==v for k,v in pinned.items())
  assert {k for k in after if k.startswith(('toolchain/','experiments/glscene-bitmap-wincolors-20261203/','recovered/'))}<=set(pinned)
 r.update(schema=1,module=build.MODULE,sources=sources(),accepted_count=COUNT,full_native_bytes=BYTES,indexed_bytes=sum(q['indexed_bytes']for q in rows),
          outside_index_bytes=sum(q['outside_index_bytes']for q in rows),source_revision={'revises':build.REVISES,'va':build.TARGET[1],'credit':False},
          colour_constants=colour_constants(c,n,names),negative_checks=negatives(c,n,rows,names,bindings),
          source_edit_completed=False,behavior_tested=False,full_image_tested=False)
 report=json.loads(ENC(r))
 if a.freeze:
  assert not(EXP/'proof.json').exists()
  install(rows,n,cfg,True);(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(after))
 else:
  install(rows,n,cfg,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=COUNT,bytes=BYTES,colour_constants=25,negatives=len(report['negative_checks']),behavior_tested=False)),flush=True)
if __name__=='__main__':main()
