"""Fresh exact body and ownership verification; no historical or runtime suite."""
import argparse,copy,json,shutil,tempfile,sys,re
from pathlib import Path
import build
from address_link import sha
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
SPANS=[(q['va'],q['va']+q['size'])for q in build.read('bodies.json')if q['selected']]

def sources():
 return {p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in('.pas','.dpr')}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'README.md',EXP/'abi.json',D/'recovered'/build.UNIT/'README.md'}
 paths.update(D/'recovered'/build.UNIT/p for p in sources())
 paths.update(p for p in EXP.glob('*.json')if p.name not in ('proof.json','inputs-sha256.json','calibration-terminals.json'))
 paths.update(ROOT/q['file']for q in build.read('historical-boundaries.json').values())
 paths.update(D/'reference'/p for p in ('library_matches.json','delphi_metadata.json'))
 paths.add(D/'experiments/synedit-78/abi.json')
 paths.add(D/'recovered'/build.UNIT/'.gitattributes')
 for module in list(sys.modules.values()):
  path=getattr(module,'__file__',None)
  if path:
   p=Path(path).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index):
 assert [(q['va'],q['va']+q['size'])for q in rows]==SPANS
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in SPANS)
 vas={lo for lo,hi in SPANS}
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in vas
 m=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for row in layer.get('functions',[]):assert not overlap(row['va'],row['va']+row['size'])
 for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if row['va']in vas:assert 'decomp/experiments/fast-rtl-108/proof.json'in row['proof_sources']
  else:
   for a,b in row['ranges']:assert not overlap(a,b)

def install(report,n,update):
 path=D/'recovered/project.json';m=json.loads(path.read_bytes());rows=[]
 for q in report['functions']:
  rows.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.',1)[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='RTLProbe108.dpr',output_image='RTLProbe108.dll',functions=rows,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Six complete exact Pascal bodies from unmodified official Delphi7 Math and StrUtils; native RTL/class/OS boundaries retained; no ASM credit or runtime claim'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];path.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  ownership(report['functions'],index)
  for q in report['functions']:
   unit,name=q['symbol'].split('.',1);text=(D/'recovered'/build.UNIT/(unit+'.pas')).read_text(encoding='latin1');text=text[text.lower().index('implementation'):];heads=list(re.finditer(r'(?im)^[ \t]*(?:function|procedure)\s+([\w.]+)',text));parts=[text[h.start():heads[i+1].start()if i+1<len(heads)else len(text)]for i,h in enumerate(heads)if h.group(1).lower()==name.lower()];assert parts and not any(re.search(r'\b(?:asm|assembler)\b',p,re.I)for p in parts)
  report.update(schema=1,module=build.MODULE,matched_count=6,indexed_bytes=544,full_native_bytes=544,outside_index_bytes=0,sources=sources(),source_edit_completed=False,runtime_tested=False,validation_scope='Fresh full Pascal/MAP/CFG/replay and native interval ownership only; full image and behavior checks deferred to aggregate')
  archive=ROOT/'.local/fast-rtl-108';archive.mkdir(parents=True,exist_ok=True);saved=Path(tempfile.mkdtemp(prefix='proof-',dir=archive));shutil.copytree(out/build.UNIT,saved/build.UNIT);(saved/'proof.json').write_bytes(ENC(report));return report,n
 finally:build.cleanup(out)

def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 before=inputs();report,n=produce();assert before==inputs();install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,matched_count=6,indexed_bytes=544,runtime_tested=False)),flush=True)
if __name__=='__main__':main()
