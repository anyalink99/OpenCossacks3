"""Attribute verified Delphi literal payloads to the mixed-image build."""
from hashlib import sha256
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path

MODULE='delphi-synedit-glscene-ansi-operands-20261124'
REPORT=f'decomp/experiments/{MODULE}/proof.json'
ROOT=Path(__file__).resolve().parents[3]


def codec(name):
    spec=spec_from_file_location(name,ROOT/f'decomp/toolchain/c3/{name}.py')
    module=module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def digest(data):
    return sha256(data).hexdigest()


def prior_manifest(read, manifest):
    proof=json.loads(read(REPORT))
    result=[]
    fields={'source_typed_fields':'source_typed_proof','source_operand_fields':'source_operand_proof'}
    for chunk in manifest['chunks']:
        row=dict(chunk)
        for key,witness in fields.items():
            if chunk.get(witness)!=MODULE:
                continue
            assert chunk[key]==proof['groups'][chunk['source']][key]
            del row[key],row[witness]
        result.append(row)
    return dict(manifest,chunks=result)


def owners(read, manifest, blob):
    proof=json.loads(read(REPORT))
    assert proof['module']==MODULE and digest(blob)==proof['image_sha256']
    assert proof['substitution']['inverted_bytes']==proof['physical_bytes']==153
    for path,expected in proof['inputs'].items():
        assert digest(read(path))==expected,path
    strings=codec('operand_storage_fields')
    tagged={x['source']:x for x in manifest['chunks'] if MODULE in
            (x.get('source_typed_proof'),x.get('source_operand_proof'))}
    assert tagged.keys()==proof['groups'].keys()
    for source,fields in proof['groups'].items():
        for key,values in fields.items():
            assert tagged[source][key]==values
    output=[]
    for row in proof['objects']:
        f=row['field']
        chunk=tagged[row['chunk']]
        fields=dict(source_typed_fields=chunk.get('source_typed_fields',()),
                    source_operand_fields=chunk.get('source_operand_fields',()))
        assert any(f in fields[key] for key in proof['groups'][row['chunk']])
        data=strings.payload(f)
        off=chunk['file_offset']+f['offset']
        assert chunk['va']+f['offset']==row['va'] and off==row['file_offset']
        assert len(data)==f['size']==row['size'] and digest(data)==row['sha256']
        assert data==blob[off:off+len(data)]
        output.append(dict(kind='source_owned_data',va=row['va'],file_offset=off,size=len(data),
                           symbol=row['symbol'],source=row['source'],route='mixed build',evidence=REPORT))
    intervals=sorted((r['file_offset'],r['file_offset']+r['size']) for r in output)
    assert all(a[1]<=b[0] for a,b in zip(intervals,intervals[1:]))
    assert len(output)==6 and sum(r['size'] for r in output)==proof['physical_bytes']
    return output
