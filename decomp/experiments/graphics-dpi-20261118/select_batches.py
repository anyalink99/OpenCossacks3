"""Rank free VCL refusal families by an observable API-result store, then shared use."""
import argparse
from bisect import bisect_left
from collections import defaultdict
from datetime import datetime, timezone
import json
from pathlib import Path
import subprocess
import sys

D = Path(__file__).resolve().parents[2]
ROOT = D.parent
sys.path.insert(0, str(ROOT/'tools'))
sys.path.insert(0, str(D/'experiments/forms-hints-20261118'))
from recovery_knowledge import BANK, LEDGER, REFUSAL, read
import storage_query as x


def git(*args):
    return subprocess.check_output(['git',*args], cwd=ROOT)


def merged(spans):
    result = []
    for lo,hi in sorted(spans):
        if not 0 <= lo < hi <= 2**32:
            raise ValueError('Invalid ownership interval')
        if result and result[-1][1] >= lo:
            result[-1][1] = max(result[-1][1],hi)
        else:
            result.append([lo,hi])
    return result


def store_witnesses(pe, at, size, address, imports):
    try:
        insns = x.old.decode(x.old.image_bytes(pe,at,size),at)
    except ValueError:
        return []
    result = []
    for call,store in zip(insns,insns[1:]):
        if call.bytes[:1]!=b'\xe8' or store.bytes!=b'\xa3'+address.to_bytes(4,'little'):
            continue
        if x.old.relocation_types(pe).get(store.address+1)!=3:
            continue
        thunk = call.operands[0].imm & 0xffffffff
        if x.old.relocation_types(pe).get(thunk+2)!=3:
            continue
        raw = x.old.image_bytes(pe,thunk,6)
        key = int.from_bytes(raw[2:],'little')
        if raw[:2]==b'\xff\x25' and key in imports:
            result.append(dict(owner_va=at,call_va=call.address,store_va=store.address,api=imports[key]))
    return result


def rank_families(bank, ledgers, claims):
    if any(l['binary_sha256']!=x.old.IMAGE or l['index_sha256']!=x.old.INDEX for l in ledgers) or bank['binary_sha256']!=x.old.IMAGE:
        raise ValueError('Incompatible ledger or bank')
    targets = [t for c in claims if c['status']=='active' for t in c['targets']]
    taken = {r['va'] for ledger in ledgers for r in ledger['functions']} | {t['va'] for t in targets}
    spans = merged([s for l in ledgers for r in l['functions'] for s in r['ranges']]+
                   [s for t in targets for s in t['ranges']])
    starts = [lo for lo,hi in spans]
    pe = x.old.load_pe(x.old.pinned(D/'game/cossacks.exe',x.old.IMAGE))
    imports = {i.address:d.dll.decode()+'.'+(i.name.decode() if i.name else str(i.ordinal))
               for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports}
    by_va = defaultdict(set)
    for spec in bank['refusals']:
        for i,r in enumerate(read(ROOT,spec['path'],spec['sha256'])):
            match = REFUSAL.fullmatch(r.get('error',''))
            if not match or match[3]!='image_memory' or len(r['hits'])!=1:
                continue
            hit, = r['hits']
            va,size = hit['va'],r['size']
            if not 0<=va<va+size<=2**32:
                raise ValueError('Invalid archived interval')
            j = bisect_left(starts,va+size)-1
            if va in taken or (j>=0 and spans[j][1]>va):
                continue
            target = int(match[2],16)
            if any(f.get('kind')=='image_memory' and f['target']==target for f in hit.get('refs',[])):
                by_va[va].add((target,r['symbol'],size,spec['path'],i))
    groups = defaultdict(list)
    for va,observations in by_va.items():
        identities = {(target,name,size) for target,name,size,path,i in observations}
        if len(identities)!=1:
            continue
        target,name,size = identities.pop()
        groups[target].append(dict(va=va,symbol=name,size=size,
            evidence=[f'{path}#/{i}' for _,_,_,path,i in sorted(observations)]))
    families = []
    for target,rows in groups.items():
        rows.sort(key=lambda r:r['va'])
        if any(a['va']+a['size']>b['va'] for a,b in zip(rows,rows[1:])):
            continue
        stores = [s for r in rows for s in store_witnesses(pe,r['va'],r['size'],target,imports)]
        families.append(dict(storage_va=target,section=x.mapped_storage(pe,target,1,1)['section'],
                             bodies=len(rows),bytes=sum(r['size'] for r in rows),candidates=rows,api_stores=stores))
    families.sort(key=lambda f:(not f['api_stores'],-f['bodies'],-f['bytes'],f['storage_va']))
    for rank,family in enumerate(families,1):
        family['rank'] = rank
    return families


def select():
    bank = read(ROOT,BANK)
    local_raw = (ROOT/LEDGER).read_bytes()
    main,coord = git('rev-parse','origin/main','origin/recovery-coordination').decode().split()
    ledgers = [json.loads(local_raw),json.loads(git('show',main+':'+LEDGER))]
    claims = json.loads(git('show',coord+':claims.json'))['claims']
    families = rank_families(bank, ledgers, claims)
    return dict(observed_at=datetime.now(timezone.utc).isoformat(),head=git('rev-parse','HEAD').decode().strip(),
                remote_main=main,coordination=coord,binary_sha256=x.old.IMAGE,local_ledger_sha256=x.old.sha(local_raw),
                refusal_archives=bank['refusals'],scope='single-hit archived image_memory refusals; cached remote refs '
                'after sync. Rank by adjacent imported API result store, then body count and bytes. '
                'Candidate sizes are provisional; selection makes no claim.', total_families=len(families), families=families)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--limit',type=int,default=10)
    parser.add_argument('--storage',type=lambda value:int(value,0))
    args = parser.parse_args()
    if args.limit<1:
        parser.error('limit must be positive')
    result = select()
    result['families']=[f for f in result['families'] if args.storage in (None,f['storage_va'])][:args.limit]
    print(json.dumps(result,indent=2))
