"""Render a bounded saved-case set; no native execution or recovery throughput claim."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
from candidate_evidence import Packet

CASES = [('accepted-related',0x54EFD8), ('archived-deferral',0x54EFE4),
         ('accepted-uninstalled',0x41848C), ('candidate-outside-old-index',0x401229),
         ('shared-metadata',0x403490), ('form-handler',0x8C11E4)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    output = args.output.resolve()
    output.relative_to((ROOT/'.local').resolve())
    output.mkdir(parents=True,exist_ok=True)
    trials, outcomes = [], []
    for trial in range(3):
        start = time.perf_counter()
        packet = Packet(ROOT)
        packet.add_attempts(['decomp/experiments/3ds-import-49/proof.json'])
        loaded = time.perf_counter()
        reports = [(name,packet.query(va=va)) for name,va in CASES]
        rendered = time.perf_counter()
        trials.append(dict(load_seconds=loaded-start, query_seconds=rendered-loaded,
                           total_seconds=rendered-start))
        # File serialization is outside every trial, so work boundaries are identical.
        if trial == 0:
            for name, report in reports:
                row = report['records'][0]
                (output/(name+'.json')).write_text(json.dumps(report,indent=2),encoding='utf-8')
                outcomes.append(dict(case=name,va=row['identity']['va'],
                    ownership=(row['native'] or {}).get('ownership_status'),
                    local_accepted=len(row['local_acceptance']['entries']),
                    installed=[e['installed'] for e in row['local_acceptance']['entries']],
                    metadata_facts=len(row['metadata']['facts']),units=len(row['metadata']['candidate_units']),
                    prior_attempts=len(row['previous_attempts']),forms=len(row['forms']),
                    source_candidates=row['source_candidates']['matched'],gaps=len(report['gaps'])))
    by_name = {r['case']:r for r in outcomes}
    assert by_name['archived-deferral']['prior_attempts']==1
    assert by_name['archived-deferral']['installed']==[True]
    assert by_name['accepted-uninstalled']['installed']==[False]
    assert by_name['candidate-outside-old-index']['local_accepted']==0
    assert by_name['shared-metadata']['units']>1
    assert by_name['form-handler']['forms']==1
    sources = ['tools/candidate_evidence.py','tools/native_index.py','tools/recovery.py',
               'decomp/experiments/candidate-evidence-20261117/pilot.py']
    summary = dict(schema=1, source_credit=0, trials=trials, cases=outcomes,
        tool_sha256={p:hashlib.sha256((ROOT/p).read_bytes()).hexdigest() for p in sources},
        inputs=packet.inputs,
        scope='Saved-case loading and querying, excluding output serialization. Three sequential same-host trials, no cold-cache guarantee, no analyst-time or recovery-speedup claim.')
    (output/'summary.json').write_text(json.dumps(summary,indent=2),encoding='utf-8')
    print(json.dumps(dict(cases=outcomes,trials=trials),indent=2))


if __name__ == '__main__':
    main()
