"""Strict source, RTTI, ABI and replay proof for borrowed XSound accessors."""
import argparse, copy, dataclasses, hashlib, importlib.util, json, shutil, subprocess, sys
from pathlib import Path
from uuid import uuid4
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]; D=ROOT/'decomp'; PROJECT=D/'recovered'; MODULE=HERE.name
sys.path.insert(0,str(D/'toolchain/c3'))
sys.path.insert(0,str(D/'experiments/controls-paired-20261119'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal,write_json
from graph_link import bounded_body,code_symbols
from address_link import prove_body,decode,replay_link
from library_batch import map_entries
from trial import v
spec=importlib.util.spec_from_file_location('_xsound_source',D/'experiments/network-sockets-20261115/verify.py')
sc=importlib.util.module_from_spec(spec);spec.loader.exec_module(sc)
FOLDER='pascal-xsound-view'
ROWS=[('GetSource','SoundSource',0x833d30,15,'TOSWBaseSoundSource'),('GetRadius','VolumeRadius',0x833a70,23,'Single'),('GetMaxRadius','MaxVolumeRadius',0x833aac,23,'Single')]
EXPECTED=['93ccebc951c3882b5ec51ebcd9ca8b1588f7ff2cbdc6ce0858d47602ccab312d','7554dc12076aee0dc317d1c961354be39ce4ffeaf1c853a0b433561fc9f0fc36','929bffaf403a66866b26c8805a6b3b8a6dd550be1ca5434d8802ec2adda6063b']

def sha(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def json_graph(value):
 if dataclasses.is_dataclass(value):return json_graph(dataclasses.asdict(value))
 if isinstance(value,dict):return {k:json_graph(v) for k,v in value.items()}
 if isinstance(value,(tuple,list)):return [json_graph(v) for v in value]
 return value
def require(ok,message):
 if not ok:raise ValueError(message)
def inputs():
 base=json.loads((D/'experiments/controls-paired-20261119/inputs-sha256.json').read_bytes())
 for path,h in base.items():require(sha(D/path)==h,'Historical input changed: '+path)
 paths=[HERE/'verify.py',D/'reference/delphi_metadata.json',D/'experiments/network-sockets-20261115/verify.py',D/'experiments/controls-paired-20261119/inputs-sha256.json',*(PROJECT/FOLDER/x for x in ('XSoundProbe.pas','Pilot.dpr','ABI.dpr'))]
 return {x.relative_to(ROOT).as_posix():sha(x) for x in paths}

def verify(home):
 oldpins=inputs();native,index,manifest,pins=p.inputs()
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());require(metadata['input_sha256']==pins['binary_sha256'],'Metadata image mismatch')
 classes={x['name']:x for x in metadata['classes']};vol=classes['TXSoundVolume'];base=classes['TOSWBaseSoundSource'];props={x['name']:x for x in vol['properties']};fields={x['name']:x for x in base['properties']}
 for name,extent in [('TXSoundVolume',204),('TOSWBSoundEmitter',88),('TOSWBaseSoundSource',88)]:
  cls=classes[name];require(cls['size']==extent and int.from_bytes(p.image_bytes(native,cls['vmt']-40,4),'little')==extent,'Native instance extent differs: '+name)
 for _,name,va,_,typ in ROWS:
  prop=props[name];require(prop['type']==typ and prop['get']=={'kind':'Static','value':va},'Property owner or ABI changed: '+name)
 require(props['SoundEmitter']['type']=='TOSWBSoundEmitter' and props['SoundEmitter']['get']=={'kind':'Static','value':0x833d1c},'Different emitter boundary')
 for name,offset in [('VolumeRadius',0x4c),('MaxVolumeRadius',0x50)]:
  require(fields[name]['type']=='Single' and fields[name]['get']=={'kind':'Field','value':offset},'Different source field')
 require(not home.exists(),'Use a new proof directory');home.mkdir(parents=True)
 src=PROJECT/FOLDER;dest=home/FOLDER;shutil.copytree(src,dest,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 settings=p.settings_for(manifest,FOLDER);compiled=compile_pascal(home,settings)
 text=(dest/'build/Pilot.map').read_text();entries=map_entries(text,compiled);mapped={}
 for e in entries:
  if e['segment']==1:mapped.setdefault(e['symbol'].casefold(),set()).add(e['address'])
 def addr(name):
  value,=mapped[('XSoundProbe.TVolumeView.'+name).casefold()];return value
 pairs={addr('GetEmitter'):0x833d1c,addr('GetSource'):0x833d30};bounds=code_symbols(text,compiled,'XSoundProbe',allow_methods=True)
 results=[];occupied=[(r['va'],r['va']+r['size']) for layer in [manifest['pascal'],*manifest['pascal_layers']] if layer.get('module')!=MODULE for r in layer['functions']];ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions'];report=(HERE/'proof.json').relative_to(ROOT).as_posix()
 for (name,property_name,va,size,typ),expected in zip(ROWS,EXPECTED):
  require(index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+size)],'Native range changed')
  require(not any(chunk['start']<va+size and va<chunk['end'] for key,owner in index['ranges'].items() if int(key)!=va for chunk in owner['chunks']),'Native owner overlap')
  require(not any(a<va+size and va<b for a,b in occupied),'Layer overlap')
  for owner in ledger:
   if any(a<va+size and va<b for a,b in owner['ranges']):require(owner['va']==va and owner['ranges']==[[va,va+size]] and report in owner['proof_sources'],'Ledger overlap')
  ca=addr(name);code,cfg=bounded_body(compiled,ca,bounds[ca]['upper_bound'],profile='recovery');raw,ncfg=bounded_body(native,va,va+size,profile='recovery');require(len(code)==len(raw)==size and p.sha(raw)==expected,'Body extent or hash changed')
  patches=prove_body(code,ca,compiled,raw,va,native,pairs);link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=[i.size for i in decode(code,ca)],patches=patches)
  require(replay_link(code,ca,compiled,va,link)==raw,'Replay differs')
  symbol='XSoundProbe.TVolumeView.'+name;source=sc.source_owner(dest,symbol,text,compiled,ca,size)
  results.append(dict(symbol=symbol,map_symbol=symbol,name='TVolumeView.'+name,va=va,compiled_va=ca,size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],code=code.hex(),native=raw.hex(),compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=link['instruction_sizes'],patches=patches,graph=json_graph(cfg),native_graph=json_graph(ncfg),source=dict(source,path=FOLDER+'/XSoundProbe.pas'),status='full_pascal_exact',link_proof=link,property=property_name))
 abi=p.settings_for(manifest,FOLDER);abi.update(entry_point='ABI.dpr',output_image='ABI.exe');compile_pascal(home,abi);r=subprocess.run([str(dest/'build/ABI.exe')],capture_output=True,timeout=20);require(r.returncode==0,'Borrowed view ABI differs')
 layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory=FOLDER,entry_point='Pilot.dpr',output_image='Pilot.dll',module=MODULE,claim='Borrowed XSound source and radius getters',origin='recovered_pascal',sources=[dict(path=FOLDER+'/'+n,sha256=sha(src/n)) for n in ('XSoundProbe.pas','Pilot.dpr','ABI.dpr')],functions=[])
 for r in results:layer['functions'].append(dict(unit='XSoundProbe',name=r['name'],map_symbol=r['symbol'],va=r['va'],size=r['size'],indexed_bytes=r['size'],instructions=len(r['instruction_sizes']),link_proof=r['link_proof'],baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(r['va']-manifest['image_base'])))
 output=dict(module=MODULE,functions=results,accepted_count=len(results),full_native_bytes=61,indexed_bytes=61,outside_index_bytes=0,sources={x['path']:x['sha256'] for x in layer['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},bindings={'GetEmitter':{'compiled':addr('GetEmitter'),'native':0x833d1c,'basis':'TXSoundVolume.SoundEmitter published RTTI'},'GetSource':{'compiled':addr('GetSource'),'native':0x833d30,'basis':'TXSoundVolume.SoundSource published RTTI and complete body'}},abi='ABI.dpr passed; pointer 4, source offset 0x18, Single fields 0x4c and 0x50',source_edit_completed=False,runtime_tested=False)
 require(inputs()==oldpins,'Proof inputs changed during compilation');return manifest,layer,output,oldpins

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');args=ap.parse_args()
 manifest,layer,report,pins=verify(ROOT/'.local'/('xsound-view-'+uuid4().hex[:10]));old=[x for x in manifest['pascal_layers'] if x.get('module')==MODULE]
 if args.install:
  json.dumps(report);json.dumps(pins)
  require(not old and not (HERE/'proof.json').exists(),'Already installed');manifest['pascal_layers'].append(layer);(PROJECT/'project.json').write_bytes(v.ENC(manifest));write_json(HERE/'proof.json',report);write_json(HERE/'inputs-sha256.json',pins)
 else:
  require(old==[layer] and json.loads((HERE/'proof.json').read_bytes())==report and json.loads((HERE/'inputs-sha256.json').read_bytes())==pins,'Fresh evidence differs')
 print('XSound: 3 bodies / 61 bytes verified')
if __name__=='__main__':main()
