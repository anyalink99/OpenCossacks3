"""Full-body batch proofs with named MAP bindings and typed global spans."""
import argparse,collections,copy,json,re,shutil,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from recovery_reference import reference_keys
from graph_link import bounded_body,code_symbols
from address_link import prove_body,decode,LinkFailure
from library_batch import map_entries
SELECTION=json.loads((EXP/'selection.json').read_bytes())

def keyed_entries(text,pe):
 groups=collections.defaultdict(list)
 for r in map_entries(text,pe):groups[(r['segment'],r['symbol'])].append(r)
 result={}
 for (segment,name),rows in groups.items():
  for i,r in enumerate(sorted(rows,key=lambda x:x['address'])):result[(segment,name,i)]=r['address']
 return result

def line_table(text,pe,unit):
 section=re.search(r'(?is)Line numbers for '+re.escape(unit)+r'\([^\n]+\).*?(?=\nLine numbers for |\Z)',text)
 if not section:raise ValueError('Missing detailed source line ownership')
 base=pe.OPTIONAL_HEADER.ImageBase+next(s.VirtualAddress for s in pe.sections if s.Characteristics&0x20)
 return [(base+int(off,16),int(line))for line,off in re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})',section[0])]

def prove(directory,group,write=True):
 native,index,manifest,pins=p.inputs();unit=group['unit'];stem='GeometryCatalogProbe'
 ref=EXP/'reference'/group['revision']
 fresh=p.load_pe((directory/'build'/(stem+'.dll')).read_bytes());text=(directory/'build'/(stem+'.map')).read_text()
 reference=json.loads((ref/'catalog.json').read_bytes());oldkeys=reference_keys(reference);newkeys=keyed_entries(text,fresh)
 oldnames={va:key for key,va in oldkeys.items()};names={key[1]for key in oldkeys}
 # Retention and identical source must preserve overload multiplicities.
 for root in group['roots']:
  key=oldnames[root['finding']['probe_address']]
  if key not in newkeys:raise ValueError('Missing selected MAP binding: '+str(key))
 symbols=code_symbols(text,fresh,unit);lines=line_table(text,fresh,unit)
 source=(directory/(unit+'.pas')).read_text(encoding='latin-1')
 widths={'Single':4,'Double':8,'Extended':10,'Integer':4,'Cardinal':4,'Byte':1,'Word':2,'Boolean':1,'TAffineVector':12,'TVector':16,'TMatrix':64,'TAffineMatrix':36,'TQuaternion':16,'THomogeneousVector':16,'TVector4f':16}
 constants=[]
 for m in re.finditer(r'(?im)^\s*(\w+)\s*:\s*(\w+)\s*=',source):
  size=widths.get(m[2]);key=(2,unit+'.'+m[1],0)
  if size and key in oldkeys and key in newkeys:constants.append({'name':key[1],'size':size,'old':oldkeys[key],'fresh':newkeys[key],'type':m[2]})
 results=[]
 for root in group['roots']:
  va=root['va'];f=root['finding'];native_refs=root['native']['references'];key=oldnames[f['probe_address']]
  at=newkeys[key];symbol=symbols[at];definition=root['source_definition'];row={'name':f['symbol'].split('.')[-1]+'_%08X'%va,'symbol':f['symbol'],'va':va,'size':root['size'],'source_definition':definition,'map_key':list(key),'compiled_va':at,'baseline_sha256':p.sha(p.image_bytes(native,va,root['size']))}
  try:
   # A selected root must be a complete Pascal-only source routine, not an ASM
   # alternative, forward declaration, compiler identity or sliced prefix.
   fragment='\n'.join(source.splitlines()[definition['line_start']-1:definition['line_end']-1])
   clean=re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|//[^\n]*','',fragment)
   if re.search(r'\b(asm|assembler|forward)\b',clean,re.I):raise ValueError('Not a Pascal-only root')
   code,_=bounded_body(fresh,at,symbol['upper_bound'],profile='recovery')
   owned=[n for addr,n in lines if at<=addr<at+len(code)]
   if not owned or not all(definition['line_start']<=n<definition['line_end']for n in owned):raise ValueError('MAP lines leave source routine')
   bindings={at:va};boundaries=[];spans=[]
   for left,right in zip(f['probe_references'],native_refs):
    target=left['target'];nt=right['target']
    if left['kind']=='direct_call':
     k=oldnames.get(target)
     if k is None:raise ValueError('Unnamed direct callee at %08X'%target)
     ct=newkeys[k]
     if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting callee identity')
     bindings[ct]=nt;boundaries.append({'kind':'native_callee','symbol':k[1],'overload_ordinal':k[2],'compiled_va':ct,'native_va':nt,'abi':'Pinned upstream prototype; all caller operand/stack/register bytes independently exact. Callee source is not credited by this boundary.'})
    else:
     owners=[c for c in constants if c['old']<=target<c['old']+c['size']]
     if len(owners)==1:
      c=owners[0];offset=target-c['old'];base=nt-offset
      a=p.image_bytes(fresh,c['fresh'],c['size']);b=p.image_bytes(native,base,c['size'])
      if a!=b:raise ValueError('Typed native global content differs: '+c['name'])
      spans.append({'rebuilt':c['fresh'],'native':base,'size':c['size']})
      boundaries.append({'kind':'typed_global','symbol':c['name'],'type':c['type'],'size':c['size'],'compiled_va':c['fresh'],'native_va':base,'initial_sha256':p.sha(a),'ownership':'Existing engine storage, never a compiler-carrier allocation'})
   chunks=index['ranges'][str(va)]['chunks'];assert chunks==[{'start':va,'end':va+root['size']}]
   spans=[dict(zip(('rebuilt','native','size'),values))for values in sorted({(s['rebuilt'],s['native'],s['size'])for s in spans})]
   patches=prove_body(code,at,fresh,p.image_bytes(native,va,root['size']),va,native,bindings,spans=spans)
   row.update(status='address_resolved_exact'if patches else'literal_exact',compiled_size=len(code),compiled_sha256=p.sha(code),instruction_sizes=[i.size for i in decode(code,at)],patches=patches,boundaries=boundaries,instructions=len(decode(code,at)))
  except (LinkFailure,ValueError)as e:row.update(status='rejected',reason=getattr(e,'reason',type(e).__name__),detail=str(e))
  print(group['label'],row['name'],row['status'],row['size'],row.get('detail',''),flush=True);results.append(row)
 report={'pins':pins,'revision':group['revision'],'unit':unit,'functions':results,'scope':'Only Pascal-only complete roots with independent native index, MAP source lines and full strict address proofs. No ASM/carrier/native-helper source credit.'}
 if write:write_json(directory/'report.json',report)
 return report

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);a=ap.parse_args();rounddir=EXP/a.round;rounddir.mkdir(exist_ok=False);allrows=[]
 for group in SELECTION['groups']:
  d=rounddir/group['label'];d.mkdir()
  src=ROOT/'recovered'/group['source_directory']
  for name in (group['unit']+'.pas','VectorTypes.pas','GLScene.inc','GeometryCatalogProbe.dpr'):shutil.copyfile(src/name,d/name)
  _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,group['label']);settings.update(entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll');compile_pascal(rounddir,settings)
  allrows.extend(prove(d,group)['functions'])
 write_json(rounddir/'report.json',{'functions':allrows,'accepted_count':sum(r['status'].endswith('_exact')for r in allrows),'accepted_bytes':sum(r['size']for r in allrows if r['status'].endswith('_exact')),'selected_count':len(allrows),'claim':'New complete Pascal bodies only; rejected rows excluded.'})
if __name__=='__main__':main()
