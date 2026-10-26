"""First bounded data-object batch: fresh Pascal, full CFG and native ownership."""
import argparse,importlib.util,json,re,shutil,struct,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
sys.path.insert(0,str(EXP.parent/'glscene-lifecycle-20261025'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from address_link import LinkFailure,decode,prove_body,address_fields
from graph_link import bounded_body,code_symbols
from recovery_reference import reference_keys
from constructor_bounds import constructor_body,runtime_pairs
from recovery_seh import runtime_bindings
spec=importlib.util.spec_from_file_location('lifecycle_evidence',EXP.parent/'glscene-lifecycle-20261025/build.py')
previous=importlib.util.module_from_spec(spec);spec.loader.exec_module(previous)
SELECTION=json.loads((EXP/'selection.json').read_bytes())

def pointer(pe,at):return struct.unpack('<I',p.image_bytes(pe,at,4))[0]

def class_vmts(pe,name):
 raw=pe.__data__;result=[];start=0;pattern=bytes([len(name)])+name.encode()
 while True:
  at=raw.find(pattern,start)
  if at<0:break
  start=at+1;nameva=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(at);pos=0;needle=struct.pack('<I',nameva)
  while True:
   pos=raw.find(needle,pos)
   if pos<0:break
   try:
    vmt=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(pos)+44
    if pointer(pe,vmt-76)==vmt:result.append(vmt)
   except (ValueError,struct.error):pass
   pos+=1
 return sorted(set(result))

def ownership(root,compiled,at,source,native,metadata):
 parts=root['symbol'].split('.')
 if len(parts)>=3:
  name=parts[1];native_name=name.replace('TGL','TOSW',1)if name.startswith('TGL')else name
  classes=[c for c in metadata['classes']if c['name']==native_name]
  for c in classes:
   for vmt in class_vmts(compiled,name):
    if pointer(compiled,vmt-40)!=c['size']:continue
    slots=[r['offset']for r in c['virtual_methods']if r['address']==root['va']]
    if parts[-1]=='Destroy'and pointer(native,c['vmt']-4)==root['va']:slots.append(-4)
    for offset in slots:
     if pointer(compiled,vmt+offset)==at:
      return {'kind':'named_native_vmt_slot','class':native_name,'native_vmt':c['vmt'],'compiled_vmt':vmt,'instance_size':c['size'],'offset':offset,'native_entry':root['va'],'compiled_entry':at}
    declaration=re.search(r'(?is)\b'+re.escape(name)+r'\s*=\s*class\b.*?\bend\s*;',source)
    for prop in c['properties']:
     for side,verb in [('get','read'),('set','write')]:
      if prop[side]['kind']!='Static'or prop[side]['value']!=root['va']or not declaration:continue
      expected=r'(?is)\bproperty\s+'+re.escape(prop['name'])+r'\b[^;]*\b'+verb+r'\s+'+re.escape(parts[-1])+r'\b'
      if re.search(expected,declaration[0]):
       return {'kind':'named_published_property','class':native_name,'native_vmt':c['vmt'],'compiled_vmt':vmt,'instance_size':c['size'],'property':prop['name'],'access':side,'index':prop['index'],'type':prop['type'],'native_entry':root['va'],'compiled_entry':at}
 if any(r['kind']=='unique_survey_candidate'for r in root['ownership']):
  return {'kind':'unique_survey_candidate_full_proof','reference':root['reference'],'symbol':root['symbol'],'native_entry':root['va'],'compiled_entry':at}
 anchors=EXP/'ownership-anchors.json'
 if anchors.is_file():
  for anchor in json.loads(anchors.read_bytes()):
   if anchor['symbol']!=root['symbol']or anchor['native_va']!=root['va']:continue
   report=ROOT/anchor['report']
   if p.sha(report.read_bytes())!=anchor['report_sha256']:raise ValueError('Prior accepted caller proof changed')
   caller=next(r for r in json.loads(report.read_bytes())['functions']if r['va']==anchor['caller_va'])
   accepted=json.loads((ROOT.parent/'recovery/accepted.json').read_bytes())
   if not any(r['va']==caller['va']for r in accepted['functions'])or not caller['status'].endswith('_exact'):raise ValueError('Ownership anchor is not accepted')
   return {'kind':'prior_accepted_owned_caller',**anchor,'compiled_entry':at}
 return None

def stage_inputs(project,group):
 for item in group['sources']:
  source=ROOT/'recovered'/item['path'];target=project/item['path']
  if p.sha(source.read_bytes())!=item['sha256']:raise ValueError('Source pin changed: '+item['path'])
  target.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,target)

def callback_identity(pe,at,native,target,text,index,symbol,runtime):
 if symbol not in ('GLMisc.TGLCoordinates.ReadData','GLMisc.TGLCoordinates.WriteData'):return None
 try:
  symbols=code_symbols(text,pe,'GLMisc',allow_methods=True)
  code,_=bounded_body(pe,at,symbols[at]['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
  chunks=index['ranges'].get(str(target),{}).get('chunks',[])
  if len(chunks)==1 and chunks[0]['start']==target:original=p.image_bytes(native,target,chunks[0]['end']-target);bound={'kind':'native_index','chunks':chunks}
  elif not chunks:
   upper=min(int(v)for v in index['ranges']if int(v)>target)
   original,_=bounded_body(native,target,upper,profile='recovery',finally_handlers=tuple(runtime.values()));bound={'kind':'full_cfg_below_next_index_entry','upper':upper,'end':target+len(original)}
  else:return None
  from library_batch import map_entries
  catalog=json.loads((ROOT/'reference/library_matches.json').read_bytes());native_names={}
  if catalog['input_sha256']!=p.sha(native.__data__):raise ValueError('Native library identities changed')
  for item in catalog['matches']+catalog['identities']:native_names.setdefault(item['symbol'].lower(),set()).add(int(item['address'],16))
  bindings={at:target,**runtime};identities=[]
  for entry in map_entries(text,pe):
   candidates=native_names.get(entry['symbol'].lower(),set())
   if len(candidates)==1:
    nt=next(iter(candidates));bindings.setdefault(entry['address'],nt);identities.append({'symbol':entry['symbol'],'compiled_va':entry['address'],'native_va':nt})
  patches=prove_body(code,at,pe,original,target,native,bindings,finally_handlers=tuple(runtime.values()))
  used={r['compiled_target']for r in patches}
  return {'kind':'native_callback_full_body_identity','symbol':symbol,'compiled_va':at,'native_va':target,'size':len(code),'compiled_sha256':p.sha(code),'native_sha256':p.sha(original),'patches':patches,'bounds':bound,'named_library_dependencies':[r for r in identities if r['compiled_va']in used],'library_catalog_sha256':p.sha((ROOT/'reference/library_matches.json').read_bytes()),'source_credit':False,'ownership':'Typed TFiler method-pointer target; complete callback proof only. No callback bytes installed or counted.'}
 except (LinkFailure,ValueError,KeyError):return None

def prove_group(project,group):
 native,index,manifest,pins=p.inputs();directory=project/group['source_directory'];stem='GeometryCatalogProbe'
 settings=p.settings_for(manifest,group['source_directory']);settings.update(entry_point=stem+'.dpr',output_image=stem+'.dll',unit_directories=group.get('unit_directories',[group['canonical_directory']]));compile_pascal(project,settings)
 pe=p.load_pe((directory/'build'/ (stem+'.dll')).read_bytes());text=(directory/'build'/(stem+'.map')).read_text()
 keys=previous.keyed_entries(text,pe);runtime=runtime_bindings(text,pe,native);metadata=json.loads((ROOT/'reference/delphi_metadata.json').read_bytes())
 constants=[];widths={'Single':4,'Double':8,'Extended':10,'Integer':4,'Cardinal':4,'Byte':1,'Word':2,'Boolean':1,'TAffineVector':12,'TVector':16,'TMatrix':64,'TAffineMatrix':36,'TQuaternion':16,'THomogeneousVector':16,'TGLColorVector':16,'TColorVector':16}
 for item in group['sources']:
  path=project/item['path']
  if path.suffix.lower()!='.pas':continue
  for m in re.finditer(r'(?im)^\s*(\w+)\s*:\s*(\w+)\s*=',path.read_text(encoding='latin-1')):
   key=(2,path.stem+'.'+m[1],0);size=widths.get(m[2])
   if size and key in keys:constants.append({'key':key,'symbol':key[1],'size':size,'fresh':keys[key],'type':m[2]})
 results=[]
 for root in group['roots']:
  va=root['va'];size=root['size'];f=root['finding'];unit=root['unit'];reference=json.loads((EXP/'reference'/(root['reference']+'.json')).read_bytes());oldkeys=reference_keys(reference);oldnames={value:key for key,value in oldkeys.items()}
  row={'name':root['symbol'].replace('.','_')+'_%08X'%va,'symbol':root['symbol'],'va':va,'size':size,'baseline_sha256':p.sha(p.image_bytes(native,va,size)),'source_path':root['source_path'],'source_definition':root['source_definition'],'reference':root['reference'],'indexed_bytes':size}
  try:
   if root['selection_refusal']:raise ValueError(root['selection_refusal'])
   key=(1,root['compiled_symbol'],0)if root.get('compiled_symbol')else oldnames[f['probe_address']];at=keys[key];row['map_key']=list(key);row['compiled_va']=at
   symbols=code_symbols(text,pe,unit,allow_methods=True);lines=previous.line_table(text,pe,unit)
   source=(project/root['source_path']).read_text(encoding='latin-1');loc=root['source_definition'];fragment='\n'.join(source.splitlines()[loc['line_start']-1:loc['line_end']-1]);clean=re.sub(r'(?s)\{.*?\}|\(\*.*?\*\)|//[^\n]*','',fragment)
   if re.search(r'\b(asm|assembler|forward)\b|\bAssert\s*\(',clean,re.I):raise ValueError('Root is not assertion-free Pascal')
   try:code,_=bounded_body(pe,at,symbols[at]['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
   except LinkFailure:
    if not re.search(r'(?im)^\s*constructor\b',clean):raise
    pairs=runtime_pairs(text,pe,native,ROOT)
    code,frame=constructor_body(pe,at,symbols[at]['upper_bound'],tuple(pairs[n][0]for n in ('System.@ClassCreate','System.@AfterConstruction')))
    original,original_frame=constructor_body(native,va,va+size,tuple(pairs[n][1]for n in ('System.@ClassCreate','System.@AfterConstruction')))
    if len(original)!=size:raise ValueError('Incomplete native constructor bounds')
    row['constructor_ownership']={'compiled':frame,'native':original_frame,'runtime_bindings':pairs}
   row['compiled_size']=len(code)
   owned=[line for addr,line in lines if at<=addr<at+len(code)]
   if not owned or not all(loc['line_start']<=line<loc['line_end']for line in owned):raise ValueError('MAP leaves source definition')
   chunks=index['ranges'][str(va)]['chunks']
   if chunks!=[{'start':va,'end':va+size}]:raise ValueError('Incomplete or split native ownership; deferred')
   bindings={at:va,**runtime};boundaries=[];spans=[]
   for left,right in zip(f['probe_references'],root['native']['references']):
    target=left['target'];nt=right['target']
    if left['kind']=='direct_call':
     k=oldnames.get(target)
     if k is None or k not in keys:raise ValueError('Missing named callee identity')
     ct=keys[k]
     if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting callee identity')
     bindings[ct]=nt;boundaries.append({'kind':'native_callee','symbol':k[1],'overload_ordinal':k[2],'compiled_va':ct,'native_va':nt,'abi':'Pinned source declaration and complete caller operands/stack/register bytes. Callee body is not installed by this boundary.'})
    else:
     k=oldnames.get(target)
     if k is not None and k in keys:
      callback=callback_identity(pe,keys[k],native,nt,text,index,k[1],runtime)
      if callback:
       bindings[keys[k]]=nt;boundaries.append(callback)
     # TValueType is the pinned one-byte Classes enum. The entire two-element
     # Boolean lookup table is proved, not just the addressed byte.
     if root['symbol']=='PersistentClasses.TBinaryWriter.WriteBoolean':
      k=(2,'PersistentClasses.cBoolToType',0);old=oldkeys.get(k)
      if old is not None and k in keys and old<=target<old+2:
       base=nt-(target-old);a=p.image_bytes(pe,keys[k],2);b=p.image_bytes(native,base,2)
       if a!=b or a!=bytes((8,9)):raise ValueError('Boolean TValueType table differs')
       spans.append({'rebuilt':keys[k],'native':base,'size':2});boundaries.append({'kind':'typed_enum_array','symbol':k[1],'element_type':'Classes.TValueType','element_width':1,'bounds':[False,True],'size':2,'compiled_va':keys[k],'native_va':base,'values':['vaFalse','vaTrue'],'initial_sha256':p.sha(a)})
     newfields=address_fields(decode(code,at),at,pe);oldfields=reference['field_targets'][str(f['probe_address'])]
     for pos,oldtarget in enumerate(oldfields):
      if oldtarget!=target or pos>=len(newfields):continue
      ct=newfields[pos].target;cell=previous.class_cell(pe,ct,native,nt)
      if cell:
       if ct in bindings and bindings[ct]!=nt:raise ValueError('Conflicting class cell')
       bindings[ct]=nt;boundaries.append(cell)
     for c in constants:
      old=oldkeys.get(c['key'])
      if old is None or not old<=target<old+c['size']:continue
      offset=target-old;base=nt-offset;a=p.image_bytes(pe,c['fresh'],c['size']);b=p.image_bytes(native,base,c['size'])
      if a!=b:raise ValueError('Typed global differs')
      spans.append({'rebuilt':c['fresh'],'native':base,'size':c['size']});boundaries.append({'kind':'typed_global','symbol':c['symbol'],'type':c['type'],'size':c['size'],'compiled_va':c['fresh'],'native_va':base,'initial_sha256':p.sha(a)})
   spans=[dict(zip(('rebuilt','native','size'),values))for values in sorted({(s['rebuilt'],s['native'],s['size'])for s in spans})]
   patches=prove_body(code,at,pe,p.image_bytes(native,va,size),va,native,bindings,spans=spans,finally_handlers=tuple(runtime.values()))
   owner=ownership(root,pe,at,source,native,metadata)
   row.update(status='bytes_exact_pending_ownership',compiled_sha256=p.sha(code),instruction_sizes=[i.size for i in decode(code,at)],instructions=len(decode(code,at)),patches=patches,boundaries=boundaries,native_ownership=owner)
  except (LinkFailure,ValueError,KeyError)as error:row.update(status='rejected',reason=getattr(error,'reason',type(error).__name__),detail=str(error))
  results.append(row)
 # A static method can inherit attribution only through a fully proved owned
 # caller. This finite expansion cannot introduce a circular ownership proof.
 pending=[r for r in results if r['status']=='bytes_exact_pending_ownership']
 for r in pending:
  if r['native_ownership']:r['status']='address_resolved_exact'if r['patches']else'literal_exact'
 while True:
  changed=False
  for r in pending:
   if r['status']!='bytes_exact_pending_ownership':continue
   for caller in results:
    if not caller['status'].endswith('_exact'):continue
    edges=[b for b in caller['boundaries']if b['kind']=='native_callee'and b['symbol']==r['symbol']and b['native_va']==r['va']and b['compiled_va']==r['compiled_va']]
    if edges:
     r['native_ownership']={'kind':'full_proved_owned_caller','caller_va':caller['va'],'callee':edges[0]};r['status']='address_resolved_exact'if r['patches']else'literal_exact';changed=True;break
  if not changed:break
 for r in pending:
  if r['status']=='bytes_exact_pending_ownership':r.update(status='rejected',reason='native_class_ownership_missing',detail='Equal instructions alone do not establish this class/method identity.')
 for row in results:print(group['label'],hex(row['va']),row['symbol'],row['status'],row.get('detail',''),flush=True)
 return results

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--round',required=True);a=ap.parse_args();project=ROOT/'.local/glscene-data-01'/a.round;project.mkdir(parents=True,exist_ok=False);rows=[]
 for group in SELECTION['groups']:stage_inputs(project,group);rows.extend(prove_group(project,group))
 report={'batch':1,'selected_count':len(rows),'functions':rows,'accepted_count':sum(r['status'].endswith('_exact')for r in rows),'accepted_bytes':sum(r['size']for r in rows if r['status'].endswith('_exact')),'scope':'First 50 candidates only. Full fresh source/native proofs; unsupported bodies and ambiguous class ownership remain rejected.'}
 write_json(project/'report.json',report);print(json.dumps({k:v for k,v in report.items()if k!='functions'},indent=2))
if __name__=='__main__':main()
