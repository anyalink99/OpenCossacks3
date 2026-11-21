"""Validate the resource section's new, disjoint contributions to physical coverage."""
from hashlib import sha256
import json

BASE='decomp/experiments/resource-section-20261122/'
REC='decomp/recovered/'
def owners(read,manifest,blob):
    proof=json.loads(read(BASE+'proof.json'))
    def digest(data):return sha256(data).hexdigest()
    if digest(blob)!=proof['image_sha256']:raise ValueError('Resource reference hash differs')
    for name in ('section.py','metadata.py','dib.py','emitter.py','raster.py','verify.py','marker.py'):
        read(BASE+name)
    for path,expected in proof['inputs'].items():
        if digest(read(path))!=expected:raise ValueError('Changed editable resource input: '+path)
    ranges=[r for r in manifest['chunks'] if r['source'].startswith('asm/resource_fields_')]
    if ranges!=proof['intervals']:raise ValueError('Different resource producer set')
    result=[];end=proof['section_file_offset']
    for r in ranges:
        a=r['file_offset'];b=a+r['size']
        if not end<=a<b<=proof['section_file_offset']+proof['section_size']:raise ValueError('Resource range overlaps')
        if (r['va']!=proof['section_va']+a-proof['section_file_offset'] or digest(blob[a:b])!=r['baseline_sha256'] or
            digest(read(REC+r['source']))!=r['source_sha256']):raise ValueError('Different resource image, address or producer')
        result.append(dict(kind='source_owned_data',file_offset=a,size=b-a,va=r['va'],symbol='PE resources '+hex(r['va']),
                           source=REC+'source-resource-section/resources.json',evidence=BASE+'proof.json',route='mixed build'))
        end=b
    if sum(r['size'] for r in result)!=proof['physical_bytes']:raise ValueError('Resource ownership sum differs')
    return result
