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
FOLDER='pascal-xsound-set'
ROWS=[('SetPriority', 'Priority', 8600444, 23, 'Integer'), ('SetVolume', 'Volume', 8600492, 26, 'Single'), ('SetMinDistance', 'MinDistance', 8600544, 26, 'Single'), ('SetMaxDistance', 'MaxDistance', 8600596, 26, 'Single'), ('SetInsideConeAngle', 'InsideConeAngle', 8600648, 26, 'Single'), ('SetOutsideConeAngle', 'OutsideConeAngle', 8600700, 26, 'Single'), ('SetConeOutsideVolume', 'ConeOutsideVolume', 8600752, 26, 'Single'), ('SetNbLoops', 'NbLoops', 8600796, 23, 'Integer'), ('SetFrequency', 'Frequency', 8600836, 23, 'Integer'), ('SetVolumeRadius', 'VolumeRadius', 8600200, 36, 'Single'), ('SetMaxVolumeRadius', 'MaxVolumeRadius', 8600260, 36, 'Single')]
EXPECTED=['0015c934e263bb1a738f0796a53e0288ab855abc9a21fc29583d8f2f48923d4a', 'df1c382d8302e89d165dc132e48498b649872586ba16ba32380a40a83b819676', '4f3b3c3a336dae067eeb1706f0fe971eea43c23f3088f7db15b3d82cd366128d', '7b7b84450dd43e4198f69340ac47ac2cf3a89fae4d85f914d6a9b0978c04eb46', '827293a3ac4d06970c754135431653f459ac218440d740ce20782cf88bffe1c2', '956e9d0e0127fbfeb90d8a9c799c4926d7e27bb374741a9a9a1e250a735bfc3b', '71ceaa193d781c424d190bf09b30e24ce1328c1b74932d912e1d60864f7de733', '917750507d50bf8b3c7e30dc30ee1b40bb46aebbc37d30fce9f0b3be4b5dd9bd', '2ab675f796fc56b220b6998e5434ee8dcf2c7bf36bc7c327b3c6c8674a2acae2', '7f05fa64bcda4f7e9a4a723118edf27f1ae02501ea5ec170a4d58eee046b4b78', '2ce8260007e1d15ebf76d19ce567194c7708baeacdd48ba93c667b869e58396d']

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
 paths=[HERE/'verify.py',D/'reference/delphi_metadata.json',D/'experiments/network-sockets-20261115/verify.py',D/'experiments/controls-paired-20261119/inputs-sha256.json',D/'experiments/xsound-view-20261120/proof.json',*(PROJECT/FOLDER/x for x in ('XSoundSet.pas','Pilot.dpr','ABI.dpr'))]
 return {x.relative_to(ROOT).as_posix():sha(x) for x in paths}

def verify(home):
 oldpins=inputs();native,index,manifest,pins=p.inputs()
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());require(metadata['input_sha256']==pins['binary_sha256'],'Metadata image mismatch')
 classes={x['name']:x for x in metadata['classes']};vol=classes['TXSoundVolume'];base=classes['TOSWBaseSoundSource'];props={x['name']:x for x in vol['properties']};fields={x['name']:x for x in base['properties']}
 for name,extent in [('TXSoundVolume',204),('TOSWBaseSoundSource',88)]:
  cls=classes[name];require(cls['size']==extent and int.from_bytes(p.image_bytes(native,cls['vmt']-40,4),'little')==extent,'Native instance extent differs: '+name)
 for _,name,va,_,typ in ROWS:
  prop=props[name];require(prop['type']==typ and prop['set']=={'kind':'Static','value':va},'Property owner or ABI changed: '+name)
 require(props['SoundSource']['type']=='TOSWBaseSoundSource' and props['SoundSource']['get']=={'kind':'Static','value':0x833d30},'Different source boundary')
 targets={}
 for _,name,_,_,typ in ROWS:
  prop=fields[name];require(prop['type']==typ and prop['set']['kind']=='Static','Different source setter: '+name)
  targets[name]=prop['set']['value']
 sphere=classes['TOSWSphere'];radius=next(x for x in sphere['properties'] if x['name']=='Radius')
 require(radius['type']=='Single' and radius['set']=={'kind':'Static','value':0x879250},'Different sphere setter')
 previous=json.loads((D/'experiments/xsound-view-20261120/proof.json').read_bytes())
 witness,=[r for r in previous['functions'] if r['va']==0x833d30]
 require(witness['size']==15 and p.sha(p.image_bytes(native,0x833d30,15))==witness['native_sha256'],'Prior native getter differs')
 owners=json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']
 require(any(r['va']==0x833d30 and r['ranges']==[[0x833d30,0x833d3f]] and 'decomp/experiments/xsound-view-20261120/proof.json' in r['proof_sources'] for r in owners),'Source getter not accepted')
 for target in [*targets.values(),0x879250]:require(any(r['va']==target for r in owners),'Setter dependency not accepted: %x'%target)
 require(not home.exists(),'Use a new proof directory');home.mkdir(parents=True)
 src=PROJECT/FOLDER;dest=home/FOLDER;shutil.copytree(src,dest,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 settings=p.settings_for(manifest,FOLDER);compiled=compile_pascal(home,settings)
 text=(dest/'build/Pilot.map').read_text();entries=map_entries(text,compiled);mapped={}
 for e in entries:
  if e['segment']==1:mapped.setdefault(e['symbol'].casefold(),set()).add(e['address'])
 def addr(name):
  value,=mapped[('XSoundSet.TVolumeView.'+name).casefold()];return value
 pairs={addr('GetSource'):0x833d30,addr('SetSphereRadius'):0x879250}
 for name,target in targets.items():
  ca,=mapped[('XSoundSet.TSourceView.Set'+name).casefold()];pairs[ca]=target
 bounds=code_symbols(text,compiled,'XSoundSet',allow_methods=True)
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
  symbol='XSoundSet.TVolumeView.'+name;source=sc.source_owner(dest,symbol,text,compiled,ca,size)
  results.append(dict(symbol=symbol,map_symbol=symbol,name='TVolumeView.'+name,va=va,compiled_va=ca,size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],code=code.hex(),native=raw.hex(),compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=link['instruction_sizes'],patches=patches,graph=json_graph(cfg),native_graph=json_graph(ncfg),source=dict(source,path=FOLDER+'/XSoundSet.pas'),status='full_pascal_exact',link_proof=link,property=property_name))
 abi=p.settings_for(manifest,FOLDER);abi.update(entry_point='ABI.dpr',output_image='ABI.exe');compile_pascal(home,abi);r=subprocess.run([str(dest/'build/ABI.exe')],capture_output=True,timeout=20);require(r.returncode==0,'Borrowed view ABI differs')
 layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory=FOLDER,entry_point='Pilot.dpr',output_image='Pilot.dll',module=MODULE,claim='Borrowed XSound parameter setters',origin='recovered_pascal',sources=[dict(path=FOLDER+'/'+n,sha256=sha(src/n)) for n in ('XSoundSet.pas','Pilot.dpr','ABI.dpr')],functions=[])
 for r in results:layer['functions'].append(dict(unit='XSoundSet',name=r['name'],map_symbol=r['symbol'],va=r['va'],size=r['size'],indexed_bytes=r['size'],instructions=len(r['instruction_sizes']),link_proof=r['link_proof'],baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(r['va']-manifest['image_base'])))
 output=dict(module=MODULE,functions=results,accepted_count=len(results),full_native_bytes=297,indexed_bytes=297,outside_index_bytes=0,sources={x['path']:x['sha256'] for x in layer['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},bindings={'GetSource':{'compiled':addr('GetSource'),'native':0x833d30,'basis':'RTTI and prior accepted body'},'source_setters':targets,'sphere_radius':0x879250},abi='ABI.dpr passed; Single, Integer and Pointer are 4 bytes; RTTI and complete native CFG/replay confirm call ABI',source_edit_completed=False,runtime_tested=False)
 require(inputs()==oldpins,'Proof inputs changed during compilation');return manifest,layer,output,oldpins

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');args=ap.parse_args()
 manifest,layer,report,pins=verify(ROOT/'.local'/('xsound-view-'+uuid4().hex[:10]));old=[x for x in manifest['pascal_layers'] if x.get('module')==MODULE]
 if args.install:
  json.dumps(report);json.dumps(pins)
  require(not old and not (HERE/'proof.json').exists(),'Already installed');manifest['pascal_layers'].append(layer);(PROJECT/'project.json').write_bytes(v.ENC(manifest));write_json(HERE/'proof.json',report);write_json(HERE/'inputs-sha256.json',pins)
 else:
  require(old==[layer] and json.loads((HERE/'proof.json').read_bytes())==report and json.loads((HERE/'inputs-sha256.json').read_bytes())==pins,'Fresh evidence differs')
 print('XSound: 11 bodies / 297 bytes verified')
if __name__=='__main__':main()
