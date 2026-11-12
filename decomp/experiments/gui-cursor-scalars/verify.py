"""Exact three-body proof, explicit native boundary, ownership, negatives and Delphi fixtures."""
import argparse,copy,json,shutil,tempfile
from pathlib import Path
import build,fixture
from address_link import sha,replay_link,decode
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
SPANS=[(0x5a6b44,0x5a6b60),(0x5a6b60,0x5a6b74),(0x5a6b80,0x5a6b94)]

def sources():
 return {p.name:sha(p.read_bytes())for p in sorted((D/'recovered'/build.UNIT).iterdir())if p.suffix in('.pas','.dpr')}

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 if(EXP/'edit-demo.json').exists():paths.add(EXP/'edit-demo.json')
 paths.update(D/'recovered'/build.UNIT/p for p in sources())
 for module in list(__import__('sys').modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index):
 assert [(q['va'],q['va']+q['size'])for q in rows]==SPANS
 vas={a for a,b in SPANS}
 def overlaps(lo,hi):return any(lo<b and a<hi for a,b in SPANS)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlaps(part['start'],part['end']):assert int(key)in vas
 manifest=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [manifest['pascal']]+manifest['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for row in layer.get('functions',[]):assert not overlaps(row['va'],row['va']+row['size'])
 for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if row['va']in vas:assert 'decomp/experiments/gui-cursor-scalars/proof.json'in row['proof_sources']
  else:
   for lo,hi in row['ranges']:assert not overlaps(lo,hi)

def negatives(report,c,n,names,bindings,index):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):checks.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 for row in report['functions']:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);at=row['compiled_va'];va=row['va'];proof=build.proof(row);prefix=row['symbol']
  reject(prefix+'_truncation',lambda:replay_link(code[:-1],at,c,va,proof))
  reject(prefix+'_opcode',lambda:replay_link(bytes([code[0]^1])+code[1:],at,c,va,proof))
  field=next(i for i in decode(code,at)if i.disp_size)
  wrong=bytearray(code);wrong[field.address-at+field.disp_offset]^=4
  reject(prefix+'_field',lambda:build.base.p.prove_body(bytes(wrong),at,c,raw,va,n,bindings))
  reject(prefix+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+len(code)-1,names['System.@HandleFinally']))
  reject(prefix+'_placement',lambda:replay_link(code,at,c,va+1,proof))
  if va!=0x5a6b44:
   bad=dict(bindings);bad[names['CursorScalars.TCursorView.RefreshNative']]+=4
   reject(prefix+'_native_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=SPANS[0][0],end=SPANS[0][0]+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 return checks

def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit='CursorScalars',va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,entry_point='CursorScalarsProbe.dpr',output_image='CursorScalarsProbe.dll',functions=functions,sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())])
 layer.pop('skipped',None);layer['claim']='Three exact scalar cursor bodies; native refresh boundary retained; borrowed views, no native lifetime or rendering claim'
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]

def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  ownership(report['functions'],index)
  for row in report['functions']:assert not row['graph']['frames']and not row['native_graph']['frames']
  report.update(schema=1,module=build.MODULE,matched_count=3,indexed_bytes=68,full_native_bytes=68,outside_index_bytes=0,sources=sources(),negative_checks=negatives(report,c,n,names,bindings,index),source_CPU=fixture.run(out,cfg),source_edit_demonstration='decomp/experiments/gui-cursor-scalars/edit-demo.json',source_edit_completed=(EXP/'edit-demo.json').exists())
  archive=ROOT/'.local/gui-cursor-scalars/proof-archive';archive.mkdir(parents=True,exist_ok=True)
  saved=Path(tempfile.mkdtemp(prefix='proof-',dir=archive));shutil.copytree(out/build.UNIT,saved/build.UNIT);(saved/'proof.json').write_bytes(ENC(report))
  return report,n
 finally:build.cleanup(out)

def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==inputs()
 before=inputs();report,n=produce();assert inputs()==before
 if a.draft:
  folder=ROOT/'.local/gui-cursor-scalars';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  assert report['source_edit_completed'],'Complete the full EXE/edit demonstration before freezing acceptance evidence'
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:
  install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=3,indexed_bytes=68,negatives=len(report['negative_checks']),source_CPU=report['source_CPU']['results'])),flush=True)
if __name__=='__main__':main()
