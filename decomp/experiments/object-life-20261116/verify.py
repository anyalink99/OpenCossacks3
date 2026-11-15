"""Fresh 84-body Pascal proof and disjoint installation; no stub source credit."""
import argparse,copy,json,sys
from pathlib import Path
import build
from address_link import sha
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC

def sources():
 return {p.name:sha(p.read_bytes()) for p in sorted((D/'recovered'/build.UNIT).iterdir()) if p.suffix in ('.pas','.dpr')}

def inputs():
 paths={D/p for p in json.loads((D/'experiments/fast-script-98/inputs-sha256.json').read_bytes())}
 paths.update(EXP/name for name in ('build.py','verify.py','contracts.py','abi.json','api.json','targets.json','deferred.json','native-identities.map','.gitattributes'))
 paths.update(D/'recovered'/build.UNIT/p for p in sources())
 paths.update(D/'reference'/p for p in ('native_ranges.json','delphi_metadata.json','library_matches.json'))
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py' and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}

def ownership(report):
 rows=report['functions'];spans=sorted((q['va'],q['va']+q['size']) for q in rows);vas={q['va'] for q in rows}
 assert len(vas)==len(rows)==84 and sum(q['indexed_bytes'] for q in rows)==5000
 assert sum(q['size'] for q in rows)==5029 and all(b<=c for (a,b),(c,d) in zip(spans,spans[1:]))
 def overlaps(lo,hi):return any(lo<b and a<hi for a,b in spans)
 idx=json.loads((D/'reference/native_ranges.json').read_bytes())
 for k,q in idx['ranges'].items():
  if int(k) not in vas:assert not any(overlaps(part['start'],part['end']) for part in q['chunks'])
 m=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:assert not any(overlaps(q['va'],q['va']+q['size']) for q in layer['functions'])
 for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if q['va'] in vas:assert 'decomp/experiments/'+build.MODULE+'/proof.json' in q['proof_sources']
  else:assert not any(overlaps(lo,hi) for lo,hi in q['ranges'])

def install(report,n,write):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='LifeFrames',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=[],entry_point='LifeProbe.dpr',output_image='LifeProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v) for k,v in sorted(sources().items())])
 layer.pop('skipped',None)
 layer['claim']='84 complete original XObjectEffect Pascal methods: 5000 unique indexed bytes plus 29 separately owned finally bytes. Native ABI stubs/data/metadata earn no source credit; runtime and source-edit stages pending.'
 old=[q for q in m['pascal_layers'] if q.get('module')==build.MODULE]
 if write:
  assert not old;m['pascal_layers'].append(layer);p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def main():
 parser=argparse.ArgumentParser();parser.add_argument('--freeze',action='store_true');args=parser.parse_args()
 before=inputs()
 if not args.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=build.run();ownership(report);assert inputs()==before
 report.update(sources=sources(),accepted_count=84,indexed_bytes=5000,full_native_bytes=5029,outside_index_bytes=29,source_edit_completed=False,behavior_tested=False,full_image_tested=False)
 if args.freeze:
  assert not (EXP/'proof.json').exists();install(report,n,True);(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(before))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,fresh_compilation=True,functions=84,indexed_bytes=5000,outside_index_bytes=29)),flush=True)

if __name__=='__main__':main()
