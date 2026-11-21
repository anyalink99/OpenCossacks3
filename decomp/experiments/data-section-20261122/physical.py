"""Check each DATA producer and register only the disjoint semantic intervals it contains."""
import hashlib
import json

BASE='decomp/experiments/data-section-20261122/'
REC='decomp/recovered/'

def owners(read,manifest,blob):
    def digest(data):return hashlib.sha256(data).hexdigest()
    proof=json.loads(read(BASE+'proof.json'))
    if digest(blob)!=proof['image_sha256'] or digest(read(BASE+'residual.tsv'))!=proof['residual_map_sha256']:
        raise ValueError('Changed image or DATA dependency map')
    for path,expected in proof['inputs'].items():
        if digest(read(path))!=expected:raise ValueError('Changed DATA source '+path)
    rows=[r for r in manifest['chunks'] if r['source'].startswith('asm/initialized_data_')]
    if rows!=proof['intervals']:raise ValueError('Different DATA producers')
    records=iter(proof['symbols']);result=[]
    for r in rows:
        a=r['file_offset'];b=a+r['size'];va=r['va']
        if (va-proof['section_va']!=a-proof['section_file_offset'] or digest(blob[a:b])!=r['baseline_sha256']
            or digest(read(REC+r['source']))!=r['source_sha256']):raise ValueError('Changed source range')
        while a<b:
            item=next(records);n=item['size']
            if item['va']!=va or not 0<n<=b-a:raise ValueError('Different symbolic DATA extent')
            result.append(dict(kind='source_owned_data',file_offset=a,size=n,va=va,symbol=item['name'],
                               source=item['source'],evidence=BASE+'proof.json',route='mixed build'))
            a+=n;va+=n
    if next(records,None) or sum(r['size'] for r in result)!=proof['physical_bytes']:raise ValueError('Different DATA sum')
    return result
