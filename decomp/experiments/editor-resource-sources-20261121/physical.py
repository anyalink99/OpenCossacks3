"""Verify that each form and resource string table belongs to its installed image slot."""
import hashlib
import json
BASE='decomp/experiments/editor-resource-sources-20261121/'
SRC='decomp/recovered/source-editor-resources/'
def owners(read,manifest,blob):
    sha=lambda data:hashlib.sha256(data).hexdigest()
    proof=json.loads(read(BASE+'proof.json'))
    if sha(blob)!=proof['reference_sha256']:raise ValueError('Different PE resource image')
    catalog=json.loads(read(SRC+'resources.json'))
    chunks={r['source']:r for r in manifest['chunks'] if r['source'].startswith('asm/rsrc_')}
    if len(catalog)!=len(chunks) or set(chunks)!={r['chunk'] for r in proof['intervals']}:
        raise ValueError('Incomplete set of source resources')
    out=[]
    for r,base in zip(proof['intervals'],catalog):
        if any(r[k]!=v for k,v in base.items()):raise ValueError('Resource metadata mismatch')
        c=chunks[r['chunk']];off=r['file_offset'];n=r['size'];source=SRC+r['file']
        if ((c['va'],c['size'],c['file_offset'],c['baseline_sha256'],c['source_sha256'])
            !=(r['va'],n,off,r['sha256'],r['chunk_sha256']) or sha(blob[off:off+n])!=r['sha256']
            or sha(read(source))!=r['source_sha256'] or sha(read('decomp/recovered/'+r['chunk']))!=r['chunk_sha256']):
            raise ValueError('Changed form or string-table resource')
        out.append(dict(kind='source_owned_data',va=r['va'],file_offset=off,size=n,symbol=r['name'],
                        source=source,route='mixed build',evidence=BASE+'proof.json'))
    if sum(r['size'] for r in out)!=proof['physical_bytes']:raise ValueError('Resource size mismatch')
    return out
