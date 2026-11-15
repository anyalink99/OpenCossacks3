"""Fresh selected source/ABI/ownership proofs; no historical suites or runtime tests."""
from pathlib import Path
import argparse,copy,json,re,shutil,sys,tempfile
import build
from address_link import sha
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
def sources():
 root=D/'recovered'
 prior=json.loads((D/'experiments/synedit-78/inputs-sha256.json').read_bytes())
 paths=[D/p for p in prior if p.startswith('recovered/'+build.UNIT+'/') and Path(p).suffix.lower() in ('.pas','.inc','.res','.dpr')]
 paths.extend(root/build.prior.RESOURCES/q for q in ('BUTTONS.RES','CONTROLS.RES','EXTDLGS.RES'))
 return {p.relative_to(root).as_posix():sha(p.read_bytes()) for p in sorted(paths)}
def inputs():
 paths=set(EXP.glob('*.py'))|{p for p in EXP.glob('*.json')if p.name not in('proof.json','inputs-sha256.json')}|{EXP/'README.md'}
 paths.update(p for p in(D/'recovered'/build.UNIT).iterdir()if p.is_file())
 paths.update(ROOT/q['file']for q in build.read('historical-boundaries.json').values())
 paths.update(ROOT/q['file']for q in build.read('frozen-boundaries.json'))
 paths.add(D/'recovered/pascal-vcl-107/Controls.pas')
 paths.update({D/'experiments/synedit-78'/p for p in ('inputs-sha256.json','proof.json','build.py','abi.json','tables.json')})
 paths.update(D/p for p in json.loads((D/'experiments/synedit-78/inputs-sha256.json').read_bytes()))
 paths.update(ROOT/q['file'] for q in build.read('brush-boundary.json'))
 paths.update(D/'recovered'/q for q in sources())
 paths.add(D/'experiments/fast-synedit-126/GUIDE.md')
 paths.update(D/p for p in ('reference/library_matches.json','reference/delphi_metadata.json','experiments/glscene-scene-batch-20261025/build.py','experiments/glscene-lifecycle-20261025/constructor_bounds.py'))
 for module in list(sys.modules.values()):
  name=getattr(module,'__file__',None)
  if name:
   p=Path(name).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 paths.update({EXP/'native-identities.map',EXP/'.gitattributes'})
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def source_audit(rows):
 unit=D/'recovered'/build.UNIT;upstream=json.loads((unit/'upstream.json').read_bytes())
 parts={}
 for info in upstream['files']:
  path=unit/info['path']
  assert sha(path.read_bytes())==info['sha256']
  if path.suffix.lower()!='.pas':continue
  text=path.read_text(encoding='latin1')
  text=text[text.lower().index('implementation'):]
  heads=list(re.finditer(r'(?im)^[ \t]*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)',text))
  for i,h in enumerate(heads):parts.setdefault((path.stem+'.'+h.group(1)).lower(),[]).append(text[h.start():heads[i+1].start()if i+1<len(heads)else len(text)])
 idr={}
 for name,va in re.findall(r'^ 0001:[0-9A-Fa-f]{8} (.*?)_([0-9A-Fa-f]{8})$',(EXP/'native-identities.map').read_text(),re.M):idr.setdefault(int(va,16),set()).add(name.lower())
 selected={q['va']:q for q in build.read('selection.json')['selected']}
 assert len(rows)==len(selected)==61
 for q in rows:
  assert q['va']in selected and q['symbol']==selected[q['va']]['symbol']
  if q['va'] in idr and any('.sub_' not in s for s in idr[q['va']]):assert q['symbol'].lower()in idr[q['va']],'Independent native owner differs'
  body=parts[q['symbol'].lower()];assert body and not any(re.search(r'\b(?:asm|assembler)\b',s,re.I)for s in body)
  assert q['size']>=5
  assert not any(re.search(r'(?is)begin\s*(?:Result\s*:=\s*(?:\x27\x27|nil|0|False);\s*)?end;',re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*','',s,flags=re.S))for s in body)
def ownership(rows,index):
 spans=[(q['va'],q['va']+q['size'])for q in rows];vas={q['va']for q in rows}
 assert len(vas)==len(rows)
 ordered=sorted(spans);assert all(b<=c for(a,b),(c,d)in zip(ordered,ordered[1:]))
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in spans)
 for key,value in index['ranges'].items():
  if int(key)not in vas:
   for q in value['chunks']:assert not overlap(q['start'],q['end'])
 m=json.loads((D/'recovered/project.json').read_bytes())
 for layer in[m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for q in layer.get('functions',[]):assert not overlap(q['va'],q['va']+q['size'])
 for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if q['va']in vas:assert 'decomp/experiments/fast-synedit-126/proof.json'in q['proof_sources']
  else:
   for a,b in q['ranges']:assert not overlap(a,b)
def install(report,n,update):
 path=D/'recovered/project.json';m=json.loads(path.read_bytes());rows=[]
 for q in report['functions']:
  rows.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.',1)[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='SynProbe.dpr',output_image='SynProbe.dll',unit_directories=[build.UNIT+'/upstream',build.prior.RESOURCES],functions=rows,sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='61 exact SynEdit Pascal bodies; 7673 indexed bytes plus 112 canonical finally bytes; ASM/DCU/dependency/scaffold bodies excluded from source credit'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]
def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  rows=report['functions'];source_audit(rows);ownership(rows,index)
  report.update(schema=1,module=build.MODULE,matched_count=61,indexed_bytes=7673,full_native_bytes=7785,outside_index_bytes=112,sources=sources(),source_edit_completed=False,runtime_tested=False,validation_scope='Fresh original Pascal/MAP/full CFG/ABI/replay and native ownership only; parent owns aggregate full image')
  archive=ROOT/'.local/fast-synedit-126';archive.mkdir(exist_ok=True);saved=Path(tempfile.mkdtemp(prefix='proof-',dir=archive));shutil.copytree(out/build.UNIT,saved/build.UNIT);(saved/'proof.json').write_bytes(ENC(report));return json.loads(ENC(report)),n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 before=inputs();report,n=produce();assert before==inputs(),(set(inputs())-set(before),set(before)-set(inputs()));install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,matched_count=61,indexed_bytes=7673,full_native_bytes=7785,runtime_tested=False)),flush=True)
if __name__=='__main__':main()
