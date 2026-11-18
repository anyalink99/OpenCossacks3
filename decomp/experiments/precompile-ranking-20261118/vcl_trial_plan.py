"""Plan the first binding check for a locked set of VCL142 refusals at a historical cutoff."""
from collections import defaultdict
import json

from dependencies import Evidence, Snapshot, aligned_refs, decision
from lookup_refusal import lookup
from vcl_trial_cohort import MANIFEST, START


def choose_storage(plan):
    kept = plan.get('remaining',[])
    hints = (plan.get('call_hint') or {}).get('source_names',[])
    linked = [n for n in kept if n.casefold() in {h.casefold() for h in hints}]
    if len(linked)==1:
        return linked[0], 'source and decoded API operand'
    if len(kept)==1 and plan.get('instructions'):
        return kept[0], 'single remaining declaration'
    return None, 'trace storage'


def predict(cohort):
    snap = Snapshot(decision('click'))
    if (snap.head,snap.archive_digest)!=(START,cohort['archive_sha256']):
        raise ValueError('Refusal archive or decision point changed')
    evidence = Evidence(snap)
    result = []
    for case in cohort['rows']:
        row = snap.rows[case['row']]
        hit, = row['hits']
        if (row['symbol'],hit['va'],row['size'])!=(case['symbol'],case['va'],case['size']):
            raise ValueError('Selected archive row differs')
        ca,va = case['compiled'],case['native']
        sites = [dict(offset=offset,width=a['operand_width'],kind=a['kind'])
                 for offset,a,b,gap in aligned_refs(row['refs'],hit.get('refs',[]))
                 if gap is None and (a['target'],b['target'])==(ca,va)]
        card = lookup('click',row['symbol'],instructions=case['kind']=='image_memory')
        if card['head']!=START or card['binary']!=cohort['binary'] or card['native_entry_proofs']:
            raise ValueError('Unexpected decision context')
        item = dict(row=case['row'],symbol=row['symbol'],va=hit['va'],size=row['size'],kind=case['kind'],
                    compiled=ca,native=va,sites=sites,source_status=card['source']['status'])
        if not sites:
            item.update(name=None,basis='unmatched operands',first_check='Resolve compiled/native operand alignment')
        elif case['kind']=='image_memory':
            trial = card['instruction_trial']
            name,basis = choose_storage(trial)
            item.update(name=name,basis=basis,first_check=trial.get('next_trial',card['next_action']),
                        before=trial.get('before',[]),remaining=trial.get('remaining',[]),
                        excluded=trial.get('excluded',[]),accesses=trial.get('instructions',[]),
                        call_hint=trial.get('call_hint'))
        else:
            names = sorted(evidence.idr[va] | {n for n,_ in evidence.calls[va]})
            owner = evidence.owners.get(va,{})
            name = names[0] if len(names)==1 else None
            basis = 'prior callee receipt' if owner else 'recorded boundary' if evidence.calls[va] else 'IDR candidate'
            item.update(name=name,basis=basis if name else 'trace branch',native_names=names,
                        prior_receipts=owner.get('proof_sources',[]),
                        first_check=(f'Check {name} in the compiled MAP against the native callee at {va:#x}'
                                     if name else f'Decode target {va:#x} and resolve the entry or jump stub against MAP {ca:#x}'))
        evidence.inputs.update(card['inputs'])
        result.append(item)

    groups = defaultdict(list)
    for item in result:
        groups[item['kind'],item['compiled'],item['native']].append(item)
    for (kind,ca,va),members in groups.items():
        if kind!='image_memory' or len(members)<2:
            continue
        # Share only a single consistent decoded-API lead. A separate consumer's
        # declaration omissions do not rule out the independently named cell.
        strong = [m for m in members if m['basis']=='source and decoded API operand']
        names = {m['name'] for m in strong}
        if len(names)!=1 or any(m['name'] and m['name'] not in names for m in members):
            continue
        witness = strong[0]
        for m in members:
            if m is witness or not m['sites']:
                continue
            m.update(name=witness['name'],basis='shared decoded API operand',witness=witness['symbol'],
                     first_check=f"Check the {witness['name']} MAP cell at {ca:#x} against {va:#x} using {witness['symbol']}, then verify this consumer's access")
    return dict(cutoff=START,inputs=dict(sorted(evidence.inputs.items())),cases=result)


if __name__=='__main__':
    print(json.dumps(predict(json.loads(MANIFEST.read_bytes())),indent=2))
