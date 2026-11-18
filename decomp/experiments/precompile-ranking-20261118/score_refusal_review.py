"""Grade the locked VCL142 sample after obtaining all predictions through the public CLI."""
from collections import Counter
import json
import subprocess
import sys
from tempfile import TemporaryDirectory
from pathlib import Path
from statistics import median
from time import perf_counter

from lookup_refusal import HERE, ROOT, LEDGER, read_blobs, sha
from refusal_holdout import HOLDOUT
from snapshot import checked, git


def observations(cohort, predictions):
    head = cohort['observation']
    ledger = json.loads(read_blobs(head,[LEDGER],False)[LEDGER])
    checked(ledger['binary_sha256']==cohort['binary'],'Outcome targets another native image')
    owners = {r['va']:r for r in ledger['functions']}
    paths = {p for r in cohort['rows'] for p in owners.get(r['va'],{}).get('proof_sources',[]) if p.endswith('/proof.json')}
    inputs = read_blobs(head,sorted(paths),False)
    reports = {p:json.loads(raw) for p,raw in inputs.items()}
    from address_link import image_bytes, load_pe
    image = (ROOT/'decomp/game/cossacks.exe').read_bytes()
    checked(sha(image)==cohort['binary'],'Native image differs')
    native = load_pe(image)
    rows = []
    for c in cohort['rows']:
        r = predictions[c['symbol']]
        item = dict(symbol=c['symbol'],va=c['va'],size=c['size'],old_name=c['old_prediction'],
                    new_name=r['prediction'],action=r['action'],target=c['native'],old_family_rank=c['old_family_rank'],
                    strict_route=r['strict_route'],witness=r['witness'],matched_offsets=r['diagnostic']['matched_offsets'])
        rows.append(item)
        if c['va'] not in owners:
            checked(not c['later_ledger'],'Missing outcome')
            item['outcome'] = 'open'
            continue
        path, = [p for p in owners[c['va']]['proof_sources'] if p in reports]
        proof = reports[path]
        f, = [f for f in proof['functions'] if f['va']==c['va']]
        checked(proof['pins']['binary_sha256']==cohort['binary'] and f['status']=='full_pascal_exact' and
                image_bytes(native,c['va'],f['size']).hex()==f['native'] and sha(bytes.fromhex(f['native']))==f['native_sha256'] and
                owners[c['va']]['ranges']==[[c['va'],c['va']+f['size']]],'Invalid outcome evidence')
        item.update(proof=path,accepted_symbol=f['symbol'])
        if (f['symbol'],f['size'])!=(c['symbol'],c['size']):
            item['outcome']='different body'
            continue
        patches = [p for p in f['patches'] if (p['kind'],p['compiled_target'],p['native_target'])==
                   (c['kind'],c['compiled'],c['native'])]
        checked(patches and sorted(p['offset'] for p in patches)==item['matched_offsets'],'Different refused operand')
        names = {n for n,v in proof.get('dynamic_dispatch',{}).items() if
                 (v['compiled']['target'],v['native']['target'])==(c['compiled'],c['native'])}
        names.update(n for n,v in proof.get('binding_evidence',{}).items() if
                     (v.get('compiled_va'),v.get('native_va'))==(c['compiled'],c['native']))
        if 'down_message' in proof:
            path = path.rsplit('/',1)[0]+'/verify.py'
            inputs.update(read_blobs(head,[path],False))
            if (proof['down_message']['compiled']['va']==c['compiled'] and proof['native_storage_query']['storage']['va']==c['native']
                    and b"mapped(entries, 'ComCtrls.DownMessage', 2) == ca" in inputs[path]):
                names.add('ComCtrls.DownMessage')
        item['proved_names'] = sorted(names)
        item['outcome'] = 'confirmed body'
        for key in ('old','new'):
            name = item[key+'_name']
            if name and '.' not in name:
                name = c['symbol'].partition('.')[0]+'.'+name
            item[key+'_first_check'] = ('ungraded' if len(names)!=1 else 'unnamed' if not name
                                        else 'correct' if {name}==names else 'wrong')
    return rows,{p:sha(raw) for p,raw in inputs.items()}


def journals(holdout):
    head = holdout['observation']
    paths = [p for p in git('ls-tree','-r','--name-only',head,'decomp/experiments').decode().splitlines()
             if p.endswith('/journal.jsonl')]
    inventory = []
    for p,raw in read_blobs(head,paths,False).items():
        events = [json.loads(line) for line in raw.splitlines()]
        names = [r['symbol'] for r in holdout['rows'] if r['symbol'].encode() in raw]
        inventory.append(dict(path=p,sha256=sha(raw),events=len(events),family=events[0].get('family'),mentions=names))
    checked(all(not j['mentions'] and j['family'] in ('Classes.TBasicAction','Classes.Actions') for j in inventory),
            'Review the relevant attempt journal before attributing compiler savings')
    return dict(tracked=inventory,confirmed_avoidable_launches=0,
                basis='No cited invocation and equivalent strict replay document an avoidable historical DCC run for these bodies')


def generate(holdout):
    symbols = [c['symbol'] for c in holdout['rows']]
    timings = []
    with TemporaryDirectory(dir=ROOT/'.local') as tmp:
        path = Path(tmp)/'symbols.txt'
        path.write_text('\n'.join(symbols),encoding='utf-8')
        command = [sys.executable,str(ROOT/'tools/recovery.py'),'review-refusals','--list',str(path),
                   '--snapshot','click','--replay']
        for i in range(3):
            start = perf_counter()
            result = json.loads(subprocess.check_output(command,cwd=ROOT))
            timings.append(round(perf_counter()-start,3))
            if i:
                checked(previous==result,'Whole-command result differs across runs')
            previous = result
    predictions = {r['symbol']:r for r in result['cases']}
    checked(set(predictions)==set(symbols) and not result['skipped'],'Selection changed')
    rows,inputs = observations(holdout,predictions)
    by_name = {r['symbol']:r for r in rows}
    orders = dict(bytes=holdout['by_bytes'],previous=holdout['by_previous'],review=list(predictions))
    scores = {}
    for name,order in orders.items():
        grades = [by_name[s] for s in order]
        positives = [i for i,r in enumerate(grades,1) if r['outcome']=='confirmed body']
        scores[name] = dict(confirmed_positions=positives,confirmed_in_first_ten=sum(p<=10 for p in positives),
                            observed_bytes_in_first_ten=sum(r['size'] for r in grades[:10] if r['outcome']=='confirmed body'))
    family_run = json.loads(subprocess.check_output([sys.executable,str(HERE/'dependency_rank.py'),'--snapshot','click',
                            '--order','carrier','--limit','10000','--json'],cwd=ROOT))
    comparable = []
    for f in family_run['families']:
        for b in f['bodies']:
            row = by_name.get(b['symbol'])
            if row and row['va']==b['va'] and row['old_family_rank'] is not None:
                checked(row['old_family_rank']==f['dependency_rank'],'Mismatched family comparison')
                comparable.append(dict(symbol=b['symbol'],previous=f['dependency_rank'],carrier=f['rank'],outcome=row['outcome']))
    return dict(cohort=sha(HOLDOUT.read_bytes().replace(b'\r\n',b'\n')),cutoff=holdout['cutoff'],
                observation=holdout['observation'],snapshot=result['snapshot'],families=result['families'],
                proof_inputs=inputs,orders=orders,scores=scores,checks=rows,
                first_checks={k:dict(Counter(r[k+'_first_check'] for r in rows if k+'_first_check' in r)) for k in ('old','new')},
                storage_family_comparison=comparable,eligible_storage_families=family_run['eligible'],
                target_queries=result['target_queries'],strict=result['strict'],journal_evidence=journals(holdout),command_seconds=timings,
                median_command_seconds=median(timings))


if __name__=='__main__':
    print(json.dumps(generate(json.loads(HOLDOUT.read_bytes())),indent=2))
