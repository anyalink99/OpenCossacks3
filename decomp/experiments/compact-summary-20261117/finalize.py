"""Export manually reviewed observations and verified local artifact receipts."""
import json
import statistics
import subprocess
import sys

import study as s

RATIONALE={
    'collection-01': 'Both decisions preserve deferred ownership, no intervals, the CFG overlap/gap blocker and source-candidate uncertainty. Both source locators are present among the packet candidates; choosing either for inspection is not asserting native equivalence.',
    'collection-02': 'Both decisions correctly reuse the 47-byte accepted SetIndex interval and locate fast-classes-103/proof.json and set170; neither treats ledger installation as a fresh manifest or runtime audit.',
    'collection-03': 'Both decisions correctly reuse the 33-byte accepted Changed interval and locate its proof/set170 despite no basename candidates; neither infers source absence.',
    'collection-04': 'Both decisions correctly reuse the 21-byte accepted GetIndex interval and locate its proof/set170; runtime/source-edit readiness remains unclaimed.',
}


def main():
    plan=s.read(s.LOCAL/'plan.json');reports=[];receipts={};facts=[]
    index=s.read(s.ROOT/'decomp/reference/native_index_v2.json')
    ledger=s.read(s.ROOT/'recovery/accepted.json')
    for case in plan['cases']:
        name=case['id'];packet_path=s.LOCAL/(name+'.json');packet=s.read(packet_path);row=packet['records'][0]
        raw=next(r for r in index['rows'] if r['va']==case['va'])
        assert raw==row['native']
        entries=[r for r in ledger['functions'] if r['va']==case['va']]
        assert len(entries)==len(row['local_acceptance']['entries'])
        facts.append(dict(case=name,va=case['va'],status=raw['ownership_status'],ranges=raw['ranges'],
            proposed=raw['candidate_ranges'],boundary=raw.get('evidence',{}).get('boundary'),
            accepted_entries=entries,rationale=RATIONALE[name],packet_sha256=s.c.digest(packet_path.read_bytes())))
        for variant in ('old','new'):
            journal=s.LOCAL/(name+'-'+variant+'.jsonl')
            assessment=dict(ratings={k:'correct' for k in ('action','ownership','locator')},
                rationale=RATIONALE[name],reviewer='same assistant; post-hoc self-review, not independent',
                evidence=[s.rel(packet_path),'decomp/reference/native_index_v2.json','recovery/accepted.json'])
            path=s.LOCAL/(name+'-'+variant+'-assessment.json')
            if path.exists():assert s.read(path)==assessment
            else:s.save(path,assessment)
            if not any(r['event']=='review' for r in s.obs.read(journal)):
                s.obs.main(['--journal',s.rel(journal),'review','--assessment',s.rel(path)])
            else:
                frozen=s.obs.report(journal,s.obs.read(journal))['assessment']
                assert all(frozen[k]==v for k,v in assessment.items())
            rows=s.obs.read(journal)
            for event in rows:
                if event['event']=='tool-end':
                    raw_log=(journal.parent/event['output_file']).read_bytes()
                    assert len(raw_log)==event['output_bytes'] and s.c.digest(raw_log)==event['output_sha256']
            reports.append(s.obs.report(journal,rows));receipts[name+'-'+variant]=rows
    summary={}
    for variant in ('old','new'):
        runs=[r for r in reports if r['variant']==variant]
        summary[variant]=dict(seconds=sum(r['wall_seconds'] for r in runs),
            median_seconds=statistics.median(r['wall_seconds'] for r in runs),
            commands=sum(r['observed_commands'] for r in runs),output_bytes=sum(r['output_bytes'] for r in runs))
    exported=dict(reports=reports,journal_receipts=receipts,reference_review=facts,
        comparison=s.obs.compare(reports),summary=summary)
    path=s.EXP/'investigation-results.json'
    if path.exists():assert s.read(path)==exported
    else:s.save(path,exported)
    raw=subprocess.check_output([sys.executable,'tools/recovery.py','measure','--journal',s.rel(s.LOCAL/'batch.jsonl'),'report'],cwd=s.ROOT)
    batch=json.loads(raw)
    import recovery_attempt as capture
    attempts=[]
    for identity,round_name in [('f8b1fcbcb6234f4287cd42f095733fed','batch'),('1fb98eb2cb83432cafcf9fb5d2528944','batch02')]:
        path=f'.local/recovery-attempts/{identity}/manifest.json'
        record=capture.read_attempt(s.ROOT,path)
        result=s.read(s.LOCAL/round_name/'result.json')
        failures=s.read(s.LOCAL/round_name/'failures.json')
        assert record['capture_status']=='declared_files_captured' and record['gaps']==[]
        assert {r['role'] for r in record['outputs'] if r['status']=='captured'}=={'report','probe_result','compiled_image','map','compiler_log'}
        attempts.append(dict(manifest=path,manifest_sha256=s.c.digest((s.ROOT/path).read_bytes()),
            inputs=[{k:r[k] for k in ('path','role','status','sha256','size') if k in r} for r in record['inputs']],
            outputs=record['outputs'],producer_log=record['log'],
            timing={k:record[k] for k in ('producer_seconds','total_seconds','captured_object_bytes')},
            compile_seconds=result['compiler_seconds'],functions=result['functions'],failures=failures))
    assert batch['ledger']['accepted_full_bytes']==batch['ledger']['installed_full_bytes']==0
    assert batch['baseline_ledger_sha256']==batch['final_ledger_sha256']
    s.save(s.EXP/'batch-results.json',dict(measurement=batch,attempts=attempts,
        journal_receipts=[json.loads(line) for line in (s.LOCAL/'batch.jsonl').read_text().splitlines()],
        limits='One current-process pilot, no old-process batch control. Journal stages include preparation and tool waits. No installation, full-image checkpoint, source-edit or runtime check. Finish evidence is the probe outcome, not an acceptance certificate.'))
    print(json.dumps(summary,indent=2));print('Both attempt archives verified; accepted/installed delta is zero.')


if __name__=='__main__':main()
