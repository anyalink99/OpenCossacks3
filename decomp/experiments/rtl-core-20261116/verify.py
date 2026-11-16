"""One fresh proof-producing pass; no historical suites or publication."""
import argparse,copy,json,sys
from pathlib import Path
import build
from address_link import sha
EXP,D,ROOT=build.EXP,build.D,build.R
read=lambda p:json.loads(p.read_bytes())
encode=build.encode
COUNT,INDEXED,FULL=117,10151,10623

def sources():
 paths=[p for unit in (build.UNIT,build.b.UNIT) for p in (D/'recovered'/unit).iterdir() if p.suffix.lower() in ('.pas','.dpr','.res','.inc')]
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes()) for p in sorted(paths)}

def inputs():
 paths=set()
 for module in ['fast-classes-141','fast-rtl-123','fast-sysutils-138','rtl-streaming-20261116','network-sockets-20261115']:
  parent=D/'experiments'/module
  paths.update(D/rel for rel in read(parent/'inputs-sha256.json'))
  paths.update(p for p in parent.iterdir() if p.is_file() and p.suffix in ('.py','.json','.map'))
 paths.update(p for p in EXP.iterdir() if p.is_file() and p.name not in ('proof.json','inputs-sha256.json'))
 paths.add(D/'experiments/ui-unicode-20261116c/native-identities.map')
 paths.update(D/'recovered'/p for p in sources())
 for module in tuple(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py' and p.is_relative_to(D):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths) if p.is_file()}

def ownership(rows,index,m):
 spans=sorted((q['va'],q['va']+q['size']) for q in rows);vas={q['va'] for q in rows}
 assert len(spans)==len(vas)==len({q['compiled_va'] for q in rows})==COUNT
 assert all(b<=c for (a,b),(c,d) in zip(spans,spans[1:]))
 overlaps=lambda lo,hi:any(a<hi and lo<b for a,b in spans)
 for va,entry in index['ranges'].items():
  if int(va) not in vas:assert not any(overlaps(q['start'],q['end']) for q in entry['chunks'])
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:assert not any(overlaps(q['va'],q['va']+q['size']) for q in layer['functions'])
 for q in read(ROOT/'recovery/accepted.json')['functions']:
  if q['va'] in vas:assert 'decomp/experiments/'+build.MODULE+'/proof.json' in q['proof_sources']
  else:assert not any(overlaps(lo,hi) for lo,hi in q['ranges'])

def install(report,n,m,write):
 rows=report['functions'];layer=copy.deepcopy(m['pascal']);layer.pop('skipped',None)
 layer.update(module=build.MODULE,origin='recovered_pascal',compiler_profile=build.b.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=[build.b.UNIT],entry_point='RTLProbe123.dpr',output_image='RTLProbe123.dll',sources=[dict(path=k,sha256=v) for k,v in report['sources'].items()],claim='117 non-VCL RTL Pascal bodies /10151 indexed bytes; existing source implementations, fresh strict proofs and new retention carrier; local only, full EXE/runtime pending',functions=[dict(name=q['name'],**({'map_symbol':q['symbol']} if q['unique_map_symbol'] else {}),unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.b.proof(q)) for q in rows])
 old=[q for q in m['pascal_layers'] if q.get('module')==build.MODULE]
 if write:
  assert not old;m['pascal_layers'].append(layer);(D/'recovered/project.json').write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[layer]

def main():
 parser=argparse.ArgumentParser();parser.add_argument('--freeze',action='store_true');args=parser.parse_args()
 before=inputs()
 if not args.freeze:assert before==read(EXP/'inputs-sha256.json')
 report,n,index,m,archive=build.run();report['sources']=sources();ownership(report['functions'],index,m)
 assert (report['accepted_count'],report['indexed_bytes'],report['full_native_bytes'])==(COUNT,INDEXED,FULL)
 assert inputs()==before
 if args.freeze:
  assert not (EXP/'proof.json').exists();install(report,n,m,True)
  (EXP/'proof.json').write_bytes(encode(report));(EXP/'inputs-sha256.json').write_bytes(encode(before))
 else:
  install(report,n,m,False);assert report==read(EXP/'proof.json')
 print(json.dumps(dict(passed=True,fresh_compilation=True,functions=COUNT,indexed_bytes=INDEXED,outside_index_bytes=FULL-INDEXED,full_image_tested=False,runtime_tested=False,archive=str(archive))))
if __name__=='__main__':main()
