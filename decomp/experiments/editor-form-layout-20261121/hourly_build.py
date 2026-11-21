"""Rebuild the four Pascal batches and all data chunks against a poisoned reference fixture."""
from pathlib import Path
import sys,subprocess,tempfile,shutil,json,hashlib
HERE=Path(__file__).resolve().parent;root=HERE.parents[2];rec=root/'decomp/recovered'
m=json.loads((rec/'project.json').read_bytes())
mods={'cadencer-subscriber-properties-20261121','effect-renderer-subscriptions-20261121','stock-variant-operators-20261121','hdr-shader-sources-20261121'}
layers=[l for l in m['pascal_layers'] if l.get('module') in mods];assert len(layers)==4
b=bytearray((root/'decomp/game/cossacks.exe').read_bytes());expected=hashlib.sha256(b).hexdigest();targets=set()
exps=['hdr-glsl-storage-20261121','script-declaration-storage-20261121','pascal-constant-storage-20261121','editor-resource-sources-20261121','editor-form-layout-20261121']
data_bytes=0;code_bytes=sum(r['size'] for l in layers for r in l['functions'])
for e in exps:
 q=json.loads((root/'decomp/experiments'/e/'proof.json').read_bytes())
 data_bytes+=q['physical_bytes']
 targets.update(r['source'] for r in q.get('chunks',[]))
 for r in q['intervals']:
  a=r['file_offset'];b[a:a+r['size']]=b'\xa5'*r['size']
  if 'chunk' in r:targets.add(r['chunk'])
for l in layers:
 for r in l['functions']:
  a=r['file_offset'];b[a:a+r['size']]=b'\xa5'*r['size']
rows=[r for r in m['chunks'] if r['source'] in targets]
with tempfile.TemporaryDirectory(prefix='hx',dir=root/'.local') as tmp:
 st=Path(tmp);(st/'asm').mkdir();(st/'opaque.bin').write_bytes(b)
 for r in rows:shutil.copyfile(rec/r['source'],st/r['source'])
 shutil.copytree(rec/'tools/Delphi7',st/'tools/Delphi7')
 for l in layers:
  for s in l['sources']:
   dest=st/s['path'];dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(rec/s['path'],dest)
  for path in l.get('unit_directories',[]):(st/path).mkdir(exist_ok=True,parents=True)
 cfg={**m,'pascal':None,'pascal_layers':layers,'chunks':rows,'opaque_sha256':hashlib.sha256(b).hexdigest()}
 (st/'project.json').write_text(json.dumps(cfg),encoding='ascii')
 cmd=[sys.executable,'-B',str(root/'decomp/decomp.py'),'mixed','build','--project',str(st),'--nasm',str(rec/'tools/nasm.exe'),'--workers','2']
 subprocess.run(cmd,check=True);image=(st/'build/cossacks.exe').read_bytes();assert hashlib.sha256(image).hexdigest()==expected
 report=dict(whole_output_verified=True,bytes=len(image),new_bytes=data_bytes+code_bytes,covered_data=data_bytes,code=code_bytes,functions=sum(len(l['functions']) for l in layers),changed_chunks=len(rows),sha256=expected,canonical_checkpoint=False)
 assert report==json.loads((HERE/'hourly-build.json').read_bytes())
 print(report)
