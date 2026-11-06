"""Complete immutable-checker Pascal/MAP/CFG/SEH/relocation proof for models55."""
import sys,json,copy,shutil,tempfile,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Assets55 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_assets55_base53',D/'experiments/model-formats-53/build.py');b=importlib.util.module_from_spec(sp);sp.loader.exec_module(b)
p=b.p;carrier_compile=b.carrier_compile;meta=b.meta;scalar=b.scalar;rtti53=b.rtti53
from address_link import image_bytes,relocation_types,sha
from rtl_catalog import canonical
UNIT='pascal-model-assets';DIRS=b.DIRS+[UNIT]
TARGETS=json.loads((EXP/'targets.json').read_bytes())

def bound(pe,at,upper,names,sym,native=False):
 try:return b.bound(pe,at,upper,names,sym.replace('.CreateOwned','.Create'),native)
 except ValueError as original:
  for count in range(1,9):
   try:return scalar.bounded(pe,at,upper,0x404d1c if native else names['System.@HandleFinally'],count)
   except ValueError:pass
  raise original

def initial(pe,at,width):
 sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase);assert sec
 offset=at-pe.OPTIONAL_HEADER.ImageBase-sec.VirtualAddress
 if offset>=sec.SizeOfRawData:
  assert sec.Name.rstrip(b'\0')==b'BSS'and sec.Characteristics==0xc0000000 and sec.SizeOfRawData==0 and offset+width<=sec.Misc_VirtualSize
  return bytes(width)
 return image_bytes(pe,at,width)

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory=UNIT,entry_point='AssetProbe.dpr',output_image='AssetProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-assets55-'))
 for directory in DIRS:shutil.copytree(D/'recovered'/directory,out/directory,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/UNIT/'build/AssetProbe.map').read_text();entries=b.b.map_entries(text,c);names={}
 for q in entries:names.setdefault(q['symbol'],q['address'])
 overloads=[q['address']for q in entries if q['symbol']=='C3OBJModelABI.TVList.Add'];assert len(overloads)==2
 names['C3OBJModelABI.TVList.AddXYZ']=overloads[0];names['C3OBJModelABI.TVList.AddThree']=overloads[1]
 bs=json.loads((EXP/'bindings.json').read_bytes());bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 bindings.update({names[k]:v for k,v in bs.items()if k in names})
 for source,native in json.loads((EXP/'classes.json').read_bytes()).items():
  cv,=meta.vmts(c,source);nv,=meta.vmts(n,native);label=source+'.ClassRef';names[label]=cv-76;bs[label]=nv-76;bindings[cv-76]=nv-76
 constants=[]
 assert image_bytes(c,names['C3ActorState.cDirectDraw'],1)==image_bytes(n,0x551784,1)==b'\1'
 constants.append(dict(name='C3ActorState.cDirectDraw',compiled_va=names['C3ActorState.cDirectDraw'],native_va=0x551784,hex='01'))
 for label,slot,pointee,width in [('SysUtils.DecimalSeparator',0x8fccd4,0x8ff8ab,1),('C3OBJModelABI.xglTexCoord2fv',0x8fc144,0x902e0c,4)]:
  ptr=names[label];assert int.from_bytes(image_bytes(n,slot,4),'little')==pointee and initial(c,ptr,width)==initial(n,pointee,width)
  hits=[a for a,k in relocation_types(c).items()if k==3 and int.from_bytes(image_bytes(c,a,4),'little')==ptr and not c.get_section_by_rva(a-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
  assert len(hits)==1;(a,)=hits;key='ImportedSlot.'+label;names[key]=a;bs[key]=slot;bindings[a]=slot
  constants.append(dict(name=key,compiled_va=a,native_va=slot,compiled_pointee=ptr,native_pointee=pointee,width=width,initial_hex=initial(c,ptr,width).hex()))
 syms={}
 for unit in ['C3OBJModel','C3ActorState']:syms.update(b.b.code_symbols(text,c,unit,allow_methods=True))
 starts=sorted(set(int(x)for x in index['ranges'])|set(TARGETS.values()));rows=[]
 for sym,va in TARGETS.items():
  at=names[sym];code,g=bound(c,at,syms[at]['upper_bound'],names,sym);raw,ng=bound(n,va,min(x for x in starts if x>va),names,sym,True)
  row=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
  try:row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='MATCH'
  except ValueError as error:row['status']=str(error)
  rows.append(row)
  if row['status']!='MATCH':print(sym,len(code),len(raw),row['status'],flush=True)
 print('models55',sum(q['status']=='MATCH'for q in rows),'full',sum(q['size']for q in rows if q['status']=='MATCH'),flush=True)
 return dict(functions=rows,binding_names=bs,constant_evidence=constants,pins={k:v for k,v in pins.items()if k!='manifest_sha256'}),c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
