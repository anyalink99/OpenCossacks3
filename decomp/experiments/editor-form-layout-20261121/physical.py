"""Admit only the two form fragments on each side of retained bitmap properties."""
import json
import hashlib
BASE='decomp/experiments/editor-form-layout-20261121/'
def owners(read,manifest,blob):
    sha=lambda blob:hashlib.sha256(blob).hexdigest()
    proof=json.loads(read(BASE+'proof.json'))
    if sha(blob)!=proof['reference_sha256']:raise ValueError('Different form image')
    installed={r['source']:r for r in manifest['chunks'] if r['source'].startswith('asm/form_part_')}
    if set(installed)!={r['chunk'] for r in proof['intervals']}:raise ValueError('Missing form layout chunk')
    out=[]
    for r in proof['intervals']:
        item=installed[r['chunk']];a=r['file_offset'];b=a+r['size'];source='decomp/recovered/source-editor-layouts/'+r['file']
        if (item['file_offset']!=a or item['va']!=r['va'] or item['size']!=b-a or item['baseline_sha256']!=r['sha256']
            or sha(blob[a:b])!=r['sha256'] or sha(read(source))!=r['source_sha256']
            or sha(read('decomp/recovered/'+r['chunk']))!=item['source_sha256'] or item['source_sha256']!=r['chunk_sha256']
            or any(t['file_offset']<b and a<t['file_offset']+t['size'] for t in proof['retained_bitmap_intervals'])):
            raise ValueError('Changed form source, retained boundary, or storage')
        out.append(dict(kind='source_owned_data',va=r['va'],file_offset=a,size=b-a,symbol=r['name'],source=source,route='mixed build',evidence=BASE+'proof.json'))
    return out
