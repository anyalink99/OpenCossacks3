"""Candidate preflight and durable negative cache. Neither grants source credit.

Callers serialize writes with their project/job lock. Only deterministic body
proof/preflight failures are cached, never compiler/process/infrastructure errors.
"""
import json
import os
from pathlib import Path

import capstone

from address_link import LinkFailure, decode, image_bytes, sha


def implementation_fingerprint():
    root = Path(__file__).parent
    return {**{name: sha((root/name).read_bytes()) for name in (
        'recovery_gate.py', 'recovery_seh.py', 'seh_supplement.py', 'delphi_abi.py', 'graph_link.py', 'address_link.py',
        'fixed_image.py', 'library_batch.py', 'primitive_recovery.py')},
        'capstone': capstone.__version__,
        'runtime_catalog':sha((root.parents[1]/'reference/library_matches.json').read_bytes())}


def compiler_context(project, settings):
    """Validate real dependencies even when all candidates hit the cache."""
    from fixed_image import inside
    rows = [{'path':settings['compiler'], 'sha256':settings['compiler_sha256']}]
    rows += settings.get('libraries', []) + settings.get('compiler_support', [])
    for row in rows:
        p = Path(row['path'])
        p = p if p.is_absolute() else inside(project, row['path'])
        if sha(p.read_bytes()) != row['sha256']:
            raise ValueError('Recovery dependency changed: '+str(p))
    return {'dependencies':rows, 'library_directory':settings['library_directory'],
            'implementation':implementation_fingerprint()}


def candidate_key(pe, index, va, source, context, dependencies=()):
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    owned = [{**c, 'sha256':sha(image_bytes(pe,c['start'],c['end']-c['start']))} for c in chunks]
    return sha(json.dumps({'va':va, 'owned':owned, 'source':source,
                           'dependencies':dependencies, 'context':context},sort_keys=True).encode())


class FailureCache:
    def __init__(self, path):
        self.path = Path(path)
        data = json.loads(self.path.read_text(encoding='utf-8')) if self.path.exists() else {}
        self.rows = data.get('rows', {}) if data.get('schema') == 1 else {}

    def get(self, key, retry=False):
        return None if retry else self.rows.get(key)

    def put(self, key, row):
        if row.get('status') not in ('blocked', 'rejected') or not row.get('reason'):
            raise ValueError('Only explicit deterministic negative results belong in the cache')
        self.rows[key] = {k:row[k] for k in ('name','va','status','reason','detail','stage') if k in row}
        self.save()

    def discard(self, key):
        if key in self.rows:
            del self.rows[key]
            self.save()

    def save(self):
        self.path.parent.mkdir(parents=True,exist_ok=True)
        temporary = self.path.with_suffix('.tmp')
        temporary.write_text(json.dumps({'schema':1,'rows':self.rows},indent=2)+'\n',encoding='utf-8')
        os.replace(temporary,self.path)


def preflight(pe, index, va):
    """Own native boundaries independently; classify the recovery backend only."""
    from graph_link import bounded_body
    chunks = index['ranges'].get(str(va), {}).get('chunks', [])
    result = {'va':va, 'stage':'native_preflight', 'claim':'Capability gate only; not a body or ABI proof'}
    try:
        if len(chunks)!=1 or chunks[0]['start']!=va or chunks[0]['end']<=va:
            raise LinkFailure('not_one_contiguous_entry_span')
        from recovery_seh import native_finally_handlers
        code, fields = bounded_body(pe,va,chunks[0]['end'],profile='recovery',finally_handlers=native_finally_handlers(pe))
        if len(code)!=chunks[0]['end']-va:
            raise LinkFailure('native_owned_span_has_unreachable_suffix')
        from delphi_abi import observations
        result.update(status='supported', native_sha256=sha(code), abi=observations(decode(code,va)),
                      address_fields_requiring_proof=[{'offset':f.offset,'target':f.target,'kind':f.kind} for f in fields if not f.relative])
    except LinkFailure as error:
        result.update(status='blocked',reason=error.reason,detail=str(error))
    return result


def main():
    """Run before asking a model for source; no proposal/compilation required."""
    import argparse
    from fixed_image import ROOT, TARGET, write_json
    from address_link import load_pe
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--selection',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    selection=json.loads(args.selection.read_text(encoding='utf-8'))
    data=(ROOT/'game/cossacks.exe').read_bytes()
    index_path=ROOT/'reference/native_ranges.json'
    index=json.loads(index_path.read_text(encoding='utf-8'))
    if sha(data)!=TARGET or index['snapshot']['sha256']!=TARGET:
        raise ValueError('Preflight target/index mismatch')
    pe=load_pe(data)
    rows=[{**preflight(pe,index,r['va']),'name':r.get('name','sub_%08X'%r['va'])} for r in selection['functions']]
    report={'schema':1,'binary_sha256':sha(data),'index_sha256':sha(index_path.read_bytes()),
            'selection_sha256':sha(args.selection.read_bytes()),'implementation':implementation_fingerprint(),
            'rows':rows,'supported':sum(r['status']=='supported' for r in rows),
            'claim':'Pre-generation capability classification; not recovered code or a semantic judgment'}
    write_json(args.output,report)
    print(json.dumps({'supported':report['supported'],'blocked':len(rows)-report['supported']}))


if __name__=='__main__':
    main()
