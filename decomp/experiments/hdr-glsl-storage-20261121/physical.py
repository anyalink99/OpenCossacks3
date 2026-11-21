"""Read proven HDL shader-text storage from installed assembly and its selector proof."""
import hashlib
import json
import struct

BASE='decomp/experiments/hdr-glsl-storage-20261121/'
SELECTORS='decomp/experiments/hdr-shader-sources-20261121/'
REC='decomp/recovered/'
CHUNKS={'asm/00_005b1012_hdr_glsl.asm','asm/00_005c1012_hdr_glsl.asm'}
def owners(read,manifest,blob):
    rows={r['source']:r for r in manifest['chunks'] if r['source'] in CHUNKS}
    if not rows:
        return []
    if set(rows)!=CHUNKS:
        raise ValueError('Incomplete shader source installation')
    proof=json.loads(read(BASE+'proof.json'))
    digest=lambda b:hashlib.sha256(b).hexdigest()
    if digest(blob)!=proof['reference_sha256'] or digest(read(SELECTORS+'proof.json'))!=proof['selector_proof_sha256']:
        raise ValueError('Shader ownership proof belongs to different inputs')
    if {r['source'] for r in proof['chunks']}!=CHUNKS:
        raise ValueError('Different shader assembly chunks')
    for chunk in proof['chunks']:
        src=rows[chunk['source']]
        if (digest(read(REC+src['source'])),src['source_sha256'],src['baseline_sha256'])!=(
                chunk['source_sha256'],chunk['source_sha256'],chunk['sha256']):
            raise ValueError('Shader data producer changed')
    result=[]
    for item in proof['intervals']:
        path=REC+item['shader']
        text=read(path).replace(b'\r\n',b'\n').replace(b'\n',b'\r\n')
        payload=struct.pack('<iI',-1,len(text))+text+b'\0'
        off=item['file_offset']; size=item['size']
        if len(text)!=item['text_size'] or len(payload)!=size or digest(payload)!=item['sha256'] or blob[off:off+size]!=payload:
            raise ValueError('Shader source or its storage differs from the accepted output')
        result.append(dict(kind='source_owned_data',va=item['va'],size=size,file_offset=off,
                           symbol=item['shader'].split('/')[-1],source=path,
                           route='mixed build',evidence=BASE+'proof.json'))
    if len(result)!=40 or sum(r['size'] for r in result)!=proof['physical_bytes']:
        raise ValueError('Incomplete shader storage evidence')
    return result
