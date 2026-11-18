"""Inspect repeated VCL142 branch refusals against a saved carrier, without installing candidates."""
import argparse
from collections import Counter, defaultdict
import json
from pathlib import Path
import re
import sys

import retry
import run as shared
from call_bindings import import_thunks, requests, resolve

sys.path.insert(0,str(shared.HERE.parent/'precompile-ranking-20261118'))
from lookup_refusal import read_blobs

PARENT = '67fc99fc4beed0561424bdad353080e63906428d'
ARCHIVE_COMMIT = '876a070f8b1728c324e287e2859739b9cac80888'
ARCHIVE = 'decomp/experiments/official-vcl-142/excluded.json'


def study(directory,receipt_hash):
    receipt=shared.read(retry.checked_file(directory/'run.json',receipt_hash))
    spec=shared.read(shared.RECIPE)
    oracles=shared.check_pins(spec)
    ledger=json.loads(read_blobs(PARENT,['recovery/accepted.json'],False)['recovery/accepted.json'])
    shared.require(ledger['binary_sha256']==receipt['pins']['binary_sha256'],'Native image differs')
    archive=json.loads(read_blobs(ARCHIVE_COMMIT,[ARCHIVE],False)[ARCHIVE])
    families=defaultdict(list)
    for row in archive:
        match=re.fullmatch(r'unresolved_address_identity: ([0-9a-f]+) -> ([0-9a-f]+) \(relative_branch\)',row['error'])
        if match:
            families[tuple(int(s,16) for s in match.groups())].append(row)
    competing=defaultdict(set)
    for ca,va in families:
        competing[ca].add(va)
    families={k:rows for k,rows in families.items() if len({r['symbol'] for r in rows})>1}
    targets={va for _,va in families}
    paths=sorted({p for r in ledger['functions'] if r['va'] in targets for p in r['proof_sources']
                  if p.startswith('decomp/experiments/') and p.endswith('/proof.json')})
    reports={p:json.loads(raw) for p,raw in read_blobs(PARENT,paths,False).items()}
    def guard(event,_):
        if event in ('subprocess.Popen','os.system','os.spawn','os.posix_spawn'):
            raise RuntimeError('Child process forbidden during VCL audit')
    sys.addaudithook(guard)
    ctx,final_check,_=retry.source_context(directory,receipt,receipt_hash,spec,oracles,{})
    from address_link import address_fields, decode, image_bytes
    from evidence import v
    map_names=defaultdict(set)
    for entry in ctx.entries:
        if entry['segment']==1:
            map_names[entry['symbol']].add(entry['address'])
    def decoded(pe,at,size):
        instructions=decode(image_bytes(pe,at,size),at)
        opcode={i.address-at+i.imm_offset:i.mnemonic for i in instructions if i.imm_size}
        return {(f.offset,f.width,f.target):opcode[f.offset] for f in address_fields(instructions,at,pe)
                if f.kind=='relative_branch'}
    consumers=defaultdict(set)
    incompatible=[]
    for pair,rows in families.items():
        ca,va=pair
        for r in rows:
            hits=r['hits']
            reason=None
            if len(hits)!=1 or map_names[r['symbol']]!={r['compiled_va']}:
                reason='ambiguous caller'
            else:
                hit,=hits
                def sites(refs,target):
                    return {(s['offset'],s['operand_width']) for s in refs
                            if s['target']==target and s['kind'] in ('direct_call','direct_jump','relative_branch')}
                offsets=sites(r['refs'],ca)
                if not offsets or offsets!=sites(hit.get('refs',[]),va):
                    reason='unmatched archived operand'
                else:
                    try:
                        left=decoded(ctx.built,r['compiled_va'],r['size'])
                        right=decoded(ctx.native,hit['va'],r['size'])
                        if any((off,w,ca) not in left or left[off,w,ca]!=right.get((off,w,va)) for off,w in offsets):
                            reason='operand differs on saved images'
                    except ValueError:
                        reason='incomplete decode'
            if reason:
                incompatible.append(dict(compiled=ca,native=va,caller=r['symbol'],reason=reason))
            else:
                consumers[pair].add(r['symbol'])
    # An unverified competing archived target cannot license the same compiled address.
    native=lambda va,size:image_bytes(ctx.native,va,size)
    imports=import_thunks(ctx.built),import_thunks(ctx.native)
    bounds={}
    def callee(at,row,base):
        if row.get('profile')!='ordinary':
            return False
        unit=row['symbol'].split('.')[0]
        if unit not in bounds:
            map_path=next(p for p in receipt['artifacts'] if p.endswith('.map'))
            bounds[unit]=v.code_symbols((directory/map_path).read_text(),ctx.built,unit,allow_methods=True)
        upper=bounds[unit].get(at)
        va=row['va']
        chunks=ctx.index['ranges'].get(str(va),{}).get('chunks',[])
        if not upper or len(chunks)!=1 or chunks[0]['start']!=va:
            return False
        try:
            code,_=v.s.managed.bounded(ctx.built,at,upper['upper_bound'],0)
            raw,_=v.s.managed.bounded(ctx.native,va,chunks[0]['end'],0)
            if raw.hex()!=row['native'] or len(code)!=len(raw):
                return False
            # Import witnesses may close a dependency of this accepted callee.
            needs=requests({row['symbol']:(at,code,va,raw)},ctx.built,ctx.native)
            extra,_=resolve(needs,ctx.entries,base,ledger,{}, {},native,lambda *_:False,imports=imports)
            patches=v.prove_body(code,at,ctx.built,raw,va,ctx.native,{**base,**extra})
            proof=dict(compiled_va=at,native_va=va,size=len(raw),compiled_sha256=v.sha(code),patches=patches,
                       instruction_sizes=[i.size for i in v.decode(code,at)])
            return v.replay_link(code,at,ctx.built,va,proof)==raw
        except (ValueError,AssertionError):
            return False
    _,decisions=resolve(consumers,ctx.entries,{},ledger,reports,{},native,callee,imports=imports)
    for row in decisions:
        if len(competing[row['compiled']])>1:
            row['status']='conflict'
    final_check()
    retry.checked_file(directory/'run.json',receipt_hash)
    shared.check_pins(spec)
    return dict(archive=ARCHIVE,archive_commit=ARCHIVE_COMMIT,evidence_cutoff=PARENT,
                carrier_receipt=receipt_hash,artifact_sha256=receipt['artifacts'],historical_groups=len(families),
                decoded_groups=len(decisions),status_counts=dict(Counter(d['status'] for d in decisions)),
                consumers_by_status=dict(Counter(d['status'] for d in decisions for _ in d['consumers'])),
                incompatible=incompatible,pairs=decisions,compiler_launches=0,source_credit=0,
                historical_runs_avoided=None,run_evidence='No per-refusal DCC launch ledger in excluded.json')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('run_id')
    p.add_argument('--receipt',required=True)
    p.add_argument('--output',type=Path)
    a=p.parse_args()
    shared.require(re.fullmatch('[0-9a-f]{32}',a.run_id) and re.fullmatch('[0-9a-f]{64}',a.receipt),'Invalid receipt or run ID')
    result=study(shared.ROOT/'.local/shared-batch-proof'/a.run_id,a.receipt)
    if a.output:
        a.output.write_bytes((json.dumps(result,indent=2)+'\n').encode())
    print(json.dumps(result['status_counts']))
