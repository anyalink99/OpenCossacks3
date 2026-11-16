"""Fresh exact source proof and overlap checks; no historical validation or game run."""
import argparse,copy,json,sys
from pathlib import Path
import build
from address_link import sha,replay_link,decode
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
def sources():
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix.lower()in('.pas','.dpr','.res','.inc')}
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/x for x in ['api.json','abi.json','calibration.json','historical-boundaries.json','excluded.json','README.md','profiles.json','reused-installed.json','Themes.pas','case-profiles.json','deferred-claims.json','profile-sources.json']}|{D/'recovered'/build.UNIT/'README.md',D/'recovered'/build.UNIT/'upstream.json',D/'reference/library_matches.json',D/'reference/delphi_metadata.json',D/'experiments/synedit-78/abi.json'}
 paths.update(ROOT/q['file']for q in build.read('historical-boundaries.json').values())
 paths.update(D/'experiments'/q for q in ['save-replay-10/scalar_result_bounds.py','3ds-import-49/import_bounds.py','fast-rtl-123/typed_locale.py','fast-rtl-123/native-identities.map'])
 paths.add(EXP/'native-idr-evidence.map');paths.add(EXP/'native-idr-provenance.json')
 paths.add(EXP/'GUIDE.md');paths.add(D/'recovered/pascal-fast-sysutils-106/SysUtils.pas')
 paths.update(D/'experiments'/q/'proof.json' for q in ['fast-classes-103','official-vcl-107','fast-vcl-109','fast-sysutils-106','official-vcl-110','official-vcl-114','official-vcl-116','fast-vcl-117','official-vcl-121','fast-rtl-123','official-vcl-124','fast-vcl-120','official-vcl-127','fast-vcl-129','fast-typinfo-132','official-vcl-130','fast-classes-135','fast-sysutils-138','official-vcl-133','official-vcl-136','official-vcl-139','fast-classes-141'])
 paths.add(D/'toolchain/c3/d7_case_link.py')
 paths.add(D/'toolchain/c3/recovery_seh.py')
 paths.update(D/'recovered'/p for p in sources())
 for m in list(sys.modules.values()):
  name=getattr(m,'__file__',None)
  if name:
   p=Path(name).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def ownership(rows,index):
 spans=sorted((q['va'],q['va']+q['size'])for q in rows);assert len(spans)==len(set(spans))
 assert all(b<=c for(a,b),(c,d)in zip(spans,spans[1:]))
 overlaps=lambda a,b:any(a<hi and lo<b for lo,hi in spans)
 for va,entry in index['ranges'].items():
  for p in entry['chunks']:
   if overlaps(p['start'],p['end']):assert int(va)in {q['va']for q in rows}
 m=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [m['pascal'],*m['pascal_layers']]:
  if layer.get('module')!=build.MODULE:
   for q in layer.get('functions',[]):assert not overlaps(q['va'],q['va']+q['size'])
 for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if row['va']in {q['va']for q in rows}:assert 'decomp/experiments/terra-libraries-probe/proof.json'in row['proof_sources']
  else:
   for a,b in row['ranges']:assert not overlaps(a,b)
def produce():
 report,n,index,names,bindings,c,out,cfg=build.run();rows=report['functions'];assert all(q['status']=='full_pascal_exact'for q in rows)
 ownership(rows,index);checks=[]
 report.update(sources=sources(),accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes']for q in rows),full_native_bytes=sum(q['size']for q in rows),outside_index_bytes=sum(q['outside_index_bytes']for q in rows),negative_checks=checks,source_edit_completed=False,validation_scope='Exact native/Pascal/MAP/complete CFG/replay and interval ownership only. Aggregate full build handled by integrating parent; behavior and edit demonstration pending.')
 return json.loads(ENC(report)),n
def install(report,n,write):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=[build.UNIT],entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=functions,sources=[dict(path=k,sha256=v)for k,v in report['sources'].items()],claim='Official original VCL Pascal subset with complete exact proof; aggregate full image and behavior are separate obligations')
 layer.pop('skipped',None);old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if write:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]
def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 before=inputs();report,n=produce();assert before==inputs();install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],full_build=False,behavior=False)),flush=True)
if __name__=='__main__':main()
