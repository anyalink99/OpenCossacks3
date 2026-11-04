import sys,json,copy,shutil,tempfile,re,struct
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];sys.path.insert(0,str(D/'toolchain/c3'));sys.path.insert(0,str(D/'experiments/save-replay-13'));sys.path.insert(0,str(D/'experiments/save-replay-38'))
import ghidra_rpc_pilot as p,scalar_result_bounds,carrier_compile,capstone
from library_batch import map_entries
from graph_link import code_symbols
from rtl_catalog import canonical
from address_link import image_bytes,relocation_types

def run():
 n,index,m,pins=p.inputs();cfg=copy.deepcopy(m['pascal'])
 for key in ['compiler','library_directory']:cfg[key]=str((D/'recovered'/cfg[key]).resolve())
 for key in ['libraries','compiler_support']:
  for q in cfg.get(key,[]):q['path']=str((D/'recovered'/q['path']).resolve())
 cfg.update(compiler_profile=carrier_compile.PROFILE,source_directory='src',entry_point='GroupProbe.dpr',output_image='GroupProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3-g39-'));(out/'src').mkdir();available={}
 for f in sorted((D/'recovered').glob('*/*.pas')):available.setdefault(f.stem.lower(),[]).append(f)
 pending=['c3groupstreams'];chosen={}
 while pending:
  key=pending.pop()
  if key in chosen:continue
  choices=available[key];assert len({f.read_bytes()for f in choices})==1,choices
  f=choices[0];chosen[key]=f
  for uses in re.findall(r'\buses\s+([^;]+);',f.read_text(),re.I):
   for name in uses.split(','):
    k=name.strip().lower()
    if k in available:pending.append(k)
 for f in chosen.values():shutil.copy2(f,out/'src'/f.name)
 for f in (D/'recovered/pascal-group-streams').glob('*.dpr'):shutil.copy2(f,out/'src'/f.name)
 print('archive',out,flush=True);c=carrier_compile.compile_carrier(out,cfg)
 text=(out/'src/build/GroupProbe.map').read_text();entries=map_entries(text,c);names={q['symbol']:q['address']for q in entries}
 bs=json.loads((D/'experiments/save-replay-38/proof.json').read_bytes())['binding_names'];bs.update(json.loads((EXP/'native-bindings.json').read_bytes()))
 bs.update({'C3GroupStreams.TGroup.Load':0x7b0598,'C3GroupStreams.TGroup.Save':0x7b0e38})
 bindings={names[k]:v for k,v in bs.items()if k in names};catalog=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()}
 for row in catalog['matches']+catalog['identities']:
  if canonical(row['symbol'])in cn:bindings[cn[canonical(row['symbol'])]]=int(row['address'],16)
 rel=relocation_types(c);glob=names['C3GroupGlobals.Clock'];slots=[]
 for at,kind in rel.items():
  sec=c.get_section_by_rva(at-c.OPTIONAL_HEADER.ImageBase)
  if kind==3 and sec and not(sec.Characteristics&0x20000000)and struct.unpack('<I',image_bytes(c,at,4))[0]==glob:slots.append(at)
 assert len(slots)==1,slots
 bindings[slots[0]]=0x8fc414;bs['C3GroupGlobals.ImportClock']=0x8fc414;names['C3GroupGlobals.ImportClock']=slots[0]
 import importlib.util
 spec=importlib.util.spec_from_file_location('_group_metadata18',D/'experiments/save-replay-18/metadata_contract.py');meta=importlib.util.module_from_spec(spec);spec.loader.exec_module(meta)
 vmt,=meta.vmts(c,'TMember');bindings[vmt-76]=0x7c3160;names['C3GroupStreams.NativeMemberClassRef']=vmt-76;bs['C3GroupStreams.NativeMemberClassRef']=0x7c3160
 syms=code_symbols(text,c,'C3GroupStreams',allow_methods=True);rows=[]
 for sym,va in [('C3GroupStreams.TGroup.Load',0x7b0598),('C3GroupStreams.TGroup.Save',0x7b0e38)]:
  at=names[sym];upper=min(int(k)for k in index['ranges']if int(k)>va);row={'symbol':sym,'va':va,'compiled_va':at,'upper':syms[at]['upper_bound'],'native_upper':upper}
  raw,ng=scalar_result_bounds.bounded(n,va,upper,0x404d1c,1);row.update(native=raw.hex(),native_size=len(raw),native_graph=ng)
  code=c.get_data(at-c.OPTIONAL_HEADER.ImageBase,syms[at]['upper_bound']-at)
  try:
   code,g=scalar_result_bounds.bounded(c,at,syms[at]['upper_bound'],names['System.@HandleFinally'],1);row.update(code=code.hex(),size=len(code),graph=g)
   row['patches']=p.prove_body(code,at,c,raw,va,n,bindings,spans=[],finally_handlers=(0x404d1c,));row['status']='MATCH'
  except ValueError as e:row['status']=str(e);row.setdefault('code',code.hex());row.setdefault('size',len(code))
  (out/(sym+'.asm')).write_text('\n'.join('%08X %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)for i in capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32).disasm(code,at)))
  rows.append(row);print(sym,row['size'],row['native_size'],row['status'],flush=True)
 return {'functions':rows,'binding_names':bs,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'}},c,n,index,names,bindings,out,cfg,entries,chosen

if __name__=='__main__':
 r,c,n,index,names,bindings,out,cfg,entries,chosen=run();assert all(q['status']=='MATCH'for q in r['functions']);print('matched',len(r['functions']))
