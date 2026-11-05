"""Complete D7 Pascal/MAP/CFG/SEH and relocation proof. Existing checkers unchanged."""
import sys,json,copy,shutil,tempfile,importlib.util,struct
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Models53 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sp=importlib.util.spec_from_file_location('_models53_base52',D/'experiments/md2-model-52/build.py');b=importlib.util.module_from_spec(sp);sp.loader.exec_module(b)
p=b.p;carrier_compile=b.carrier_compile;meta=b.meta;scalar=b.scalar
from address_link import image_bytes,address_fields,relocation_types
from rtl_catalog import canonical
sp=importlib.util.spec_from_file_location('_models53_rtti',EXP/'rtti.py');rtti53=importlib.util.module_from_spec(sp);sp.loader.exec_module(rtti53)
DIRS=['pascal-lwo-model','pascal-3ds-support','pascal-mesh-geometry','pascal-3ds-import']
TARGETS=json.loads((EXP/'targets.json').read_bytes())
def bound(pe,at,upper,names,sym,native=False):
 helper=(0x4048ec,0x404944)if native else(names['System.@ClassCreate'],names['System.@AfterConstruction'])
 if sym.endswith('.Create'):return b.constructor_body(pe,at,upper,helper)
 raw=image_bytes(pe,at,min(80,upper-at));frames=raw.count(bytes.fromhex('33c05568'))if raw[:3]==bytes.fromhex('558bec')else 0
 if frames:return b.scalar.bounded(pe,at,upper,0x404d1c if native else names['System.@HandleFinally'],frames)
 return b.bounded_body(pe,at,upper,profile='recovery')
def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='pascal-lwo-model',entry_point='LWOProbe.dpr',output_image='LWOProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-models53-'))
 for dr in DIRS:shutil.copytree(D/'recovered'/dr,out/dr,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'pascal-lwo-model/build/LWOProbe.map').read_text();entries=b.map_entries(text,c);names={q['symbol']:q['address']for q in entries};targets=dict(TARGETS)
 bs=json.loads((EXP/'bindings.json').read_bytes())
 bs.update(targets);bindings={names[k]:v for k,v in bs.items()if k in names}
 for k,v in {'ID_CLIP':0x8f6270,'ID_LAYR':0x8f6224,'ID_PNTS':0x8f6228,'ID_POLS':0x8f622c,'ID_PTAG':0x8f6268,'ID_SURF':0x8f6230,'ID_TAGS':0x8f6264,'ID_VMAP':0x8f6260,'ID_VMAD':0x8f626c,'ID_SMAN':0x8f625c}.items():
  key='C3LWObjects.'+k;assert image_bytes(c,names[key],4)==image_bytes(n,v,4);bs[key]=v;bindings[names[key]]=v
 for typename in ['TU2DynArray','TF4DynArray','TVec12DynArray','TLWPolsInfoDynArray','TLWPntsInfoDynArray','TLWVertexMapDynArray']:
  cs=rtti53.locate(c,typename);ns=rtti53.locate(n,typename);a=rtti53.schema(c,cs);z=rtti53.schema(n,ns);assert a==z,(a,z);label='RTTI.'+typename;names[label]=cs;bs[label]=ns;bindings[cs]=ns
 cs=struct.unpack('<I',image_bytes(c,rtti53.locate(c,'TLWVertexMapDynArray'),4))[0];_,q=rtti53.short(c,cs+1);cs=rtti53.u32(c,q+4)
 ns=struct.unpack('<I',image_bytes(n,rtti53.locate(n,'TLWVertexMapDynArray'),4))[0];_,q=rtti53.short(n,ns+1);ns=rtti53.u32(n,q+4)
 assert rtti53.schema(c,cs)==rtti53.schema(n,ns);names['RTTI.TLWVertexMap']=cs;bs['RTTI.TLWVertexMap']=ns;bindings[cs]=ns
 for cl in ['TList','Exception','TStringList']:
  cv,=b.meta.vmts(c,cl);nv,=b.meta.vmts(n,cl);names[cl+'.ClassRef']=cv-76;bs[cl+'.ClassRef']=nv-76;bindings[cv-76]=nv-76
 if 'C3LWObjects.FindSurfaceByTag'in targets:bindings[names['C3LWObjects.FindSurfaceByTag']]=targets['C3LWObjects.FindSurfaceByTag']
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 for cl,nv in json.loads((EXP/'classes.json').read_bytes()).items():
  cv,=b.meta.vmts(c,cl);bs[cl+'.ClassRef']=nv-76;names[cl+'.ClassRef']=cv-76;bindings[cv-76]=nv-76
 syms=b.code_symbols((out/'pascal-lwo-model/build/LWOProbe.map').read_text(),c,'C3LWObjects',allow_methods=True)
 syms.update(b.code_symbols((out/'pascal-lwo-model/build/LWOProbe.map').read_text(),c,'C3LWOImport',allow_methods=True))
 syms.update(b.code_symbols((out/'pascal-lwo-model/build/LWOProbe.map').read_text(),c,'C3OBJText',allow_methods=True))
 for source,native in [('TLWOVectorFile','TOSWLWOVectorFile'),('TModelMesh','TMeshObject'),('TModelNormalFaceGroup','TFGVertexNormalTexIndexList'),('TOBJVectorFile','TOSWOBJVectorFile'),('TMTLFile','TOSWMTLFile'),('EGLOBJFileError','EGLOBJFileError')]:
  cv,=b.meta.vmts(c,source);nv,=b.meta.vmts(n,native);names[source+'.ClassRef']=cv-76;bs[source+'.ClassRef']=nv-76;bindings[cv-76]=nv-76
 rows=[];native_starts=sorted(set(int(k)for k in index['ranges'])|set(targets.values()))
 consts=[]
 for sym,va in targets.items():
  if sym not in names:continue
  at=names[sym]
  if at not in syms:continue
  try:
   code,g=bound(c,at,syms[at]['upper_bound'],names,sym);upper=min(x for x in native_starts if x>va);raw,ng=bound(n,va,upper,names,sym,True)
   row=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
   if sym=='C3OBJText.TMTLFile.MaterialVectorProperty'and len(code)==len(raw):
    aa=address_fields(b.p.decode(code,at),at,c);zz=address_fields(b.p.decode(raw,va),va,n)
    for a,z in zip(aa,zz):
     if a.relative or z.relative:continue
     if b.relocation_types(c).get(a.target)==b.relocation_types(n).get(z.target)==3:
      cp=int.from_bytes(image_bytes(c,a.target,4),'little');np=int.from_bytes(image_bytes(n,z.target,4),'little')
      if cp==names['C3OBJSlots.NullHmgVector']:
       assert z.target==0x8fbd00 and image_bytes(c,cp,16)==image_bytes(n,np,16)==bytes(16)
       label='ImportedDefaultSlot.NullHmgVector';names[label]=a.target;bs[label]=z.target;bindings[a.target]=z.target;consts.append(dict(name=label,compiled_va=a.target,native_va=z.target,compiled_pointee=cp,native_pointee=np,hex=bytes(16).hex()))
   if sym.startswith('C3LWOImport.')and len(code)==len(raw):
    aa=address_fields(b.p.decode(code,at),at,c);zz=address_fields(b.p.decode(raw,va),va,n)
    if len(aa)==len(zz):
     for a,z in zip(aa,zz):
      if a.relative or z.relative:continue
      try:ca=image_bytes(c,a.target,4);na=image_bytes(n,z.target,4)
      except ValueError:continue
      if ca==na and ca in [x.encode()for x in ['LAYR','PNTS','POLS','SURF','TAGS','VMAP','PTAG','FACE','CURV','PTCH','MBAL','BONE','TXUV','WGHT','MNVW','MORF','SPOT','PART','SMGP']]:
       label='C3LWOImport.ID4.'+ca.decode()+'.'+format(z.target,'08X');names[label]=a.target;bs[label]=z.target;bindings[a.target]=z.target;consts.append(dict(name=label,compiled_va=a.target,native_va=z.target,hex=ca.hex()))
      elif b.relocation_types(c).get(a.target)==b.relocation_types(n).get(z.target)==3:
       cp=int.from_bytes(ca,'little');np=int.from_bytes(na,'little')
       labels=[k for k,v in names.items()if v==cp and k.startswith('C3LWObjects.')and(k.split('.')[-1].startswith(('ID_','POLS_TYPE_','PTAG_TYPE_','VMAP_TYPE_')))]
       if labels:
        value=image_bytes(c,cp,4);assert value==image_bytes(n,np,4)
        label='ImportedIDSlot.'+labels[0];names[label]=a.target;bs[label]=z.target;bindings[a.target]=z.target;consts.append(dict(name=label,compiled_va=a.target,native_va=z.target,compiled_pointee=cp,native_pointee=np,hex=value.hex()))
   try:row['patches']=b.p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='MATCH'
   except ValueError as e:row['status']=str(e)
  except ValueError as e:row=dict(symbol=sym,va=va,status=str(e))
  rows.append(row)
 print('matches',sum(q['status']=='MATCH'for q in rows),'full',sum(q.get('size',0)for q in rows if q['status']=='MATCH'),flush=True)
 for q in rows:
  if q['status']!='MATCH':print(hex(q['va']),q['symbol'],q.get('size'),q.get('native_size'),q['status'])

 r=dict(functions=rows,binding_names=bs,constant_evidence=consts,pins={k:v for k,v in pins.items()if k!='manifest_sha256'})
 return r,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
