"""Fresh token-consumption source, native ABI/layout, ownership and replay."""
import argparse,copy,json,shutil,sys,time
from pathlib import Path
import build
from address_link import sha,image_bytes,decode,replay_link
EXP,D,ROOT,ENC=build.EXP,build.D,build.ROOT,build.ENC
READ=lambda p:json.loads(p.read_bytes())
SIZES=[23,33,16,50]
SPANS=[(va,va+size)for va,size in zip(build.API.values(),SIZES)]

def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'contracts.json',EXP/'deferred.json',D/'reference/delphi_metadata.json',D/'recovered/pascal-script-diagnostics/DsLocations.pas',D/'reference/delphi7/Source/Rtl/Sys/System.pas',D/'reference/delphi7/Source/Rtl/Sys/SysUtils.pas'}
 paths.update(p for p in (D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr'))
 for module in list(sys.modules.values()):
  p=Path(getattr(module,'__file__','')or'.').resolve()
  if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.resolve().relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}

def ownership(rows,index):
 assert [(r['va'],r['va']+r['size'])for r in rows]==SPANS
 def overlap(a,b):return any(a<hi and lo<b for lo,hi in SPANS)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlap(part['start'],part['end']):assert int(key)in build.API.values(),'Foreign indexed owner'
 m=READ(D/'recovered/project.json')
 for layer in [m['pascal']]+m['pascal_layers']:
  if layer.get('module')==build.MODULE:continue
  for row in layer.get('functions',[]):assert not overlap(row['va'],row['va']+row['size']),'Foreign installed interval'
 for row in READ(ROOT/'recovery/accepted.json')['functions']:
  if row['va']in build.API.values():assert 'decomp/experiments/'+build.MODULE+'/proof.json'in row['proof_sources']
  else:
   for a,b in row['ranges']:assert not overlap(a,b),'Accepted overlap'

def contracts(report,c,n,names,bindings):
 class_ref=build.prior.class_reference(c,n,dict(class_name='TTokenView',native_cell=0x5171dc,native_owning_extent=32,native_class='TDSToken',source_borrowed_prefix=32),bindings)
 rows={r['va']:r for r in report['functions']};boundaries=READ(EXP/'contracts.json');seen=set()
 for q in boundaries:
  symbol,va=q['symbol'],q['va'];assert build.TARGETS[symbol]==va and bindings[names[symbol]]==va
  assert sha(image_bytes(n,va,q['prefix_size']))==q['prefix_sha256']and q['native_calls']
  for w in q['native_calls']:
   ins,=[i for i in decode(bytes.fromhex(rows[w['caller']]['native']),w['caller'])if i.address==w['site']]
   assert ins.mnemonic=='call'and ins.op_str==hex(va)and ins.bytes.hex()==w['bytes']
  seen.add(names[symbol])
 # Match the complete linked RTL SameText body to the native implementation.
 # It is assembler in the official RTL: this is an identity proof, zero source credit.
 same=names['SysUtils.SameText'];native_same=0x40be30
 from graph_link import code_symbols
 rtl=code_symbols((ROOT/'.local/ds-token-consumption-20261117'/build.UNIT/'build/DsTokenConsumptionProbe.map').read_text(),c,'SysUtils',allow_methods=True)
 cc,cg=build.prior.bound(c,same,rtl[same]['upper_bound'],names.get('System.@HandleFinally',0));nn,ng=build.prior.bound(n,native_same,native_same+35,0x404d1c)
 compare=names['SysUtils.CompareText'];bs=dict(bindings);bs[compare]=0x40bddc
 patches=build.base.p.prove_body(cc,same,c,nn,native_same,n,bs)
 assert len(cc)==len(nn)==35
 for row in report['functions']:
  assert not row['graph']['frames']and not row['native_graph']['frames']
  for patch in row['patches']:
   if patch['compiled_target']in bindings:assert patch['compiled_target']in seen or patch['native_target']in build.API.values()or patch['native_target']==0x5171dc
 native_class,=[r for r in READ(D/'reference/delphi_metadata.json')['classes']if r['name']=='TDSTokenizer']
 assert native_class['size']==36
 return dict(token_class_reference=class_ref,native_tokenizer_extent=36,native_boundaries=boundaries,rtl_identity=dict(symbol='SysUtils.SameText',compiled_va=same,native_va=native_same,size=35,compiled=cc.hex(),native=nn.hex(),patches=patches,graph=cg,native_graph=ng,official_source='reference/delphi7/Source/Rtl/Sys/SysUtils.pas',source_credit=0))

def negatives(report,c,n,index,names,bindings):
 results=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):results.append(label)
  else:raise AssertionError('Corruption accepted: '+label)
 row=report['functions'][0];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 reject('kind_consumer_truncation',lambda:replay_link(code[:-1],at,c,row['va'],build.old.old.proof(row)))
 field=next(i for i in decode(code,at)if i.disp_size and i.disp==0x14);bad=bytearray(code);bad[field.address-at+field.disp_offset]^=4
 reject('wrong_token_kind_offset',lambda:build.base.p.prove_body(bytes(bad),at,c,raw,row['va'],n,bindings))
 wrong=dict(bindings);wrong[names['DsLocations.TTokenizerView.Advance']]+=4
 reject('wrong_advance_binding',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 row=report['functions'][-1];at=row['compiled_va'];code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native'])
 wrong=dict(bindings);wrong[next(k for k,v in bindings.items()if v==0x5171dc)]+=4
 reject('wrong_native_token_class',lambda:build.base.p.prove_body(code,at,c,raw,row['va'],n,wrong))
 wrong=copy.deepcopy(index);wrong['ranges']['1']={'chunks':[dict(start=SPANS[0][0],end=SPANS[0][0]+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 return results

def install(report,n,update):
 p=D/'recovered/project.json';m=READ(p);functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['map_symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.old.old.proof(q)))
 sources=[dict(path=build.UNIT+'/'+k,sha256=v)for k,v in sorted(report['sources'].items())]
 sources.append(dict(path='pascal-script-diagnostics/DsLocations.pas',sha256=sha((D/'recovered/pascal-script-diagnostics/DsLocations.pas').read_bytes())))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,source_directory=build.UNIT,unit_directories=['pascal-script-diagnostics'],entry_point='DsTokenConsumptionProbe.dpr',output_image='DsTokenConsumptionProbe.dll',functions=functions,sources=sources)
 layer.pop('skipped',None);layer['claim']='Exact token kind/text matching and consumption plus native-class token creation; borrowed tokenizer; scanner and lifetime boundaries remain; source-edit/runtime pending'
 prior=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(prior)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert prior==[json.loads(ENC(layer))]

def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--freeze',action='store_true');p.add_argument('--install',action='store_true');a=p.parse_args()
 if not(a.draft or a.freeze):assert READ(EXP/'inputs-sha256.json')==inputs()
 before=inputs();report,c,n,index,names,bindings,out,cfg=build.run();assert not report['deferred']
 ownership(report['functions'],index);report.update(contracts(report,c,n,names,bindings));report['negative_checks']=negatives(report,c,n,index,names,bindings)
 report.update(schema=1,matched_count=4,indexed_bytes=122,full_native_bytes=122,outside_index_bytes=0,data_bytes=0,source_edit='pending',runtime='pending: no execution performed')
 assert sum(r['size']for r in report['functions'])==sum(r['indexed_bytes']for r in report['functions'])==122
 assert before==inputs()
 if not a.draft or a.install:install(report,n,a.install)
 if a.freeze:
  assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 elif a.draft:(out/'verified-draft.json').write_bytes(ENC(report))
 else:assert READ(EXP/'proof.json')==report
 archive=out/'archives'/str(time.time_ns());archive.mkdir(parents=True);shutil.copytree(out/build.UNIT,archive/build.UNIT);(archive/'proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,functions=4,indexed_bytes=122,negative_checks=len(report['negative_checks']),rtl_identity_bytes=35)),flush=True)
if __name__=='__main__':main()
