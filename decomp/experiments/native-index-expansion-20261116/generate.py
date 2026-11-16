"""Generate the versioned discovery index from the frozen audit evidence."""
import argparse, hashlib, json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
AUDIT = 'decomp/experiments/native-index-audit-20261116/'
INPUTS = ['recovery/accepted.json', 'decomp/reference/native_ranges.json', AUDIT+'entries/entries.json', AUDIT+'boundaries/report.json', AUDIT+'boundaries/index-extension-proposal.json']
OUTPUT = ROOT / 'decomp/reference/native_index_v2.json'
COMPLETION = 'decomp/experiments/native-index-completion-20261116/'
EXTRA_INPUTS = [COMPLETION+'entries/report.json', COMPLETION+'regions/report.json']
def digest(p): return hashlib.sha256((ROOT/p).read_bytes()).hexdigest()
def read(p): return json.loads((ROOT/p).read_text(encoding='utf-8'))
def generate():
    ledger, frozen, observations, report, proposal = map(read, INPUTS)
    ledger_hash=digest(INPUTS[0]); index_hash=digest(INPUTS[1])
    for hashes in (observations['summary']['inputs_sha256'], report['input_sha256'], proposal['input_sha256']):
        if hashes['ledger'] != ledger_hash or hashes['index'] != index_hash:
            raise ValueError('Stale audit ledger or frozen index')
    if observations['summary']['binary_sha256'] != ledger['binary_sha256'] or report['input_sha256']['exe'] != ledger['binary_sha256'] or proposal['input_sha256']['exe'] != ledger['binary_sha256']:
        raise ValueError('Audit binary hash mismatch')
    rows = {}
    def row(va):
        return rows.setdefault(va, {'va':va, 'ownership_status':'unbounded_entry', 'ranges':[], 'range_evidence':[], 'candidate_ranges':[], 'names':[], 'evidence':{}})
    for va, info in frozen['ranges'].items():
        r=row(int(va)); r['ownership_status']='frozen_owner'; r['range_evidence']=[{'start':c['start'],'end':c['end'],'basis':'frozen_index'} for c in info['chunks']]
    outside = {e['root_va']:e for e in report['accepted_outside']['entries']}
    for entry in ledger['functions']:
        r=row(entry['va']); r['ownership_status']='accepted_owner'
        r['range_evidence'] += [{'start':a,'end':b,'basis':'accepted_proof'} for a,b in entry['ranges']]
        r['evidence']['accepted']={'proof_sources':entry['proof_sources']}
        if entry['va'] in outside:
            e=outside[entry['va']]; r['evidence']['accepted'].update(kind=e['kind'], outside_all_index_ranges=e['outside_all_index_ranges'], other_index_owner_overlaps=e['other_index_owner_overlaps'])
    for obs in observations['records']:
        va=obs['address']; classification=obs['classification']
        if va not in rows and classification != 'mapped_executable_unindexed_candidate': continue
        r=row(va)
        if obs.get('name') and obs['name'] not in r['names']: r['names'].append(obs['name'])
        ev=r['evidence'].setdefault('observations',{'record_ids':[], 'classifications':[]})
        if r['ownership_status'] != 'frozen_owner': ev['record_ids'].append(obs['record_id'])
        if classification not in ev['classifications']: ev['classifications'].append(classification)
    for c in report['candidates']:
        r=row(c['root_va']); cfg=c.get('candidate_cfg') or {}; candidate=cfg.get('range')
        r['evidence']['boundary']={'status':c['status'],'reason':c['reason'],'pool':c['pool']}
        if r['ownership_status']=='unbounded_entry': r['ownership_status']=c['status']
        if candidate and c['status'] in ('proposed_vmt_cfg_owner','conditional_vmt_cfg_candidate'): r['candidate_ranges'].append(candidate)
        for name in c.get('idr_names',[]):
            if name not in r['names']: r['names'].append(name)
    completion, regions = map(read, EXTRA_INPUTS)
    inputs={p:digest(p) for p in INPUTS+EXTRA_INPUTS}
    for report_part in (completion,regions):
        for path, expected in report_part['input_sha256'].items():
            if digest(path)!=expected: raise ValueError('Stale completion evidence: '+path)
            inputs[path]=expected
    for update in completion['entries']:
        r=rows[update['va']]
        if r['range_evidence'] or r['ownership_status']!='unbounded_entry':
            raise ValueError('Completion would replace an existing owner or boundary audit')
        r['ownership_status']=update['status']
        r['candidate_ranges']=update['candidate_ranges']
        r['evidence']['completion']={'report':EXTRA_INPUTS[0],'status':update['status'],'reason':update['reason']}
        for a,b in r['candidate_ranges']:
            if not a<=r['va']<b: raise ValueError('Candidate extent excludes its entry')
    for r in rows.values():
        r['names'].sort()
        merged=[]
        for e in sorted(r['range_evidence'], key=lambda x:(x['start'],x['end'])):
            if merged and e['start'] <= merged[-1]['end']:
                merged[-1]['end']=max(merged[-1]['end'],e['end'])
            else: merged.append({'start':e['start'],'end':e['end']})
        r['ranges']=merged
        assert all(any(m['start']<=e['start'] and e['end']<=m['end'] for m in merged) for e in r['range_evidence'])
        assert all(a['end']<b['start'] for a,b in zip(merged,merged[1:]))
        if r['candidate_ranges']:
            assert not r['ranges'], 'Candidate has established ranges'
    assert sum('mapped_executable_unindexed_candidate' in r['evidence'].get('observations',{}).get('classifications',[]) for r in rows.values()) == 4943
    assert {k:sum(c['status']==k for c in report['candidates']) for k in report['candidate_status_counts']} == report['candidate_status_counts']
    assert len(report['accepted_outside']['entries'])==638 and report['accepted_outside']['outside_bytes']==18240
    assert len(report['candidates'])==1990 and len(proposal['new_native_candidates'])==1149
    assert len({o['address'] for o in observations['records'] if o['classification']=='mapped_executable_unindexed_candidate'})==4943
    return {'schema':2, 'range_convention':'half-open [start,end)', 'input_sha256':inputs,
            'completion_summary':completion['summary'],
            'region_inventory':{'report':EXTRA_INPUTS[1],'summary':regions['summary']},
            'rows':[rows[k] for k in sorted(rows)]}
def main():
    p=argparse.ArgumentParser(); p.add_argument('--check',action='store_true'); args=p.parse_args()
    data=generate(); content=json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n'
    if args.check:
        if OUTPUT.read_bytes()!=content.encode('utf-8'): raise SystemExit('Index differs from generated evidence')
    else: OUTPUT.write_bytes(content.encode('utf-8'))
    print('rows',len(data['rows']),'bytes',len(content.encode('utf-8')))
if __name__=='__main__': main()
