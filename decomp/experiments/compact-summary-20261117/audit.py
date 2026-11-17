"""Check exported study receipts; optionally verify the retained local archives."""
import argparse
import datetime as dt
import json
from pathlib import Path
import statistics
import tempfile

import study as s


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--local',action='store_true');args=ap.parse_args()
    data=s.read(s.EXP/'investigation-results.json');plan=(s.EXP/'plan.json').read_bytes()
    assert s.c.digest((s.ROOT/'tools/candidate_evidence.py').read_bytes())==json.loads(plan)['context']['candidate_sha256']
    with tempfile.TemporaryDirectory(prefix='compact-receipt-') as directory:
        root=Path(directory)
        for report in data['reports']:
            name=report['case']+'-'+report['variant'];rows=data['journal_receipts'][name]
            path=root/(name+'.jsonl');path.write_text(''.join(json.dumps(r)+'\n' for r in rows),encoding='utf-8')
            for event,key,raw in [('start','plan',plan),('finish','decision',s.obs.encoded(report['decision'])),
                                  ('review','assessment',s.obs.encoded(report['assessment']))]:
                ref=next(r for r in rows if r['event']==event)[key]
                assert Path(ref['file']).name==ref['file'] and s.c.digest(raw)==ref['sha256']
                (root/ref['file']).write_bytes(raw)
            assert s.obs.report(path,s.obs.read(path))==report
            assert report['assessment_counts']=={'correct':3} and report['clock_consistent']
            for event in rows:
                if event['event']=='tool-end':
                    log='.local/compact-summary-20261117/'+event['output_file']
                    assert report['decision']['evidence_sha256'][log]==event['output_sha256']
    assert len(data['reports'])==8 and s.obs.compare(data['reports'])==data['comparison']
    for variant in ('old','new'):
        rows=[r for r in data['reports'] if r['variant']==variant]
        assert data['summary'][variant]==dict(seconds=sum(r['wall_seconds'] for r in rows),
            median_seconds=statistics.median(r['wall_seconds'] for r in rows),
            commands=sum(r['observed_commands'] for r in rows),output_bytes=sum(r['output_bytes'] for r in rows))
    batch=s.read(s.EXP/'batch-results.json');measurement=batch['measurement']
    assert abs((dt.datetime.fromisoformat(measurement['ended'])-dt.datetime.fromisoformat(measurement['started'])).total_seconds()-measurement['wall_seconds'])<1e-6
    assert abs(sum(measurement['stage_seconds'].values())-measurement['wall_seconds'])<1e-6
    assert measurement['baseline_ledger_sha256']==measurement['final_ledger_sha256']
    assert measurement['ledger']['accepted_full_bytes']==measurement['ledger']['installed_full_bytes']==0
    assert measurement['candidate_metrics']['selected']==2 and measurement['candidate_metrics']['attempts']==4
    assert len(batch['attempts'])==2
    for attempt in batch['attempts']:
        assert {r['role'] for r in attempt['outputs'] if r['status']=='captured'}=={'report','probe_result','compiled_image','map','compiler_log'}
        assert len(attempt['functions'])==2
    for row in batch['attempts'][1]['failures']['deferred']:
        assert row['code']==row['native']
        assert s.c.digest(bytes.fromhex(row['code']))==row['compiled_sha256']==row['native_sha256']
        assert row['graph'] and row['native_graph'] and row['error'].startswith('unresolved_address_identity:')
    if args.local:
        import recovery_attempt as capture
        for attempt in batch['attempts']:
            path=s.ROOT/attempt['manifest']
            assert s.c.digest(path.read_bytes())==attempt['manifest_sha256']
            capture.read_attempt(s.ROOT,attempt['manifest'])
        for case in s.read(s.EXP/'regression.json')['cases']:
            path=s.ROOT/'.local/investigation-study-20261117'/(case['case']+'-packet.json')
            assert s.c.digest(path.read_bytes())==case['packet_sha256']
            assert s.c.summary_text(s.read(path),s.rel(path))==case['summary']
    print('8 investigation receipts, comparison totals, zero-growth batch, and complete failure records checked.'+
          (' Local archives and six saved summaries verified.' if args.local else ' Raw archive verification requires --local.'))


if __name__=='__main__':main()
