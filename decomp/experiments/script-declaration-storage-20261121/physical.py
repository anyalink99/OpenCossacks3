"""Attach certified script declarations to the physical image accounting."""
import hashlib
import json
from pathlib import Path
import struct
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from storage import inputs,MODULES

BASE='decomp/experiments/script-declaration-storage-20261121/'
REC='decomp/recovered/'
def owners(read,manifest,blob):
    proof=json.loads(read(BASE+'proof.json'))
    digest=lambda b:hashlib.sha256(b).hexdigest()
    if digest(blob)!=proof['reference_sha256']:raise ValueError('Different script API reference image')
    installed={r['source']:r for r in manifest['chunks'] if r['source'].endswith('_script_decls.asm')}
    if not installed or set(installed)!={r['source'] for r in proof['chunks']}:
        raise ValueError('Incomplete script declaration storage installation')
    for row in proof['chunks']:
        src=row['source'];item=installed[src]
        if (digest(read(REC+src)),item['source_sha256'],item['baseline_sha256'])!=(row['source_sha256'],row['source_sha256'],row['sha256']):
            raise ValueError('Different declaration producer: '+src)
    read(BASE+'storage.py');read(BASE+'chunks.json')
    for mod in MODULES:
        folder='decomp/experiments/'+mod+'/'
        read(folder+'proof.json');read(folder+('registrations.json' if mod=='script-gameplay-59' else 'registry.json'))
    hashes={}
    for owner in proof['registrars']:
        path=owner['source']
        if path not in hashes:hashes[path]=digest(read(REC+path))
        if hashes[path]!=owner['source_sha256']:raise ValueError('Different registrar source: '+path)
    slots,_=inputs(manifest)
    if len(slots)!=len(proof['intervals']):raise ValueError('Different declaration count')
    result=[]
    for s,r in zip(slots,proof['intervals']):
        raw=s['text'];payload=struct.pack('<iI',-1,len(raw))+raw+b'\0'
        off=r['file_offset'];size=r['size']
        if (s['va'],s['owner'],s['ordinal'],len(payload),digest(payload))!=(r['va'],r['owner'],r['ordinal'],size,r['sha256']) or blob[off:off+size]!=payload:
            raise ValueError('Different source declaration or physical destination')
        result.append(dict(kind='source_owned_data',va=s['va'],size=size,file_offset=off,symbol=raw.decode('cp1251').strip(),
                           source=REC+s['source'],route='mixed build',evidence=BASE+'proof.json'))
    if sum(o['size'] for o in result)!=proof['physical_bytes']:raise ValueError('Different declaration accounting')
    return result
