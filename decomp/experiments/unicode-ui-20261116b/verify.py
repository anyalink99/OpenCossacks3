"""Prepare reviewable inputs or freshly validate the exact installed Unicode batch."""
import argparse, copy, json, sys
from pathlib import Path
import build
from address_link import sha
EXP,D,R,MODULE=build.EXP,build.D,build.R,build.MODULE
read,encode=build.read,build.encode
HISTORICAL=('fast-classes-103','fast-sysutils-106','official-vcl-107','fast-vcl-109','fast-rtl-108','official-vcl-110','fast-vcl-111','fast-vcl-113','official-vcl-114','fast-classes-115','official-vcl-116','fast-vcl-117','fast-tnt-112','fast-tnt-118','official-vcl-121','fast-rtl-123','fast-tnt-122','fast-tnt-125','fast-vcl-129')
def sources():
 return {p.name:sha(p.read_bytes()) for p in sorted((D/'recovered'/build.b.UNIT).iterdir()) if p.suffix.lower() in ('.pas','.dpr','.inc','.res')}
def inputs():
 paths={D/p for p in read(D/'experiments/fast-tnt-125/inputs-sha256.json')}
 paths.update(EXP/name for name in ('build.py','verify.py','selection.json','reused.json','deferred.json','provenance.json','native-identities.map','README.md','.gitattributes','wstrcat_contract.py','test_wstrcat.py'))
 paths.update(D/'experiments'/module/'proof.json' for module in HISTORICAL)
 paths.add(D/'experiments/network-sockets-20261115/verify.py')
 paths.add(D/'experiments/script-state-80/targets.json')
 paths.add(D/'experiments/fast-vcl-117/native-idr-evidence.map')
 paths.add(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas')
 paths.update(p for p in (D/'recovered'/build.b.UNIT).iterdir() if p.is_file() and p.suffix.lower() not in ('.dcu','.drc'))
 for module in tuple(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py' and p.is_relative_to(D):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths) if p.is_file()}
def ownership(rows,index,manifest):
 spans=sorted((q['va'],q['va']+q['size']) for q in rows);vas={q['va'] for q in rows}
 assert len(vas)==len(rows)==48
 assert all(b<=c for (a,b),(c,d) in zip(spans,spans[1:]))
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in spans)
 for va,owner in index['ranges'].items():
  if int(va) not in vas:assert not any(overlap(q['start'],q['end']) for q in owner['chunks'])
 for layer in [manifest['pascal']]+manifest['pascal_layers']:
  if layer.get('module')!=MODULE:assert not any(overlap(q['va'],q['va']+q['size']) for q in layer['functions'])
 for q in read(R/'recovery/accepted.json')['functions']:
  if q['va'] in vas:assert 'decomp/experiments/'+MODULE+'/proof.json' in q['proof_sources']
  else:assert not any(overlap(a,b) for a,b in q['ranges'])
 assert [(q['va'],q['size']) for q in rows if not q['indexed_bytes']]==[(q['va'],q['size']) for q in read(EXP/'selection.json') if not q['indexed_bytes']]
def install(report,n,m,write):
 rows=report['functions'];unit=build.b.UNIT
 layer=copy.deepcopy(m['pascal']);layer.pop('skipped',None)
 layer.update(module=MODULE,origin='recovered_pascal',compiler_profile=build.b.base.carrier_compile.PROFILE,
              source_directory=unit,entry_point='TntProbe112.dpr',output_image='TntProbe112.dll',
              sources=[dict(path=unit+'/'+name,sha256=value) for name,value in report['sources'].items()],
              claim='48 complete original Unicode UI Pascal bodies; 5435 unique indexed bytes and 927 separately owned outside-index bytes; native data/VMT/lifetime remain',
              functions=[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
                              file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.b.proof(q)) for q in rows])
 old=[q for q in m['pascal_layers'] if q.get('module')==MODULE]
 if write:
  assert not old;m['pascal_layers'].append(layer);(D/'recovered/project.json').write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[layer]
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--prepare-carrier',type=Path);args=parser.parse_args()
 before=inputs()
 if not args.prepare_carrier:assert before==read(EXP/'inputs-sha256.json')
 upstream=read(D/'recovered'/build.b.UNIT/'upstream.json')
 for name,value in upstream['sources'].items():assert sha((D/'recovered'/build.b.UNIT/name).read_bytes())==value['sha256']
 report,n,index,manifest,archive=build.run(args.prepare_carrier)
 report['sources']=sources();ownership(report['functions'],index,manifest)
 assert (report['accepted_count'],report['indexed_bytes'],report['full_native_bytes'],report['outside_index_bytes'])==(48,5435,6362,927)
 assert inputs()==before
 install(report,n,manifest,bool(args.prepare_carrier))
 if args.prepare_carrier:
  assert not (EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(encode(report));(EXP/'inputs-sha256.json').write_bytes(encode(before))
  print(json.dumps(dict(prepared=True,fresh_validation_pending=True,functions=48,indexed_bytes=5435)))
 else:
  assert report==read(EXP/'proof.json');print(json.dumps(dict(passed=True,fresh_compilation=True,functions=48,indexed_bytes=5435,outside_index_bytes=927)))
if __name__=='__main__':main()
