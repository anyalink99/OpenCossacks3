"""Admit complete source-compiled constant slots into whole-image ownership."""
import hashlib
import json
import struct
BASE='decomp/experiments/pascal-constant-storage-20261121/'
REC='decomp/recovered/'
def owners(read,manifest,blob):
    digest=lambda data:hashlib.sha256(data).hexdigest()
    proof=json.loads(read(BASE+'proof.json'))
    if digest(blob)!=proof['reference_sha256']:raise ValueError('Unverified native constant image')
    chunks={r['source']:r for r in manifest['chunks'] if r['source'].endswith('_pascal_strings.asm')}
    if set(chunks)!={r['source'] for r in proof['chunks']}:raise ValueError('Incomplete installed constant chunks')
    for r in proof['chunks']:
        c=chunks[r['source']]
        if (digest(read(REC+c['source'])),c['source_sha256'],c['baseline_sha256'])!=(r['source_sha256'],r['source_sha256'],r['sha256']):
            raise ValueError('Different installed constant producer')
    native={f['va']:f for l in manifest['pascal_layers'] for f in l['functions']}
    owners={r['va']:r for r in proof['owners']};sources={};fields={}
    for va,o in owners.items():
        path=REC+o['source']
        if path not in sources:sources[path]=read(path)
        f=native[va]
        if digest(sources[path])!=o['source_sha256'] or f['baseline_sha256']!=o['native_sha256'] or f['map_symbol']!=o['symbol']:
            raise ValueError('Different Pascal string owner')
        fields[va]={p['offset']:p['native_target'] for p in f['link_proof']['patches']}
    results=[]
    for r in proof['intervals']:
        off=r['file_offset'];size=r['size'];owner=r['owner'];o=owners[owner];path=REC+o['source']
        obj=blob[off:off+size]
        if (digest(obj)!=r['sha256'] or struct.unpack('<iI',obj[:8])!=(-1,size-9) or obj[-1:]!=b'\0'
                or fields[owner][r['operand_offset']]!=r['va']+8 or b"'"+obj[8:-1].replace(b"'",b"''")+b"'" not in sources[path]):
            raise ValueError('Invalid native binding for Pascal string')
        results.append(dict(kind='source_owned_data',va=r['va'],file_offset=off,size=size,
                            symbol=o['symbol']+' / '+obj[8:-1].decode('ascii'),source=path,route='mixed build',
                            evidence=BASE+'proof.json'))
    if sum(i['size'] for i in results)!=proof['physical_bytes']:raise ValueError('Incomplete Pascal source-data union')
    return results
