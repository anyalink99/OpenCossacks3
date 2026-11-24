"""Account for the generated SynEdit Pascal keyword string intervals."""
from hashlib import sha256
import json
import struct

MODULE='delphi-synedit-pascal-keyword-strings-20261124'
TAG='source_typed_proof'
KEY='source_typed_fields'
REPORT=f'decomp/experiments/{MODULE}/proof.json'


def digest(data):
    return sha256(data).hexdigest()


def prior_manifest(read,manifest):
    proof=json.loads(read(REPORT))
    rows=[]
    for row in manifest['chunks']:
        before=dict(row)
        if row.get(TAG)==MODULE:
            assert before[KEY]==proof['groups'][row['source']]
            del before[TAG],before[KEY]
        rows.append(before)
    return dict(manifest,chunks=rows)


def owners(read,manifest,blob):
    proof=json.loads(read(REPORT))
    assert proof['module']==MODULE and digest(blob)==proof['image_sha256']
    assert proof['substitution']['inverted_bytes']==proof['physical_bytes']==1682
    for path,expected in proof['inputs'].items():
        assert digest(read(path))==expected,path
    active={r['source']:r for r in manifest['chunks'] if r.get(TAG)==MODULE}
    assert active.keys()==proof['groups'].keys()
    for source,fields in proof['groups'].items():
        assert active[source][KEY]==fields
    output=[]
    for row in proof['objects']:
        chunk=active[row['chunk']]
        f=row['field']
        assert f in chunk[KEY] and f['type']=='AnsiString' and f['text']==row['text']
        text=f['text'].encode('ascii')
        data=struct.pack('<iI',-1,len(text))+text+b'\0'
        start=chunk['file_offset']+f['offset']
        assert start==row['file_offset'] and chunk['va']+f['offset']==row['va']
        assert len(data)==row['size']==f['size'] and blob[start:start+len(data)]==data
        output.append(dict(kind='source_owned_data',va=row['va'],file_offset=start,size=len(data),
                           symbol=row['symbol'],source=row['source'],route='mixed build',evidence=REPORT))
    spans=sorted((r['file_offset'],r['file_offset']+r['size']) for r in output)
    assert all(a[1]<=b[0] for a,b in zip(spans,spans[1:]))
    assert len(output)==111 and sum(r['size'] for r in output)==1682
    return output
