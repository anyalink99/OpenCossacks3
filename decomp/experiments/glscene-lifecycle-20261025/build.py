"""Full-body batch proofs with named MAP bindings and typed global spans."""
import argparse,collections,copy,json,re,shutil,sys,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from recovery_reference import reference_keys
from graph_link import bounded_body,code_symbols
from address_link import prove_body,decode,LinkFailure
from library_batch import map_entries
from recovery_seh import runtime_bindings
from constructor_bounds import constructor_body,runtime_pairs
from metadata_boundaries import matrix_array_boundary,gl_pointer_boundary
from edx_finally import readstate_body
from registry_boundary import registry_boundary
SELECTION=json.loads((EXP/'selection.json').read_bytes())

def pointer(pe,at):return struct.unpack('<I',p.image_bytes(pe,at,4))[0]

def class_identity(pe,at):
 try:
  if pointer(pe,at-76)!=at:return None
  text=pointer(pe,at-44);n=p.image_bytes(pe,text,1)[0]
  if not 1<=n<=100:return None
  name=p.image_bytes(pe,text+1,n).decode('ascii')
  if not re.fullmatch(r'T[A-Za-z0-9_]+',name):return None
  return {'name':name,'vmt':at,'instance_size':pointer(pe,at-40),'header_sha256':p.sha(p.image_bytes(pe,at-76,76))}
 except (ValueError,struct.error,UnicodeError):return None

def class_cell(fresh,compiled,native,target):
 # Delphi DLLs use a relocated pointer cell for cross-unit class references.
 # Both cells must point to self-identifying VMTs; native metadata independently
 # records the destination class. Equal bytes or a zero-initialized cell alone
 # never establish a class identity.
 try:a=class_identity(fresh,pointer(fresh,compiled));b=class_identity(native,pointer(native,target))
 except (ValueError,struct.error):return None
 if not a or not b:return None
 expected=a['name'].replace('TGL','TOSW',1)if a['name'].startswith('TGL')else a['name']
 if b['name']!=expected:return None
 metadata=json.loads((ROOT/'reference/delphi_metadata.json').read_bytes())
 if metadata['input_sha256']!=p.sha(native.__data__):raise ValueError('Native metadata changed')
 matches=[c for c in metadata['classes']if c['vmt']==b['vmt']and c['name']==b['name']and c['size']==b['instance_size']]
 if len(matches)!=1:return None
 return {'kind':'native_class_reference_cell','compiled_cell':compiled,'native_cell':target,'compiled_class':a,'native_class':b,'native_unit':matches[0]['unit'],'ownership':'Native VMT and lifetime retained. Historical class is a compiler view, never an owning allocation type for native instances.'}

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

def callback_identity(compiled,at,native,target,text,index,symbol,runtime,adapter_directory):
 if symbol not in ('GLTexture.TGLColor.ReadData','GLTexture.TGLColor.WriteData','GLTexture.TGLPictureImage.PictureChanged','GLTexture.TGLTexture.DoOnTextureNeeded'):return None
 try:
  owner=code_symbols(text,compiled,'GLTexture',allow_methods=True)[at]
  code,_=bounded_body(compiled,at,owner['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
  chunks=index['ranges'].get(str(target),{}).get('chunks',[])
  if len(chunks)==1 and chunks[0]['start']==target:original=p.image_bytes(native,target,chunks[0]['end']-target)
  elif not chunks:
   upper=min(int(v)for v in index['ranges']if int(v)>target)
   original,_=bounded_body(native,target,upper,profile='recovery',finally_handlers=tuple(runtime.values()))
  else:return None
  adapter=None;source_callback=at
  try:patches=prove_body(code,at,compiled,original,target,native,{at:target,**runtime},finally_handlers=tuple(runtime.values()))
  except LinkFailure:
   view={'GLTexture.TGLPictureImage.PictureChanged':'TPictureView.PictureChanged','GLTexture.TGLTexture.DoOnTextureNeeded':'TTextureView.DoOnTextureNeeded'}.get(symbol)
   if not view:raise
   compiled=p.load_pe((adapter_directory/'build/CallbackProbe.dll').read_bytes());mapped=(adapter_directory/'build/CallbackProbe.map').read_text();syms=code_symbols(mapped,compiled,'NativeCallbacks',allow_methods=True)
   at=next(at for at,s in syms.items()if s['name']==view);code,_=bounded_body(compiled,at,syms[at]['upper_bound'],profile='recovery')
   patches=prove_body(code,at,compiled,original,target,native,{at:target})
   adapter={'view':view,'source_sha256':p.sha((EXP/'NativeCallbacks.pas').read_bytes()),'original_carrier_callback':source_callback,'difference':'Native picture invalidation is virtual at +$34; native texture event Code/Data is at +$48/4C instead of historical +$40/44. Borrowed ABI adapter only.'}
  return {'kind':'native_callback_full_body_identity','symbol':symbol,'compiled_va':at,'native_va':target,'size':len(code),'compiled_sha256':p.sha(code),'native_sha256':p.sha(original),'patches':patches,'adapter':adapter,'source_credit':False,'ownership':'Typed method pointer target; strict complete CFG under next indexed entry when private callback is absent from index. Independent compiled MAP bounds. No source credit or installed bytes.','abi':'Original typed method pointer Code/Data pair. Helper identity only; no callback body installed by this binding.'}
 except (ValueError,KeyError):return None

def prove(directory,group,write=True):
 native,index,manifest,pins=p.inputs();unit=group['unit'];stem='GeometryCatalogProbe'
 ref=EXP.parent/'glscene-scene-batch-20261025/reference'/group['label']
 fresh=p.load_pe((directory/'build'/(stem+'.dll')).read_bytes());text=(directory/'build'/(stem+'.map')).read_text()
 reference=json.loads((ref/'catalog.json').read_bytes());oldkeys=reference_keys(reference);newkeys=keyed_entries(text,fresh)
 oldnames={va:key for key,va in oldkeys.items()};names={key[1]for key in oldkeys}
 # Retention and identical source must preserve overload multiplicities.
 for root in group['roots']:
  key=oldnames[root['finding']['probe_address']]
  if key not in newkeys:raise ValueError('Missing selected MAP binding: '+str(key))
 symbols=code_symbols(text,fresh,unit,allow_methods=True);lines=line_table(text,fresh,unit);runtime=runtime_bindings(text,fresh,native)
 source=(directory/(unit+'.pas')).read_text(encoding='latin-1')
 widths={'Single':4,'Double':8,'Extended':10,'Integer':4,'Cardinal':4,'Byte':1,'Word':2,'Boolean':1,'TAffineVector':12,'TVector':16,'TMatrix':64,'TAffineMatrix':36,'TQuaternion':16,'THomogeneousVector':16,'TVector4f':16}
 constants=[]
 widths.update(TColorVector=16,TGLColorVector=16)
 for src in directory.glob('*.pas'):
  for m in re.finditer(r'(?im)^\s*(\w+)\s*:\s*(\w+)\s*=',src.read_text(encoding='latin-1')):
   size=widths.get(m[2]);key=(2,src.stem+'.'+m[1],0)
   if size and key in oldkeys and key in newkeys:constants.append({'name':key[1],'size':size,'old':oldkeys[key],'fresh':newkeys[key],'type':m[2]})
 results=[]
 for root in group['roots']:
  va=root['va'];f=root['finding'];native_refs=root['native']['references'];key=oldnames[f['probe_address']]
  at=newkeys[key];symbol=symbols[at];definition=root['source_definition'];row={'name':f['symbol'].split('.')[-1]+'_%08X'%va,'symbol':f['symbol'],'va':va,'size':root['size'],'source_definition':definition,'map_key':list(key),'compiled_va':at,'baseline_sha256':p.sha(p.image_bytes(native,va,root['size']))}
  try:
   # A selected root must be a complete Pascal-only source routine, not an ASM
   # alternative, forward declaration, compiler identity or sliced prefix.
   fragment='\n'.join(source.splitlines()[definition['line_start']-1:definition['line_end']-1])
   active=re.sub(r'(?is)\{\$IFOPT\s+R\+\}.*?\{\$endif\}', '', fragment)
   clean=re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|//[^\n]*','',active)
   if re.search(r'\b(asm|assembler|forward)\b|\bAssert\s*\(',clean,re.I):raise ValueError('Not a Pascal-only root')
   constructor=None
   try:code,_=bounded_body(fresh,at,symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
   except LinkFailure:
    if va==0x4cff40:
     code,frame=readstate_body(fresh,at,symbol['upper_bound'],tuple(runtime));row['finally_ownership']={'compiled':frame}
    elif not re.search(r'(?im)^\s*constructor\b',clean):raise
    else:
     pairs=runtime_pairs(text,fresh,native,ROOT)
     code,constructor=constructor_body(fresh,at,symbol['upper_bound'],tuple(pairs[n][0]for n in ('System.@ClassCreate','System.@AfterConstruction')))
     original,owned_constructor=constructor_body(native,va,va+root['size'],tuple(pairs[n][1]for n in ('System.@ClassCreate','System.@AfterConstruction')))
     if len(original)!=root['size']:raise ValueError('Native index does not own complete constructor')
     row['constructor_ownership']={'compiled':constructor,'native':owned_constructor,'runtime_bindings':pairs}
   row['compiled_size']=len(code)
   owned=[n for addr,n in lines if at<=addr<at+len(code)]
   if not owned or not all(definition['line_start']<=n<definition['line_end']for n in owned):raise ValueError('MAP lines leave source routine')
   bindings={at:va,**runtime};boundaries=[];spans=[]
   for left,right in zip(f['probe_references'],native_refs):
    target=left['target'];nt=right['target']
    if left['kind']=='direct_call':
     k=oldnames.get(target)
     if k is None:raise ValueError('Unnamed direct callee at %08X'%target)
     ct=newkeys[k]
     if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting callee identity')
     bindings[ct]=nt;boundaries.append({'kind':'native_callee','symbol':k[1],'overload_ordinal':k[2],'compiled_va':ct,'native_va':nt,'abi':'Pinned upstream prototype; all caller operand/stack/register bytes independently exact. Callee source is not credited by this boundary.'})
    else:
     k=oldnames.get(target)
     if k is not None and k in newkeys:
      callback=callback_identity(fresh,newkeys[k],native,nt,text,index,k[1],runtime,directory.parent/'callbacks')
      if callback:
       bindings[newkeys[k]]=nt;boundaries.append(callback)
     # Match self-identifying class cells using the corresponding fresh operand
     # position; all instruction shapes are still checked by strict prove_body.
     from address_link import address_fields
     oldfields=reference['field_targets'][str(f['probe_address'])]
     newfields=address_fields(decode(code,at),at,fresh)
     positions=[i for i,x in enumerate(oldfields)if x==target]
     for pos in positions:
      if pos>=len(newfields):continue
      ct=newfields[pos].target;cell=class_cell(fresh,ct,native,nt)
      if cell:
       if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting class reference')
       bindings[ct]=nt;boundaries.append(cell)
      extra=matrix_array_boundary(fresh,ct,native,nt)if va==0x4d1950 else gl_pointer_boundary(fresh,ct,native,nt)if va in(0x4ee480,0x4ee52c)else None
      if va==0x4e9894:extra=registry_boundary(fresh,ct,native,nt,text,index,ROOT,class_cell)
      if extra:
       if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting semantic metadata boundary')
       bindings[ct]=nt;boundaries.append(extra)
      if newfields[pos].relative:continue
      # Bind a global via the actual fresh operand and its exact named MAP
      # pointee. Read and compare the ENTIRE declared value in both images.
      # This also proves an explicit source adaptation (X -> Y) without
      # retaining the old survey's obsolete global identity.
      try:
       storage=pointer(fresh,ct);native_storage=pointer(native,nt)
       typed=[c for c in constants if c['fresh']==storage]
       if len(typed)!=1:continue
       c=typed[0];a=p.image_bytes(fresh,storage,c['size']);b=p.image_bytes(native,native_storage,c['size'])
       if a!=b:raise ValueError('Indirect typed global differs: '+c['name'])
       if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting indirect global')
       bindings[ct]=nt;boundaries.append({'kind':'typed_global_reference_cell','symbol':c['name'],'type':c['type'],'size':c['size'],'compiled_cell':ct,'native_cell':nt,'compiled_storage':storage,'native_storage':native_storage,'initial_sha256':p.sha(a)})
      except (ValueError,struct.error)as e:
       if 'differs' in str(e)or 'Conflicting' in str(e):raise
     owners=[c for c in constants if c['old']<=target<c['old']+c['size']]
     if len(owners)==1:
      c=owners[0];offset=target-c['old'];base=nt-offset
      a=p.image_bytes(fresh,c['fresh'],c['size']);b=p.image_bytes(native,base,c['size'])
      if a!=b:raise ValueError('Typed native global content differs: '+c['name'])
      spans.append({'rebuilt':c['fresh'],'native':base,'size':c['size']})
      boundaries.append({'kind':'typed_global','symbol':c['name'],'type':c['type'],'size':c['size'],'compiled_va':c['fresh'],'native_va':base,'initial_sha256':p.sha(a),'ownership':'Existing engine storage, never a compiler-carrier allocation'})
   indexed_size=root.get('indexed_size',root['size']);chunks=index['ranges'][str(va)]['chunks'];assert chunks==[{'start':va,'end':va+indexed_size}]
   row['indexed_bytes']=indexed_size
   if root.get('tail_ownership'):
    ownership=root['tail_ownership'];assert ownership['indexed_end']==va+indexed_size and ownership['end']==va+root['size']
    if va==0x4cff40:original,frame=readstate_body(native,va,ownership['upper_next_entry'],tuple(runtime.values()));row['finally_ownership']['native']=frame
    else:original,_=bounded_body(native,va,ownership['upper_next_entry'],profile='recovery',finally_handlers=tuple(runtime.values()))
    if len(original)!=root['size']:raise ValueError('Native finally tail is incomplete')
    row['tail_ownership']=ownership
   spans=[dict(zip(('rebuilt','native','size'),values))for values in sorted({(s['rebuilt'],s['native'],s['size'])for s in spans})]
   patches=prove_body(code,at,fresh,p.image_bytes(native,va,root['size']),va,native,bindings,spans=spans,finally_handlers=tuple(runtime.values()))
   row.update(status='address_resolved_exact'if patches else'literal_exact',compiled_size=len(code),compiled_sha256=p.sha(code),instruction_sizes=[i.size for i in decode(code,at)],patches=patches,boundaries=boundaries,instructions=len(decode(code,at)))
  except (LinkFailure,ValueError)as e:row.update(status='rejected',reason=getattr(e,'reason',type(e).__name__),detail=str(e))
  print(group['label'],row['name'],row['status'],row['size'],row.get('detail',''),flush=True);results.append(row)
 report={'pins':pins,'revision':group['revision'],'unit':unit,'functions':results,'scope':'Only Pascal-only complete roots with independent native index, MAP source lines and full strict address proofs. No ASM/carrier/native-helper source credit.'}
 if write:write_json(directory/'report.json',report)
 return report

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);a=ap.parse_args();rounddir=EXP/a.round;rounddir.mkdir(exist_ok=False);allrows=[]
 callbacks=rounddir/'callbacks';callbacks.mkdir()
 for name in ('NativeCallbacks.pas','CallbackProbe.dpr'):shutil.copyfile(EXP/name,callbacks/name)
 _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,'callbacks');settings.update(entry_point='CallbackProbe.dpr',output_image='CallbackProbe.dll');compile_pascal(rounddir,settings)
 for group in SELECTION['groups']:
  d=rounddir/group['label'];d.mkdir()
  src=ROOT/'recovered'/group['source_directory']
  for item in group['inputs']:shutil.copyfile(src/item['file'],d/item['file'])
  _,_,manifest,_=p.inputs();settings=p.settings_for(manifest,group['label']);settings.update(entry_point='GeometryCatalogProbe.dpr',output_image='GeometryCatalogProbe.dll');compile_pascal(rounddir,settings)
  rows=[]
  for unit in group['units']:
   subgroup={**group,'unit':unit,'roots':[r for r in group['roots']if r['unit']==unit]}
   rows.extend(prove(d,subgroup,write=False)['functions'])
  write_json(d/'report.json',{'functions':rows});allrows.extend(rows)
 write_json(rounddir/'report.json',{'functions':allrows,'accepted_count':sum(r['status'].endswith('_exact')for r in allrows),'accepted_bytes':sum(r['size']for r in allrows if r['status'].endswith('_exact')),'selected_count':len(allrows),'claim':'New complete Pascal bodies only; rejected rows excluded.'})
if __name__=='__main__':main()
