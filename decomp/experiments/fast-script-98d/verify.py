"""Fresh complete proof and append-only ownership for the PFX binding family."""
import argparse,copy,json,sys
from pathlib import Path
import build
from address_link import sha
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
def sources():
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for folder in [build.UNIT,'pascal-fast-script-98','pascal-fast-script-98b','pascal-fast-script-98c']for p in sorted((D/'recovered'/folder).iterdir())if p.suffix in ('.pas','.dpr')}
def inputs():
 paths=set(EXP.glob('*.py'))|set(EXP.glob('abi.json'))|set(EXP.glob('api.json'))|set(EXP.glob('targets.json'))|set(EXP.glob('class-refs.json'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 paths.update(D/'recovered'/p for p in sources())
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def ownership(report):
 rows=report['functions'];spans=[(q['va'],q['va']+q['size'])for q in rows];vas={q['va']for q in rows}
 assert len(vas)==len(rows)==11 and sum(q['indexed_bytes']for q in rows)==629
 def overlaps(lo,hi):return any(lo<b and a<hi for a,b in spans)
 idx=json.loads((D/'reference/native_ranges.json').read_bytes())
 for k,q in idx['ranges'].items():
  for part in q['chunks']:
   if overlaps(part['start'],part['end']):assert int(k)in vas
 m=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for q in layer.get('functions',[]):assert not overlaps(q['va'],q['va']+q['size'])
 for q in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if q['va']in vas:assert 'decomp/experiments/fast-script-98d/proof.json'in q['proof_sources']
  else:
   for lo,hi in q['ranges']:assert not overlaps(lo,hi)
def install(report,n,write):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='ScriptProbe98d.dpr',output_image='ScriptProbe98d.dll',unit_directories=['pascal-fast-script-98','pascal-fast-script-98b','pascal-fast-script-98c'],functions=functions,sources=[dict(path=k,sha256=v)for k,v in sorted(sources().items())])
 layer.pop('skipped',None);layer['claim']='Exact PFX source-library creation and propagation; 11 source bodies, retained native factory/find/apply services; behavior/full-image edit checks deferred by current user fast-recovery scope'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if write:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]
def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args()
 if not a.freeze:assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 before=inputs();report,n=build.run();ownership(report);assert inputs()==before
 report.update(sources=sources(),accepted_count=11,indexed_bytes=629,full_native_bytes=629,outside_index_bytes=0,source_edit_completed=False,behavior_tested=False,full_image_tested=False)
 if a.freeze:
  assert not(EXP/'proof.json').exists();install(report,n,True);(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=11,indexed_bytes=629,behavior_tested=False,full_image_tested=False)),flush=True)
if __name__=='__main__':main()
