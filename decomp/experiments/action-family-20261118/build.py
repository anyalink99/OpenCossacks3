"""One carrier for three connected action-family batches; strict historical proofs."""
import copy,importlib.util,json,re,shutil,sys,tempfile,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];D=ROOT/'decomp';EXP=Path(__file__).resolve().parent
UNIT='pascal-action-family';SHARED='pascal-fast-classes-103';MODULE='action-family-20261118'
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
b=load('_family_classes',D/'experiments/fast-classes-103/build.py')
prep=load('_family_prep',D/'experiments/batch-preparation-20261118/prepare.py')
obs=load('_family_observe',D/'experiments/batch-carrier-20261118/observe.py')
from address_link import sha,image_bytes,decode,prove_body,replay_link
from graph_link import code_symbols
ENC=lambda x:(json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
TARGETS=[
 ('clients','TComponent.FreeNotification',0x42e490,0x42e4e4,'ordinary'),
 ('clients','TBasicAction.RegisterChanges',0x42ee54,0x42ee60,'ordinary'),
 ('clients','TBasicAction.UnRegisterChanges',0x42ee60,0x42eea0,'ordinary'),
 ('clients','TBasicAction.SetActionComponent',0x42eea0,0x42eecc,'ordinary'),
 ('clients','TBasicActionLink.SetAction',0x42ec98,0x42ecc4,'ordinary'),
 ('routing','TBasicActionLink.Change',0x42ec64,0x42ec7c,'ordinary'),
 ('routing','TBasicActionLink.Execute',0x42ec7c,0x42ec98,'ordinary'),
 ('routing','TBasicActionLink.Update',0x42ecd0,0x42ecdc,'ordinary'),
 ('routing','TBasicAction.Change',0x42ee40,0x42ee54,'ordinary'),
 ('routing','TBasicAction.SetOnExecute',0x42ede4,0x42ee40,'ordinary'),
 ('routing','TBasicAction.Notification',0x42ed80,0x42eda8,'ordinary'),
 ('lifetime','TBasicActionLink.Create',0x42ebe8,0x42ec2c,'constructor'),
 ('lifetime','TBasicActionLink.Destroy',0x42ec30,0x42ec64,'ordinary'),
 ('lifetime','TBasicAction.Create',0x42ecdc,0x42ed20,'constructor'),
 ('lifetime','TBasicAction.Destroy',0x42ed20,0x42ed78,'ordinary')]

def sources():
 paths=[D/'recovered'/SHARED/'Classes.pas',*(D/'recovered'/UNIT).glob('*.pas'),*(D/'recovered'/UNIT).glob('*.dpr')]
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes()) for p in paths}

def produce():
 n,index,manifest,pins=b.base.p.inputs();cfg=b.settings(manifest)
 cfg.update(source_directory=UNIT,entry_point='ActionFamily.dpr',output_image='ActionFamily.dll')
 local=ROOT/'.local/action-family-milestone';local.mkdir(exist_ok=True)
 out=Path(tempfile.mkdtemp(prefix='carrier-',dir=local))
 for folder in [UNIT,SHARED]:shutil.copytree(D/'recovered'/folder,out/folder,ignore=shutil.ignore_patterns('build','__pycache__'))
 before=sources();start=time.perf_counter();c=b.base.carrier_compile.compile_carrier(out,cfg)
 compiler_seconds=time.perf_counter()-start
 text=(out/UNIT/'build/ActionFamily.map').read_text()
 entries=b.base.b.b.b.map_entries(text,c);names={x['symbol']:x['address'] for x in entries}
 symbols=code_symbols(text,c,'Classes',allow_methods=True)
 layout=dict(compiled=obs.inspect_image(c,[{'class':'TBasicAction','virtual_offsets':[16,48,52,68]},
       {'class':'TBasicActionLink','virtual_offsets':[0,4,12,20,24,28]},
       {'class':'TActionView','properties':True},{'class':'TLinkView','properties':True}],b.base.meta.vmts,image_bytes),
   native=obs.inspect_image(n,[{'class':'TBasicAction','virtual_offsets':[16,48,52,68]},
       {'class':'TBasicActionLink','virtual_offsets':[0,4,12,20,24,28]},
       {'class':'TAction','properties':True}],b.base.meta.vmts,image_bytes),source_credit=0)
 (out/'inspection.json').write_bytes(ENC(layout))
 bindings,boundaries=b.terminals(c,n,names)
 # Named identities already independently proved in installed Classes source.
 accepted={r['va'] for r in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']}
 needed={'Classes.TList.Add','Classes.TList.Get','Classes.TList.Delete','Classes.TList.Last',
         'Classes.TComponent.FreeNotification','Classes.TComponent.RemoveFreeNotification',
         'Classes.TComponent.Notification','Classes.TComponent.Create','Classes.TComponent.Destroy'}
 for layer in [manifest['pascal'],*manifest['pascal_layers']]:
  if layer.get('module','').startswith(MODULE):continue
  if not any(q.get('sha256')==before[SHARED+'/Classes.pas'] for q in layer.get('sources',[])):continue
  for row in layer.get('functions',[]):
   symbol=row.get('map_symbol',row.get('unit','')+'.'+row.get('name',''))
   if len({q['address'] for q in entries if q['symbol']==symbol})!=1:continue
   if symbol in needed and symbol in names and row['va'] in accepted:
    if names[symbol] in bindings:assert bindings[names[symbol]]==row['va'],(symbol,bindings[names[symbol]],row['va'])
    bindings[names[symbol]]=row['va']
    boundaries.append(dict(kind='accepted_installed_source',symbol=symbol,compiled=names[symbol],native=row['va']))
 # Existing accepted SysUtils body establishes this direct-callee identity;
 # replay the current carrier's entire body with zero additional source credit.
 dep=next(r for r in json.loads((D/'experiments/fast-sysutils-106/proof.json').read_bytes())['functions'] if r['symbol']=='SysUtils.FreeAndNil')
 assert dep['va']==0x412b18 and dep['va'] in accepted
 at=names['SysUtils.FreeAndNil'];va=dep['va'];size=dep['size']
 code=image_bytes(c,at,size);raw=image_bytes(n,va,size)
 assert sha(raw)==dep['native_sha256']
 patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
 bindings[at]=va
 dependencies=[dict(symbol='SysUtils.FreeAndNil',compiled_va=at,va=va,size=size,code=code.hex(),native=raw.hex(),patches=patches,source_credit=0)]
 rows=[];deferred=[]
 for batch,method,va,upper,profile in TARGETS:
  symbol='Classes.'+method;at=names[symbol]
  try:
   if profile=='constructor':
    code,cg=b.ctor.constructor_body(c,at,symbols[at]['upper_bound'],(names['System.@ClassCreate'],names['System.@AfterConstruction']))
    raw,ng=b.ctor.constructor_body(n,va,upper,(0x4048ec,0x404944))
   else:
    code,cg=b.prior.managed.bounded(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
    raw,ng=b.prior.managed.bounded(n,va,upper,0x404d1c)
   patches=prove_body(code,at,c,raw,va,n,bindings,finally_handlers=(0x404d1c,))
   assert len(code)==len(raw)
   chunks=index['ranges'].get(str(va),{}).get('chunks',[])
   indexed=sum(max(0,min(va+len(raw),q['end'])-max(va,q['start'])) for q in chunks)
   row=dict(batch=batch,symbol=symbol,name=method,map_symbol=symbol,va=va,compiled_va=at,size=len(raw),
      indexed_bytes=indexed,outside_index_bytes=len(raw)-indexed,code=code.hex(),native=raw.hex(),graph=cg,native_graph=ng,
      patches=patches,compiled_sha256=sha(code),native_sha256=sha(raw),instruction_sizes=[i.size for i in decode(code,at)],
      compiled_finally_handlers=[names['System.@HandleFinally']],native_chunks=chunks,status='full_pascal_exact')
   assert replay_link(code,at,c,va,b.proof(row))==raw
   bindings[at]=va;rows.append(row)
  except (AssertionError,ValueError) as error:
   deferred.append(dict(symbol=symbol,va=va,error=str(error),batch=batch))
   (out/'partial.json').write_bytes(ENC(dict(functions=rows,deferred=deferred)))
 assert sources()==before
 report=dict(schema=1,module=MODULE,functions=rows,deferred=deferred,layout=layout,
   native_bindings=boundaries,zero_credit_dependencies=dependencies,sources=before,pins={k:v for k,v in pins.items() if k!='manifest_sha256'},
   runtime_tested=False,source_edit_completed=False)
 (out/'proof.json').write_bytes(ENC(report))
 (local/'latest.json').write_bytes(ENC(dict(archive=out.relative_to(ROOT).as_posix(),compiler_seconds=compiler_seconds,
      seconds=time.perf_counter()-start,matched=len(rows),deferred=deferred)))
 return report,c,n,index,names,bindings,out,cfg

run=produce

if __name__=='__main__':
 report,*_=produce();print(json.dumps(dict(matched=len(report['functions']),bytes=sum(r['size'] for r in report['functions']),deferred=report['deferred'])))
