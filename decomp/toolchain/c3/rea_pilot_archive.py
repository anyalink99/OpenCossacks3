"""Archive the completed two-arm REA experiment without changing proof rules."""
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import shutil

import rea_pilot

P=rea_pilot.PUBLIC
L=rea_pilot.pilot.PILOT

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def write(path,value):
    path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(value,indent=2)+'\n',encoding='utf-8')

def digest(blob):
    return hashlib.sha256(blob).hexdigest()

def main():
    frozen,native,manifest=rea_pilot.pilot.selection()
    budget=read(P/'treatment-budget.json')
    assert budget['elapsed_seconds']<=budget['budget_seconds']
    for name,sha in budget['submission_sha256'].items():
        assert digest((P/name).read_bytes())==sha
    rounds=['baseline-recheck','control-round1','control-round2','rea-round1',
            'rea-round2','rea-round2-fixed','validation-positive',
            'validation-negative-bytes','validation-negative-binding']
    reports={}
    for name in rounds:
        directory=L/name
        if (directory/'report.json').exists():
            reports[name]=read(directory/'report.json')
            assert reports[name]['pins']==frozen['pins']
            shutil.copyfile(directory/'report.json',P/(name+'-report.json'))
        write(P/(name+'-compiler.json'),{'round':name,
            'compiler_log':(directory/'build/compiler.log').read_text(errors='replace'),
            'build_succeeded':(directory/'report.json').exists()})
    assert reports['baseline-recheck']['accepted']==0
    assert reports['validation-positive']['accepted']==3
    assert reports['validation-negative-bytes']['accepted']==0
    assert reports['validation-negative-binding']['accepted']==0
    assert 'rea-round2' not in reports  # Preserve the unsuccessful compile attempt.

    control=read(P/'control-summary.json')
    for name,sha in control['submission_sha256'].items():
        assert digest((P/(name+'-submissions.json')).read_bytes())==sha
    arm_rounds={'control':['control-round1','control-round2'],
                'rea':['rea-round1','rea-round2-fixed']}
    arms={}
    for arm,names in arm_rounds.items():
        accepted={r['name']:r for name in names for r in reports[name]['rows']
                  if r['status'].endswith('_exact')}
        arms[arm]={'accepted':len(accepted),
            'accepted_bytes':sum(r['native_size'] for r in accepted.values()),
            'accepted_names':sorted(accepted),
            'accepted_by_round':{name:reports[name]['accepted'] for name in names},
            'compile_verify_seconds_successful_builds':sum(reports[n]['compile_verify_seconds'] for n in names)}
    assert arms['control']['accepted']==control['accepted']==2
    assert arms['rea']['accepted']==2
    proposals=read(P/'accepted-submissions.json')
    proofs={r['name']:r for r in reports['validation-positive']['rows']}
    assert {r['name'] for r in proposals}==set(proofs)
    accepted_records=[]
    for proposal in proposals:
        name=proposal['name']; source=proposal['source'].encode('utf-8')
        dest=P/'accepted-pascal'/(name+'.pas')
        dest.parent.mkdir(exist_ok=True)
        dest.write_bytes(source)
        accepted_records.append({'name':name,'source':str(dest.relative_to(P)),
            'source_sha256':digest(source),'dependencies':proposal['dependencies'],
            'proof':proofs[name],
            'arms':[a for a in arms if name in arms[a]['accepted_names']],
            'original_prototype_established':False,'callees_recovered':False})
    write(P/'accepted.json',accepted_records)

    bundle_bytes=(L/'evidence-bundle.json').read_bytes()
    bundle= json.loads(bundle_bytes)
    packed=gzip.compress(bundle_bytes,mtime=0)
    (P/'evidence-bundle.json.gz').write_bytes(packed)
    assert gzip.decompress(packed)==bundle_bytes
    records={r['evidence_id']:r for r in bundle['records']}
    assert len(records)==len(bundle['records'])
    references=set()
    def collect_references(value):
        if isinstance(value,dict):
            for key,item in value.items():
                if key=='evidence_id' and isinstance(item,str):references.add(item)
                else:collect_references(item)
        elif isinstance(value,list):
            for item in value:collect_references(item)
    collect_references(bundle['records'])
    missing=sorted(references-set(records))
    # Record upstream export gaps honestly; never synthesize missing evidence.
    audit={'canonical_records':len(records),'referenced_ids':len(references),
        'missing_referenced_ids':missing,'closed_under_evidence_id_references':not missing,
        'limitation':'Four internal trace seed dossier IDs are absent from the REA export. '
            'Separate analyze_function records for the same four addresses are archived, '
            'but they have different IDs and are not substituted for missing records.'}
    write(P/'evidence-audit.json',audit)
    requests=[]
    for file in sorted((L/'mcp').glob('*.json')):
        record=read(file); request=record['request']; result=record['response'].get('result',{})
        method=request['params'].get('name',request['method'])
        item={'file':file.name,'tool':method,'seconds':record['seconds'],
            'tool_error':result.get('isError',False),
            'arguments':request['params'].get('arguments',{})}
        evidence=result.get('structuredContent',{})
        if 'evidence_id' in evidence:
            eid=evidence['evidence_id']; assert eid in records
            assert evidence==records[eid]
            item['evidence_id']=eid
            normalized=evidence['normalized_result']
            view={'canonical_evidence_id':eid,'canonical_record':'evidence-bundle.json.gz',
                'view_is_not_canonical_evidence':True,'operation':evidence['operation']}
            if method=='analyze_function':
                view['normalized_excerpt']={k:normalized[k] for k in ['procedure',
                    'pseudocode','assembly','callers','callees','native_api','limitations']}
                flow=normalized['native_value_flow']
                view['value_flow_counts']={k:len(flow.get(k,[])) for k in ['operations','def_use','parameters','parameter_uses']}
                view['value_flow_limits']={k:flow.get(k) for k in ['truncated','limitations','omitted_operations_lower_bound']}
                (P/'evidence'/(file.stem+'.c')).write_text(normalized['pseudocode'].replace('\r\r','\n'),encoding='utf-8')
            elif method=='trace_native_values':
                view['normalized_excerpt']={k:normalized[k] for k in ['seed','target_sha256',
                    'procedures','unknowns','total_nodes','total_edges','decompilations',
                    'truncated','next_offset','limitations']}
                item['trace']={k:normalized[k] for k in ['total_nodes','total_edges','decompilations','truncated']}
                item['unknowns']=len(normalized['unknowns'])
            else:
                view['normalized_excerpt']=normalized
            if method=='read_bytes':
                va=int(normalized['address'],16)
                row=next(r for r in frozen['functions'] if r['va']==va)
                item['bytes_match_frozen']=digest(bytes.fromhex(normalized['bytes_hex']))==row['native_sha256']
                assert item['bytes_match_frozen']
            write(P/'evidence'/file.name,view)
        elif result.get('isError'):
            write(P/'evidence'/file.name,result)
        else:
            write(P/'session'/file.name,record)
        requests.append(item)
    write(P/'rea-requests.json',requests)
    commands=[read(f) for f in sorted((L/'commands').glob('*.json'))]
    write(P/'mcp-commands.json',commands)
    used={c['name'] for c in commands}
    catalog=read(L/'mcp/catalog.json')['response']['result']['tools']
    write(P/'mcp-schemas.json',[t for t in catalog if t['name'] in used])
    shutil.copyfile(L/'tool/package.json',P/'rea-package.json')
    shutil.copyfile(L/'tool/package-lock.json',P/'rea-package-lock.json')
    by_operation=Counter(c['name'] for c in commands)
    tool_calls=[r for r in requests if r['tool'] in used]
    assert len(tool_calls)==len(commands)==34
    assert sum(r['tool_error'] for r in tool_calls)==2
    assert sum(r.get('bytes_match_frozen',False) for r in requests)==10
    traces=[r for r in requests if 'trace' in r]
    assert len(traces)==4 and all(r['trace']['truncated'] for r in traces)
    previous=read(rea_pilot.PREVIOUS/'summary.json')
    old_accepted={r['name'] for r in previous['rows'] if r['accepted']}
    assert not old_accepted.intersection(proofs)
    rows=[]
    for row in frozen['functions']:
        name=row['name'];rows.append({'name':name,'native_bytes':row['declared_bytes'],
            'group':row['group'],'baseline':False,
            'control':name in arms['control']['accepted_names'],
            'rea':name in arms['rea']['accepted_names'],
            'rea_last_reason':next(r for r in reports['rea-round2-fixed']['rows'] if r['name']==name).get('reason')})
    summary={'schema':1,'pins':frozen['pins'],'count':10,
        'native_bytes':sum(r['declared_bytes'] for r in frozen['functions']),
        'baseline_accepted':0,'arms':arms,'rows':rows,
        'union_accepted':len(proofs),'union_bytes':sum(r['native_size'] for r in proofs.values()),
        'shared_accepted':sorted(set(arms['control']['accepted_names'])&set(arms['rea']['accepted_names'])),
        'treatment_refinement_seconds':budget['elapsed_seconds'],
        'cold_first_dossier_seconds':read(L/'mcp/003-first-dossier.json')['seconds'],
        'timing_caveats':['Treatment timer starts after evidence collection and initial preview, excluding installation/import.',
            control['timing_caveat'],'Root learned control aggregate counts before completing treatment; control ideas and sources were not inspected until all treatment submissions were frozen.',
            'One run per arm, different root/child histories, no randomization or token accounting: no causal speedup estimate.'],
        'mcp':{'tool_calls':len(tool_calls),'by_operation':dict(by_operation),
            'tool_errors':2,'target_dossiers_available':9,'target_dossiers_requested':10,
            'bytes_matched':10,'traces_available':4,'traces_requested':5,
            'trace_unknowns':sum(r['unknowns'] for r in traces),
            'all_traces_truncated':True,'closed_cleanly':read(L/'mcp/034-close.json')['response']['result'].get('isError',False)==False},
        'canonical_bundle':{'file':'evidence-bundle.json.gz','records':len(records),
            'uncompressed_bytes':len(bundle_bytes),'uncompressed_sha256':digest(bundle_bytes),
            'compressed_bytes':len(packed),'compressed_sha256':digest(packed),
            'missing_referenced_ids':missing,'closed_under_evidence_id_references':not missing},
        'validation':{'positive':3,'negative_rejected':3,'unchanged_proof_rules':True},
        'medium_sample_candidate_pool_after_both_arms':len(old_accepted|set(proofs)),
        'claim':'Complete native body matches after proven address binding only; original types/prototypes and called dependencies are not established. Production recovered project is not changed.',
        'conclusion':'REA provides useful packaged context, but this run does not demonstrate a recovery speedup over prior RPC context plus compiler feedback.'}
    write(P/'summary.json',summary)
    write(P/'artifact-hashes.json',{str(f.relative_to(P)).replace('\\','/'):digest(f.read_bytes())
        for f in sorted(P.rglob('*')) if f.is_file() and f.name!='artifact-hashes.json'})
    print(json.dumps({k:summary[k] for k in ['arms','union_accepted','union_bytes','mcp','canonical_bundle']},indent=2))

if __name__=='__main__':main()
