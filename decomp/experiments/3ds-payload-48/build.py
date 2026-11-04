"""Pinned full decoder/release CFG and D7 case proof; no old checker changes."""
import sys,json,copy,shutil,tempfile,struct,importlib.util
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('3DS48 requires enabled assertions')
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
spec=importlib.util.spec_from_file_location('_3ds48_parent',D/'experiments/3ds-support-47/build.py');parent=importlib.util.module_from_spec(spec);spec.loader.exec_module(parent)
p=parent.p;carrier_compile=parent.carrier_compile;capstone=parent.capstone;d7_case_link=parent.d7_case_link
import d7_case_copy_link
from library_batch import map_entries
from graph_link import code_symbols
from rtl_catalog import canonical
TARGETS={'C3Payload3DS.TFile3DSPayload.ReadChunkData':0x54c79c,'C3PayloadMemory.FreeChunkData':0x547c2c}

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:cfg[k]=str((D/'recovered'/cfg[k]).resolve())
 for k in ['libraries','compiler_support']:
  for q in cfg.get(k,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='pascal-3ds-payload',entry_point='PayloadProbe.dpr',output_image='PayloadProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-3ds48-'))
 for name in ['pascal-3ds-payload','pascal-3ds-support']:shutil.copytree(D/'recovered'/name,out/name,ignore=shutil.ignore_patterns('build','__pycache__'))
 c=carrier_compile.compile_carrier(out,cfg);text=(out/'pascal-3ds-payload/build/PayloadProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries}
 syms={}
 for unit in ['C3Payload3DS','C3PayloadMemory']:syms.update(code_symbols(text,c,unit,allow_methods=True))
 bs=dict(TARGETS);bs.update({'C3File3DS.'+k:v for k,v in parent.TARGETS.items()});bs.update({'C3Utils3DS.'+k:v for k,v in parent.BOUNDARIES.items()})
 bs.update({'System.@HandleFinally':0x404d1c,'System.@ClassCreate':0x4048ec,'System.@AfterConstruction':0x404944,'System.@BeforeDestruction':0x404954,'System.@ClassDestroy':0x40493c,'SysUtils.AllocMem':0x40bc58,'Classes.TStream.GetPosition':0x427c64,'Classes.TStream.SetPosition':0x427c84,'Classes.TStream.ReadBuffer':0x427e90})
 bindings={names[k]:v for k,v in bs.items()if k in names}
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for q in cat['matches']+cat['identities']:
  if canonical(q['symbol'])in cn:bindings[cn[canonical(q['symbol'])]]=int(q['address'],16)
 rows=[]
 for sym,va in TARGETS.items():
  at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va)
  try:
   checker=d7_case_copy_link if sym.startswith('C3Payload3DS.')else d7_case_link
   code,g,_,_=checker.bounded(c,at,syms[at]['upper_bound'],[names['System.@HandleFinally']]);raw,ng,_,_=checker.bounded(n,va,upper,[0x404d1c])
   q=dict(symbol=sym,va=va,compiled_va=at,size=len(code),native_size=len(raw),code=code.hex(),native=raw.hex(),graph=g,native_graph=ng)
   try:q['patches']=checker.prove(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,))[0];q['status']='MATCH'
   except ValueError as e:q['status']=str(e)
   for label,pe,start,blob in [('compiled',c,at,code),('native',n,va,raw)]:
    (out/(sym+'.'+label+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(blob,start))+'\n')
  except ValueError as e:q=dict(symbol=sym,va=va,status=str(e))
  print(sym,q.get('size'),q.get('native_size'),q['status'],flush=True);rows.append(q)
 r={'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}}
 (ROOT/'.local/probe48.json').write_text(json.dumps(dict(r,out=str(out),names=names),indent=2,default=vars)+'\n',encoding='utf-8',newline='\n');print(out,flush=True)
 return r,c,n,index,names,bindings,out,cfg,entries
if __name__=='__main__':run()
