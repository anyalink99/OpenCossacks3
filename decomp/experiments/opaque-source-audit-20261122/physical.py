"""Physical inventory adapter for verified Pascal literals, RTTI, tables and imports."""
import hashlib
import json
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
# Use a file-qualified import; other experiment adapters also expose storage.py.
import importlib.util
spec=importlib.util.spec_from_file_location('_opaque_audit_storage',HERE/'storage.py')
storage=importlib.util.module_from_spec(spec);spec.loader.exec_module(storage)
BASE='decomp/experiments/opaque-source-audit-20261122/'
REC='decomp/recovered/'

def sha(b):return hashlib.sha256(b).hexdigest()

def owners(read,manifest,blob):
    proof=json.loads(read(BASE+'proof.json'))
    if sha(blob)!=proof['image_sha256']:raise ValueError('Wrong physical image')
    for path,digest in proof['inputs'].items():
        if sha(read(path))!=digest:raise ValueError('Changed ownership input: '+path)
    for path in ['verify.py','storage.py','tables.py','delphi_names.py','literals.py','rtti_names.py','imports.py']:
        read(BASE+path)
    chunks={c['source']:c for c in manifest['chunks']}
    result=[];fields={};groups={}
    end=0
    for row in proof['rows']:
        src=row['producer'];chunk=chunks[src]
        a=row['offset'];b=a+row['size'];raw=storage.payload(row)
        if not end<=a<b or blob[a:b]!=raw or sha(raw)!=row['sha256'] or row['va']!=chunk['va']+a-chunk['file_offset']:
            raise ValueError('Wrong source-data destination at '+hex(a))
        end=b
        if row['kind'] in ('pascal_ansistring','rtti_shortstring'):
            fields.setdefault(src,[]).append(storage.string_field(row,chunk))
        else:groups.setdefault(src,[]).append(row)
        result.append(dict(kind='source_owned_data',va=row['va'],size=len(raw),file_offset=a,
                           symbol=row.get('symbol') or row['text'],source=row['source'],route='mixed build',
                           evidence=BASE+'proof.json'))
    for src,values in fields.items():
        if chunks[src].get('source_strings')!=values:raise ValueError('Manifest string producer changed: '+src)
    for src,rows in groups.items():
        c=chunks[src];data=storage.asm_source(c['va'],c['file_offset'],c['size'],rows)
        if read(REC+src)!=data or sha(data)!=c['source_sha256']:raise ValueError('Different generated assembly')
    if sum(r['size'] for r in result)!=proof['physical_bytes']:raise ValueError('Wrong accounting')
    return result
