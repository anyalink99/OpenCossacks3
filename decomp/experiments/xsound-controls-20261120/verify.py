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
FOLDER='pascal-xsound-controls'
ROWS = [
 ('TSourceView.ResolveSample', 0x5151e8, 49, '358026dfb8333d88ff98d99082eff915e1271b3f6860b47448b596b522cde6d8'),
 ('TSourceView.GetSoundLibrary', 0x51533c, 31, 'da34d235bd8dc7c42c3d562c6203309ed6736fcebf3829992d8a5d26ce352c37'),
 ('TSourceView.SetSoundLibrary', 0x51535c, 51, '7228cacdd27b5a2baa9c01ba0b788c242108035157ac1d5442b92b4c51f328ee'),
 ('TSourceView.SetSoundName', 0x515390, 42, '24d51080f63d6fc1d6187008afcbfe4ee97394f5bc58c909f17a981056c243d8'),
 ('TVolumeView.SetSoundName', 0x833b04, 55, '557ea2ebc29e7a42c11fcfc1a868589e228f156596380e0db493d505e47a25bb'),
 ('TVolumeView.SetPlaying', 0x833b50, 27, 'eca60fb6d87665ebfd36136884b3245159d5639eb82012bf598a279d3ef89554'),
 ('TVolumeView.GetSoundEmitter', 0x833d1c, 17, 'd7234cbc470967a9e80f89c1de092486b1e8082c017959b8f9690b2e0c8e62d8'),
 ('TVolumeView.SetMute', 0x833d50, 23, 'f46e798e3e709fbbe4c23fa40df63798bbf97f99315539d9ba929ce8015b01ed'),
 ('TVolumeView.SetPause', 0x833da8, 23, 'c50bdf9c1a0a18b526f878736f4ac88e581b14efc8c23902c3a1d5930aad298b'),
]

ENTRY_BINDINGS = {
 'XSoundControls.TSamplesView.Find': (0x514d0c, 81, 'b456a7282da25d9df5b32e5c666b23cc7b0c7e7d4a23a8bbb564a99addd66140'),
 'XSoundControls.FindLibrary': (0x514928, 84, '6a81ea5d5f93325c608d0e18e3d2ce161d3049a2102ae7c68576629567a6bd97'),
 'XSoundControls.TEmitterView.SetPlaying': (0x516b70, 145, '8bb7b267c08480e815b8416634decb4dfbaaf543bdcff9d3669599c3aab5d039'),
 'XSoundControls.TEmitterView.SetMute': (0x516c54, 33, '28c6907fae7ab37909e5fc7922d1f98527e3840fdf7465242165646864424079'),
 'XSoundControls.TEmitterView.SetPause': (0x516c78, 33, '3c54fbaa9bc24c6835ba85e38192b556d28b09c8efb2a5dec89c073ed84738e0'),
 'XSoundControls.TBehavioursView.FindOrCreateEmitter': (0x51497c, 52, '468db4b7f768757b67c85af46cde384fd487944c5ecfcf4ecc230283f4de3889'),
 'XSoundControls.TVolumeView.GetBehaviours': (0x4cc3e4, 40, 'c0a552d7ffee96c876a03c404ce06b5f4a02436d1953bd4463af0c2dac70ad40'),
 'System.@LStrAsg': (0x405454, 67, '6609e61cb72ed05dc7297a977f1d5fa5f19ef7bf93e31d5e004952be69632147'),
 'System.@LStrClr': (0x405400, 35, '029203b23c8e6963239912b32524c1b7ad606610bcd34566ace1d3e2e84f9dd9'),
 'SysUtils.SameText': (0x40be30, 35, 'adc0966b90790d9136a4b8d045c42830ddc04d6b26474f5fab29b5391fc55dc5'),
}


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
 paths=[HERE/'verify.py',D/'reference/delphi_metadata.json',D/'experiments/network-sockets-20261115/verify.py',D/'experiments/controls-paired-20261119/inputs-sha256.json',D/'experiments/xsound-view-20261120/proof.json',*(PROJECT/FOLDER/x for x in ('XSoundControls.pas','Pilot.dpr','ABI.dpr'))]
 return {x.relative_to(ROOT).as_posix():sha(x) for x in paths}

def verify(home, exclude=()):
 oldpins = inputs()
 native, index, manifest, pins = p.inputs()
 metadata = json.loads((D/'reference/delphi_metadata.json').read_bytes())
 require(metadata['input_sha256'] == pins['binary_sha256'], 'Metadata image mismatch')
 classes = {row['name']: row for row in metadata['classes']}
 def props(name, extent):
  cls = classes[name]
  require(cls['size'] == extent and int.from_bytes(p.image_bytes(native, cls['vmt']-40, 4), 'little') == extent, 'Native instance extent differs: '+name)
  return {row['name']:row for row in cls['properties']}

 for name, extent, fields in [
  ('TXSoundVolume', 204, [
   ('SoundName', 'String', 'set', 'Static', 0x833b04),
   ('Playing', 'Boolean', 'set', 'Static', 0x833b50),
   ('SoundEmitter', 'TOSWBSoundEmitter', 'get', 'Static', 0x833d1c),
   ('Mute', 'Boolean', 'set', 'Static', 0x833d50),
   ('Pause', 'Boolean', 'set', 'Static', 0x833da8),
   ('SoundSource', 'TOSWBaseSoundSource', 'get', 'Static', 0x833d30),
  ]),
  ('TOSWBaseSoundSource', 88, [
   ('SoundLibraryName', 'String', 'get', 'Field', 0x34),
   ('SoundLibrary', 'TOSWSoundLibrary', 'get', 'Static', 0x51533c),
   ('SoundLibrary', 'TOSWSoundLibrary', 'set', 'Static', 0x51535c),
   ('SoundName', 'String', 'get', 'Field', 0x3c),
   ('SoundName', 'String', 'set', 'Static', 0x515390),
  ]),
  ('TOSWSoundSample', 72, [('Requested', 'Boolean', 'get', 'Field', 0x45)]),
  ('TOSWSoundLibrary', 52, [('Samples', 'TOSWSoundSamples', 'get', 'Field', 0x30)]),
  ('TOSWImmaterialSceneObject', 168, [('Behaviours', 'TOSWBehaviours', 'get', 'Static', 0x4cc3e4)]),
 ]:
  properties = props(name, extent)
  for field, typ, direction, kind, value in fields:
   row = properties[field]
   require(row['type'] == typ and row[direction] == {'kind':kind,'value':value}, 'Native property differs: '+name+'.'+field)
 props('TOSWBSoundEmitter', 88)

 for symbol, (va, size, expected) in ENTRY_BINDINGS.items():
  require(index['ranges'][str(va)]['chunks'] == [dict(start=va,end=va+size)], 'Binding range differs: '+symbol)
  require(p.sha(p.image_bytes(native, va, size)) == expected, 'Binding bytes differ: '+symbol)
 previous=json.loads((D/'experiments/xsound-view-20261120/proof.json').read_bytes())
 witness, = [row for row in previous['functions'] if row['va'] == 0x833d30]
 require(p.sha(p.image_bytes(native, 0x833d30, witness['size'])) == witness['native_sha256'], 'Prior source getter differs')
 owners=json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']
 require(any(row['va'] == 0x833d30 and 'decomp/experiments/xsound-view-20261120/proof.json' in row['proof_sources'] for row in owners), 'Source getter not accepted')
 require(not home.exists(), 'Use a new proof directory')
 home.mkdir(parents=True)
 src=PROJECT/FOLDER
 dest=home/FOLDER
 shutil.copytree(src,dest,ignore=shutil.ignore_patterns('build','*.dcu','*.drc','__pycache__'))
 compiled=compile_pascal(home,p.settings_for(manifest,FOLDER))
 text=(dest/'build/Pilot.map').read_text()
 mapped={}
 for entry in map_entries(text,compiled):
  if entry['segment'] == 1:
   mapped.setdefault(entry['symbol'].casefold(),set()).add(entry['address'])

 def address(symbol):
  value, = mapped[symbol.casefold()]
  return value

 targets = {symbol: row[0] for symbol,row in ENTRY_BINDINGS.items()}
 targets['XSoundControls.TVolumeView.GetSource'] = 0x833d30
 targets.update({'XSoundControls.'+name:va for name,va,_,_ in ROWS})
 pairs={address(symbol): native_va for symbol, native_va in targets.items()}
 bounds=code_symbols(text,compiled,'XSoundControls',allow_methods=True)
 results=[];occupied=[(r['va'],r['va']+r['size']) for layer in [manifest['pascal'],*manifest['pascal_layers']] if layer.get('module')!=MODULE for r in layer['functions']];ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions'];report=(HERE/'proof.json').relative_to(ROOT).as_posix()
 failures=[]
 for name,va,size,expected in ROWS:
  if va in exclude:
   continue
  require(index['ranges'][str(va)]['chunks']==[dict(start=va,end=va+size)],'Native range changed')
  require(not any(chunk['start']<va+size and va<chunk['end'] for key,owner in index['ranges'].items() if int(key)!=va for chunk in owner['chunks']),'Native owner overlap')
  require(not any(a<va+size and va<b for a,b in occupied),'Layer overlap')
  for owner in ledger:
   if any(a<va+size and va<b for a,b in owner['ranges']):require(owner['va']==va and owner['ranges']==[[va,va+size]] and report in owner['proof_sources'],'Ledger overlap')
  symbol='XSoundControls.'+name
  ca=address(symbol)
  raw,ncfg=bounded_body(native,va,va+size,profile='recovery')
  require(len(raw)==size and p.sha(raw)==expected,'Native extent or hash changed')
  try:
   code,cfg=bounded_body(compiled,ca,bounds[ca]['upper_bound'],profile='recovery')
   require(len(code)==size,'Compiled extent %d, expected %d'%(len(code),size))
   patches=prove_body(code,ca,compiled,raw,va,native,pairs)
  except ValueError as error:
   failures.append(dict(symbol=symbol,va=va,compiled_va=ca,error=str(error),native=raw.hex()))
   continue
  link=dict(schema=1,compiled_va=ca,native_va=va,size=size,compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=[i.size for i in decode(code,ca)],patches=patches)
  require(replay_link(code,ca,compiled,va,link)==raw,'Replay differs')
  source=sc.source_owner(dest,symbol,text,compiled,ca,size)
  results.append(dict(symbol=symbol,map_symbol=symbol,name=name,va=va,compiled_va=ca,size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],code=code.hex(),native=raw.hex(),compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=link['instruction_sizes'],patches=patches,graph=json_graph(cfg),native_graph=json_graph(ncfg),source=dict(source,path=FOLDER+'/XSoundControls.pas'),status='full_pascal_exact',link_proof=link))
 if failures:
  write_json(home/'refusals.json',dict(functions=results,deferred=failures))
  raise ValueError(f'{len(failures)} of {len(results)+len(failures)} bodies refused: {home/"refusals.json"}')
 abi=p.settings_for(manifest,FOLDER);abi.update(entry_point='ABI.dpr',output_image='ABI.exe');compile_pascal(home,abi);r=subprocess.run([str(dest/'build/ABI.exe')],capture_output=True,timeout=20);require(r.returncode==0,'Borrowed view ABI differs')
 layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory=FOLDER,entry_point='Pilot.dpr',output_image='Pilot.dll',module=MODULE,claim='XSound source library cache and emitter controls',origin='recovered_pascal',sources=[dict(path=FOLDER+'/'+n,sha256=sha(src/n)) for n in ('XSoundControls.pas','Pilot.dpr','ABI.dpr')],functions=[])
 for r in results:layer['functions'].append(dict(unit='XSoundControls',name=r['name'],map_symbol=r['symbol'],va=r['va'],size=r['size'],indexed_bytes=r['size'],instructions=len(r['instruction_sizes']),link_proof=r['link_proof'],baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(r['va']-manifest['image_base'])))
 output=dict(module=MODULE,functions=results,accepted_count=len(results),full_native_bytes=sum(r['size'] for r in results),indexed_bytes=sum(r['size'] for r in results),outside_index_bytes=0,sources={x['path']:x['sha256'] for x in layer['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},bindings=targets,abi='ABI.dpr passed; scalar sizes and borrowed source, library and sample field layout',source_edit_completed=False,runtime_tested=False)
 require(inputs()==oldpins,'Proof inputs changed during compilation');return manifest,layer,output,oldpins

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');args=ap.parse_args()
 manifest,layer,report,pins=verify(ROOT/'.local'/('xsound-controls-'+uuid4().hex[:10]));old=[x for x in manifest['pascal_layers'] if x.get('module')==MODULE]
 if args.install:
  json.dumps(report);json.dumps(pins)
  require(not old and not (HERE/'proof.json').exists(),'Already installed');manifest['pascal_layers'].append(layer);(PROJECT/'project.json').write_bytes(v.ENC(manifest));write_json(HERE/'proof.json',report);write_json(HERE/'inputs-sha256.json',pins)
 else:
  require(old==[layer] and json.loads((HERE/'proof.json').read_bytes())==report and json.loads((HERE/'inputs-sha256.json').read_bytes())==pins,'Fresh evidence differs')
 print('XSound: %d bodies / %d bytes verified'%(report['accepted_count'],report['full_native_bytes']))
if __name__=='__main__':main()
