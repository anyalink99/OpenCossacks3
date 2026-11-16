"""Prepare reviewable inputs or freshly validate the exact installed Unicode batch."""
import argparse, copy, json, sys
from pathlib import Path
import build
from address_link import sha,load_pe
import test_contracts
EXP,D,R,MODULE=build.EXP,build.D,build.R,build.MODULE
COUNT,INDEXED,FULL=(28, 6369, 6509)
read,encode=build.read,build.encode
HISTORICAL=('fast-classes-103','fast-sysutils-106','official-vcl-107','fast-vcl-109','fast-rtl-108','official-vcl-110','fast-vcl-111','fast-vcl-113','official-vcl-114','fast-classes-115','official-vcl-116','fast-vcl-117','fast-tnt-112','fast-tnt-118','official-vcl-121','fast-rtl-123','fast-tnt-122','fast-tnt-125','fast-vcl-129')
def sources():
 root=D/'recovered'/build.UNIT
 return {p.relative_to(root).as_posix():sha(p.read_bytes()) for p in sorted(root.rglob('*')) if p.is_file() and p.suffix.lower() in ('.pas','.dpr','.inc','.res')}

def inputs(paths=None):
 if paths is None:paths=read(EXP/'input-files.json')
 return {rel:sha((D/rel).read_bytes()) for rel in paths}

def discover_inputs():
 base='fast-synedit-126' if 'synedit' in MODULE else 'fast-tnt-125'
 paths={D/rel for rel in read(D/'experiments'/base/'inputs-sha256.json')}
 paths.update(p for p in EXP.iterdir() if p.is_file() and p.name not in ('proof.json','inputs-sha256.json','input-files.json'))
 paths.update(p for p in (D/'recovered'/build.UNIT).rglob('*') if p.is_file() and p.suffix.lower() in ('.pas','.dpr','.inc','.res','.json','.md'))
 for module in ('fast-tnt-118','fast-tnt-122','fast-tnt-125','fast-rtl-123','fast-vcl-129','fast-tnt-131','synedit-78','fast-synedit-126'):
  paths.add(D/'experiments'/module/'proof.json')
 for rel in ('reference/delphi_metadata.json','reference/library_matches.json','experiments/object-graph-04/bindings.json','experiments/save-replay-10/native-bindings.json','experiments/official-vcl-130/historical-boundaries.json','experiments/3ds-support-47/build.py','experiments/script-state-80/targets.json','experiments/fast-vcl-117/native-idr-evidence.map','recovered/pascal-fast-sysutils-106/SysUtils.pas'):
  paths.add(D/rel)
 for rel in ('toolchain/c3/camera_edit.py','experiments/save-replay-01/runtime_identity.py','experiments/fast-vcl-117/global_contracts.py','experiments/fast-vcl-117/syslocale.py','experiments/unicode-ui-20261116b/wstrcat_contract.py','experiments/glscene-scene-batch-20261025/build.py','experiments/network-sockets-20261115/verify.py','experiments/save-replay-10/scalar_result_bounds.py','experiments/3ds-import-49/import_bounds.py'):
  paths.add(D/rel)
 paths.add(D/'recovered'/build.UNIT/'.gitattributes')
 for module in tuple(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py' and p.is_relative_to(D):paths.add(p)
 return sorted(p.relative_to(D).as_posix() for p in paths if p.is_file())

def ownership(rows,index,manifest):
 spans=sorted((q['va'],q['va']+q['size']) for q in rows);vas={q['va'] for q in rows}
 assert len(vas)==len(rows)==COUNT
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
 rows=report['functions'];unit=build.UNIT
 layer=copy.deepcopy(m['pascal']);layer.pop('skipped',None)
 layer.update(module=MODULE,origin='recovered_pascal',compiler_profile=build.b.base.carrier_compile.PROFILE,
              source_directory=unit,unit_directories=[unit+'/upstream',build.b.prior.RESOURCES],entry_point='SynProbe.dpr',output_image='SynProbe.dll',
              sources=[dict(path=unit+'/'+name,sha256=value) for name,value in report['sources'].items()],
              claim=f'{COUNT} complete Pascal bodies; {INDEXED} unique indexed bytes and {FULL-INDEXED} separately reported outside-index bytes; native data/VMT/lifetime remain',
              functions=[dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
                              file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=dict(schema=1,native_va=q['va'],**{k:q[k] for k in ['compiled_va','size','compiled_sha256','native_sha256','instruction_sizes','patches','compiled_finally_handlers']})) for q in rows])
 old=[q for q in m['pascal_layers'] if q.get('module')==MODULE]
 if write:
  assert not old;m['pascal_layers'].append(layer);(D/'recovered/project.json').write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[layer]
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--prepare-carrier',type=Path);args=parser.parse_args()
 before=inputs() if not args.prepare_carrier else None
 if before is not None:assert before==read(EXP/'inputs-sha256.json')
 report,n,index,manifest,archive=build.run(args.prepare_carrier)
 report['sources']=sources();ownership(report['functions'],index,manifest)
 carrier=archive/build.UNIT/'build'/('SynProbe.dll' if 'synedit' in MODULE else 'TntProbe112.dll')
 helper_checks=test_contracts.check(report,n,load_pe(carrier.read_bytes()))
 assert helper_checks['passed'] and helper_checks==read(EXP/'helper-checks.json')
 assert (report['accepted_count'],report['indexed_bytes'],report['full_native_bytes'],report['outside_index_bytes'])==(COUNT,INDEXED,FULL,FULL-INDEXED)
 if before is None:
  paths=discover_inputs();(EXP/'input-files.json').write_bytes(encode(paths));before=inputs()
 else:assert inputs()==before
 install(report,n,manifest,bool(args.prepare_carrier))
 if args.prepare_carrier:
  assert not (EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(encode(report));(EXP/'inputs-sha256.json').write_bytes(encode(before))
  print(json.dumps(dict(prepared=True,fresh_validation_pending=True,functions=COUNT,indexed_bytes=INDEXED)))
 else:
  assert report==read(EXP/'proof.json');print(json.dumps(dict(passed=True,fresh_compilation=True,functions=COUNT,indexed_bytes=INDEXED,outside_index_bytes=FULL-INDEXED)))
if __name__=='__main__':main()
