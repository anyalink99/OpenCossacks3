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
FOLDER='pascal-xsound-library'
ROWS = [
 ('GetSoundLibrary', 'SoundLibrary', 0x833a44, 17, 'TXSoundLibrary'),
 ('SetSoundLibrary', 'SoundLibrary', 0x833a58, 23, 'TXSoundLibrary'),
 ('GetSoundName', 'SoundName', 0x833ae8, 26, 'String'),
]
EXPECTED = [
 '784f7d952d1f06cccfc657e4d7e1010a2684518532a22bc22bcc993a769fc704',
 '20b7707f49e86db22ba57ac3bdd85320f07a3269740744d7b2f580db2f1ff47f',
 '1aa75cabc1b4441c810f722606709a1e84bbf95611e0a58ad1f845bc9586aeb8',
]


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
 paths=[HERE/'verify.py',D/'reference/delphi_metadata.json',D/'experiments/network-sockets-20261115/verify.py',D/'experiments/controls-paired-20261119/inputs-sha256.json',D/'experiments/xsound-view-20261120/proof.json',*(PROJECT/FOLDER/x for x in ('XSoundLibrary.pas','Pilot.dpr','ABI.dpr'))]
 return {x.relative_to(ROOT).as_posix():sha(x) for x in paths}

def verify(home):
 oldpins = inputs()
 native, index, manifest, pins = p.inputs()
 metadata = json.loads((D/'reference/delphi_metadata.json').read_bytes())
 require(metadata['input_sha256'] == pins['binary_sha256'], 'Metadata image mismatch')
 classes = {row['name']: row for row in metadata['classes']}
 for name, extent in [('TXSoundVolume', 204), ('TOSWBaseSoundSource', 88)]:
  cls = classes[name]
  require(cls['size'] == extent and int.from_bytes(p.image_bytes(native, cls['vmt']-40, 4), 'little') == extent, 'Native instance extent differs: '+name)
 volume = {row['name']: row for row in classes['TXSoundVolume']['properties']}
 source = {row['name']: row for row in classes['TOSWBaseSoundSource']['properties']}
 for method, name, va, _, typ in ROWS:
  prop = volume[name]
  require(prop['type'] == typ and prop['set' if method.startswith('Set') else 'get'] == {'kind':'Static','value':va}, 'Property owner or ABI differs: '+name)
 require(source['SoundName']['type'] == 'String' and source['SoundName']['get'] == {'kind':'Field','value':0x3c}, 'SoundName field differs')
 require(source['SoundLibrary']['type'] == 'TOSWSoundLibrary', 'Library pointer type differs')
 require(volume['SoundSource']['type'] == 'TOSWBaseSoundSource' and volume['SoundSource']['get'] == {'kind':'Static','value':0x833d30}, 'Source boundary differs')
 require(source['SoundLibrary']['get'] == {'kind':'Static','value':0x51533c} and source['SoundLibrary']['set'] == {'kind':'Static','value':0x51535c}, 'Library method RTTI differs')
 require(p.sha(p.image_bytes(native, 0x405454, 67)) == '6609e61cb72ed05dc7297a977f1d5fa5f19ef7bf93e31d5e004952be69632147', 'RTL assignment identity differs')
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

 def addr(name):
  return address('XSoundLibrary.TVolumeView.'+name)

 targets = {
  'XSoundLibrary.TVolumeView.GetSource': 0x833d30,
  'XSoundLibrary.TSourceView.GetSoundLibrary': 0x51533c,
  'XSoundLibrary.TSourceView.SetSoundLibrary': 0x51535c,
  'System.@LStrAsg': 0x405454,
 }
 pairs={address(symbol): native_va for symbol, native_va in targets.items()}
 bounds=code_symbols(text,compiled,'XSoundLibrary',allow_methods=True)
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
  symbol='XSoundLibrary.TVolumeView.'+name;source=sc.source_owner(dest,symbol,text,compiled,ca,size)
  results.append(dict(symbol=symbol,map_symbol=symbol,name='TVolumeView.'+name,va=va,compiled_va=ca,size=size,indexed_bytes=size,outside_index_bytes=0,native_chunks=[dict(start=va,end=va+size)],code=code.hex(),native=raw.hex(),compiled_sha256=p.sha(code),native_sha256=p.sha(raw),instruction_sizes=link['instruction_sizes'],patches=patches,graph=json_graph(cfg),native_graph=json_graph(ncfg),source=dict(source,path=FOLDER+'/XSoundLibrary.pas'),status='full_pascal_exact',link_proof=link,property=property_name))
 abi=p.settings_for(manifest,FOLDER);abi.update(entry_point='ABI.dpr',output_image='ABI.exe');compile_pascal(home,abi);r=subprocess.run([str(dest/'build/ABI.exe')],capture_output=True,timeout=20);require(r.returncode==0,'Borrowed view ABI differs')
 layer=copy.deepcopy(manifest['pascal']);layer.update(source_directory=FOLDER,entry_point='Pilot.dpr',output_image='Pilot.dll',module=MODULE,claim='Borrowed XSound library and name accessors',origin='recovered_pascal',sources=[dict(path=FOLDER+'/'+n,sha256=sha(src/n)) for n in ('XSoundLibrary.pas','Pilot.dpr','ABI.dpr')],functions=[])
 for r in results:layer['functions'].append(dict(unit='XSoundLibrary',name=r['name'],map_symbol=r['symbol'],va=r['va'],size=r['size'],indexed_bytes=r['size'],instructions=len(r['instruction_sizes']),link_proof=r['link_proof'],baseline_sha256=r['native_sha256'],file_offset=native.get_offset_from_rva(r['va']-manifest['image_base'])))
 output=dict(module=MODULE,functions=results,accepted_count=len(results),full_native_bytes=66,indexed_bytes=66,outside_index_bytes=0,sources={x['path']:x['sha256'] for x in layer['sources']},pins={k:v for k,v in pins.items() if k!='manifest_sha256'},bindings=targets,abi='ABI.dpr passed; pointer and AnsiString 4 bytes, source SoundName at 0x3c',source_edit_completed=False,runtime_tested=False)
 require(inputs()==oldpins,'Proof inputs changed during compilation');return manifest,layer,output,oldpins

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--install',action='store_true');args=ap.parse_args()
 manifest,layer,report,pins=verify(ROOT/'.local'/('xsound-library-'+uuid4().hex[:10]));old=[x for x in manifest['pascal_layers'] if x.get('module')==MODULE]
 if args.install:
  json.dumps(report);json.dumps(pins)
  require(not old and not (HERE/'proof.json').exists(),'Already installed');manifest['pascal_layers'].append(layer);(PROJECT/'project.json').write_bytes(v.ENC(manifest));write_json(HERE/'proof.json',report);write_json(HERE/'inputs-sha256.json',pins)
 else:
  require(old==[layer] and json.loads((HERE/'proof.json').read_bytes())==report and json.loads((HERE/'inputs-sha256.json').read_bytes())==pins,'Fresh evidence differs')
 print('XSound: 3 bodies / 66 bytes verified')
if __name__=='__main__':main()
