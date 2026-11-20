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
FOLDER='pascal-xsound-state'
ROWS=[('GetPlaying', 'Playing', 8600380, 17, 'Boolean'), ('GetMute', 'Mute', 8600896, 15, 'Boolean'), ('GetKillSndOutOfRad', 'KillSndOutOfRad', 8600936, 18, 'Boolean'), ('SetKillSndOutOfRad', 'KillSndOutOfRad', 8600956, 26, 'Boolean'), ('GetPause', 'Pause', 8600984, 15, 'Boolean'), ('GetRandomOffset', 'RandomOffset', 8601024, 18, 'Integer'), ('SetRandomOffset', 'RandomOffset', 8601044, 26, 'Integer')]
EXPECTED=['4d8a7ef6b045afbd10a4557972e661eaf9519fcbf6278c10962832542281654d', 'a30cc9714bee5cc1a91b07012926f0165756d44b9c9ab20cdce894eff1d8fc01', 'c6b9f2d70860bfd5f92aa81c365575518c3ce3e7c6b0ece1cb3b0fb86c807dab', 'e7b735b17c433c441ff419d4820dca67667b4a3887edfd8deccb97600e792b23', '8ec351c6ae0742b09b2a56fd99d03dfdc3d0b7aea44a28b32c740e23c7385adb', '81e610d8d3b1c9e9d79a76218293899aaa921a2bf1ad193ca0fe82792ca64e97', 'a09b6e1e28e6ce4d2020826fef8a65fa6e411edd2807a2d39e5948087b7ff544']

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
 paths=[HERE/'verify.py',D/'reference/delphi_metadata.json',D/'experiments/network-sockets-20261115/verify.py',D/'experiments/controls-paired-20261119/inputs-sha256.json',D/'experiments/xsound-view-20261120/proof.json',*(PROJECT/FOLDER/x for x in ('XSoundState.pas','Pilot.dpr','ABI.dpr'))]
 return {x.relative_to(ROOT).as_posix():sha(x) for x in paths}

def verify(home):
 oldpins=inputs();native,index,manifest,pins=p.inputs()
 metadata=json.loads((D/'reference/delphi_metadata.json').read_bytes());require(metadata['input_sha256']==pins['binary_sha256'],'Metadata image mismatch')
 classes={x['name']:x for x in metadata['classes']};vol=classes['TXSoundVolume'];base=classes['TOSWBaseSoundSource'];props={x['name']:x for x in vol['properties']};fields={x['name']:x for x in base['properties']}
 for name,extent in [('TXSoundVolume',204),('TOSWBSoundEmitter',88),('TOSWBaseSoundSource',88)]:
  cls=classes[name];require(cls['size']==extent and int.from_bytes(p.image_bytes(native,cls['vmt']-40,4),'little')==extent,'Native instance extent differs: '+name)
 for method,name,va,_,typ in ROWS:
  prop=props[name];require(prop['type']==typ and prop['set' if method.startswith('Set') else 'get']=={'kind':'Static','value':va},'Property owner or ABI changed: '+name)
 require(props['SoundEmitter']['type']=='TOSWBSoundEmitter' and props['SoundEmitter']['get']=={'kind':'Static','value':0x833d1c},'Different emitter boundary')
 for name,offset,typ in [('KillSndOutOfRad',12,'Boolean'),('RandomOffset',84,'Integer')]:
  prop=fields[name];require(prop['type']==typ and prop['get']=={'kind':'Field','value':offset} and prop['set']['kind']=='Static','Different source property: '+name)
 targets={'SetKillOutOfRad':fields['KillSndOutOfRad']['set']['value'],'SetRandomOffset':fields['RandomOffset']['set']['value']}
 require(targets=={'SetKillOutOfRad':0x515e20,'SetRandomOffset':0x515e24},'Different setter targets')
 previous=json.loads((D/'experiments/xsound-view-20261120/proof.json').read_bytes());witness,=[r for r in previous['functions'] if r['va']==0x833d30]
 require(witness['size']==15 and p.sha(p.image_bytes(native,0x833d30,15))==witness['native_sha256'],'Prior native getter differs')
 owners=json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']
 require(any(r['va']==0x833d30 and 'decomp/experiments/xsound-view-20261120/proof.json' in r['proof_sources'] for r in owners),'Source getter not accepted')
 for target in [*targets.values(),0x516980]:require(any(r['va']==target for r in owners),'Dependency not accepted: %x'%target)
 require(p.image_bytes(native,0x516980,4)==bytes.fromhex('8a4014c3'),'Playing helper differs')
 require(not home.exists(),'Use a new proof directory');home.mkdir(parents=True)
 src=PROJECT/FOLDER;dest=home/FOLDER;shutil.copytree(src,dest,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 settings=p.settings_for(manifest,FOLDER);compiled=compile_pascal(home,settings)
 text=(dest/'build/Pilot.map').read_text();entries=map_entries(text,compiled);mapped={}
 for e in entries:
  if e['segment']==1:mapped.setdefault(e['symbol'].casefold(),set()).add(e['address'])
 def addr(name):
  value,=mapped[('XSoundState.TVolumeView.'+name).casefold()];return value
 pairs={addr('GetEmitter'):0x833d1c}
 for name,target in targets.items():
  ca,=mapped[('XSoundState.TSourceView.'+name).casefold()];pairs[ca]=target
 playing,=mapped['xsoundstate.temitterview.playing'];pairs[playing]=0x516980
 bounds=code_symbols(text,compiled,'XSoundState',allow_methods=True)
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
  symbol='XSoundState.TVolumeView.'+name;source=sc.source_owner(dest,symbol,text,compiled,ca,size)
  results.append(dict(symbol=symbol,map_symbol=symbol,name='TVolumeView.'+name,va=va,compiled_va=ca,size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],code=code.hex(),native=raw.hex(),compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=link['instruction_sizes'],patches=patches,graph=json_graph(cfg),native_graph=json_graph(ncfg),source=dict(source,path=FOLDER+'/XSoundState.pas'),status='full_pascal_exact',link_proof=link,property=property_name))
 abi=p.settings_for(manifest,FOLDER);abi.update(entry_point='ABI.dpr',output_image='ABI.exe');compile_pascal(home,abi);r=subprocess.run([str(dest/'build/ABI.exe')],capture_output=True,timeout=20);require(r.returncode==0,'Borrowed view ABI differs')
 layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory=FOLDER,entry_point='Pilot.dpr',output_image='Pilot.dll',module=MODULE,claim='Borrowed XSound emitter state accessors',origin='recovered_pascal',sources=[dict(path=FOLDER+'/'+n,sha256=sha(src/n)) for n in ('XSoundState.pas','Pilot.dpr','ABI.dpr')],functions=[])
 for r in results:layer['functions'].append(dict(unit='XSoundState',name=r['name'],map_symbol=r['symbol'],va=r['va'],size=r['size'],indexed_bytes=r['size'],instructions=len(r['instruction_sizes']),link_proof=r['link_proof'],baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(r['va']-manifest['image_base'])))
 output=dict(module=MODULE,functions=results,accepted_count=len(results),full_native_bytes=135,indexed_bytes=135,outside_index_bytes=0,sources={x['path']:x['sha256'] for x in layer['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},bindings={'GetEmitter':{'compiled':addr('GetEmitter'),'native':0x833d1c,'basis':'TXSoundVolume.SoundEmitter RTTI'},'source_setters':targets,'playing_helper':0x516980},abi='ABI.dpr passed; Boolean byte, Integer and Pointer 4 bytes, native VMT extents and field offsets checked',source_edit_completed=False,runtime_tested=False)
 require(inputs()==oldpins,'Proof inputs changed during compilation');return manifest,layer,output,oldpins

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');args=ap.parse_args()
 manifest,layer,report,pins=verify(ROOT/'.local'/('xsound-view-'+uuid4().hex[:10]));old=[x for x in manifest['pascal_layers'] if x.get('module')==MODULE]
 if args.install:
  json.dumps(report);json.dumps(pins)
  require(not old and not (HERE/'proof.json').exists(),'Already installed');manifest['pascal_layers'].append(layer);(PROJECT/'project.json').write_bytes(v.ENC(manifest));write_json(HERE/'proof.json',report);write_json(HERE/'inputs-sha256.json',pins)
 else:
  require(old==[layer] and json.loads((HERE/'proof.json').read_bytes())==report and json.loads((HERE/'inputs-sha256.json').read_bytes())==pins,'Fresh evidence differs')
 print('XSound: 7 bodies / 135 bytes verified')
if __name__=='__main__':main()
