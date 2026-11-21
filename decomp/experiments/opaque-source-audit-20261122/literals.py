"""Prove a native Delphi AnsiString using the consumer's source, MAP and operand."""
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import sys
import tempfile
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]; REC=ROOT/'decomp/recovered'
sys.path.insert(0,str(ROOT/'tools'))
from recovery_compile_group import base
from address_link import image_bytes
from hashlib import sha256
import struct

def require(value,message):
    if not value:raise ValueError(message)

def carrier(work, layer, pins):
    from copy import deepcopy
    import shutil
    cfg=deepcopy(layer)
    dependencies = []
    if cfg.get('module') == 'ds-array-support-20261117':
        for name in ('pascal-serialization-kernels/C3DescriptorCore.pas',
                     'pascal-typed-lifecycle/C3TypeDescriptors.pas'):
            dependencies.append(dict(path=name, sha256=pins[name]))
    for item in cfg['sources'] + dependencies:
        source=REC/item['path'];dest=work/item['path']
        require(sha256(source.read_bytes()).hexdigest()==item['sha256'],'Pascal source hash changed: '+item['path'])
        dest.parent.mkdir(exist_ok=True,parents=True);shutil.copyfile(source,dest)
    for directory in cfg.get('unit_directories',[]):
        (work/directory).mkdir(exist_ok=True,parents=True)
    for key in ('compiler','library_directory'):cfg[key]=str((REC/cfg[key]).resolve())
    for key in ('libraries','compiler_support'):
        cfg[key]=[dict(i,path=str((REC/i['path']).resolve())) for i in cfg.get(key,[])]
    compiler=base.helper.v.base.carrier_compile
    require(cfg['compiler_profile']==compiler.PROFILE,'Unsupported compiler profile')
    compiled=compiler.compile_pascal(work,cfg)
    return compiled,(work/cfg['source_directory']/'build'/Path(cfg['output_image']).with_suffix('.map')).read_text()

def prove(manifest,selection,native,workers=2):
    settings={r.get('module'):r for r in manifest['pascal_layers']}
    pins = {r['path']: r['sha256'] for layer in manifest['pascal_layers'] for r in layer['sources']}
    def compile_one(job):
        module,targets=job; layer=settings[module]
        result=[];unresolved=[]
        with tempfile.TemporaryDirectory(prefix='oa',dir=ROOT/'.local') as folder:
            try:
                compiled,text=carrier(Path(folder)/'p',layer,pins)
            except (ValueError, RuntimeError, OSError) as err:
                return [],[dict(module=module,pointer=r[0],reason='compile: '+str(err)[:400]) for r in targets]
            names=defaultdict(set)
            for e in base.map_entries(text,compiled):
                if e['segment']==1:names[e['symbol'].lower()].add(e['address'])
            owners={r['va']:r for r in layer['functions']}
            checked={};sources={}
            for ptr,va,offset,length in targets:
                try:
                    owner=owners[va];proof=owner['link_proof'];ca=proof['compiled_va']
                    path=layer['source_directory']+'/'+owner['unit']+'.pas'
                    if va not in checked:
                        require(ca in names[owner['map_symbol'].lower()],'MAP symbol/entry mismatch')
                        for pe,address,digest in [(compiled,ca,proof['compiled_sha256']),(native,va,owner['baseline_sha256'])]:
                            require(sha256(image_bytes(pe,address,owner['size'])).hexdigest()==digest,'Consumer body hash differs')
                        checked[va]={p['offset']:p for p in proof['patches']}
                    field=checked[va][offset];cp=field['compiled_target']
                    require(field['native_target']==ptr and not field['relative'] and field['width']==4,'Different operand')
                    for pe,address,dest in [(compiled,ca,cp),(native,va,ptr)]:
                        require(image_bytes(pe,address+offset,4)==struct.pack('<I',dest),'Different pointer in code')
                    record=image_bytes(compiled,cp-8,length+9)
                    require(record==image_bytes(native,ptr-8,len(record)),'Compiler literal differs')
                    require(record[:8]==struct.pack('<iI',-1,length) and record[-1:]==b'\0','Invalid AnsiString')
                    raw=record[8:-1]
                    if path not in sources:sources[path]=(REC/path).read_bytes()
                    require(b"'"+raw.replace(b"'",b"''")+b"'" in sources[path],'Missing source literal')
                    require(all(32<=b<=126 for b in raw),'Non-ASCII Pascal literal')
                    result.append(dict(va=ptr-8,size=len(record),source='decomp/recovered/'+path,
                                       text=raw.decode('ascii'),symbol=owner['map_symbol'],kind='pascal_ansistring',
                                       source_sha256=sha256(sources[path]).hexdigest(),module=module,
                                       consumer=va,operand=offset,compiled_pointer=cp,sha256=sha256(record).hexdigest()))
                except (KeyError,ValueError) as err:unresolved.append(dict(module=module,pointer=ptr,reason=str(err)))
        return result,unresolved
    accepted=[];missed=[]
    # A genuine compiler failure is a failed run; individual unsupported bindings are reported.
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for rows,skips in pool.map(compile_one,sorted(selection.items())):
            accepted.extend(rows);missed.extend(skips)
    return sorted(accepted,key=lambda r:r['va']),missed
