"""Before/after capability gate on two frozen samples; not a recovery rate."""
import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys
import time
import types

OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from address_link import LinkFailure
from recovery_gate import preflight

PREVIOUS = 'f9ba793'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path)
    args = parser.parse_args()
    native,index,_,pins = pilot.inputs()
    def previous_file(path):
        return subprocess.check_output(['git','show',PREVIOUS+':decomp/'+path],cwd=ROOT.parent)
    source = previous_file('toolchain/c3/graph_link.py')
    # Shared address proof logic must be unchanged for this controlled comparison.
    assert pilot.sha(previous_file('toolchain/c3/address_link.py')) == pins['checker_sha256']
    old = types.ModuleType('previous_graph_link')
    old.__file__ = str(ROOT/'toolchain/c3/graph_link.py')
    exec(compile(source,'graph_link@'+PREVIOUS,'exec'),old.__dict__)
    rows = []; samples = []
    for folder in ('workflow-audit-20261016/calibration','recovery-pipeline-20261016/sol-repeat'):
        path = OUT.parent/folder/'selection.json'
        selection = pilot.read(path)
        for key in ('binary_sha256','index_sha256','manifest_sha256'):
            assert selection['pins'][key] == pins[key]
        samples.append({'path':str(path.relative_to(OUT.parent)), 'sha256':pilot.sha(path.read_bytes())})
        for row in selection['functions']:
            va = row['va']; chunks = index['ranges'][str(va)]['chunks']
            before = {'status':'supported'}
            try:
                if len(chunks)!=1 or chunks[0]['start']!=va:
                    raise LinkFailure('not_one_contiguous_entry_span')
                code,_ = old.bounded_body(native,va,chunks[0]['end'],profile='recovery')
                if len(code)!=chunks[0]['end']-va:
                    raise LinkFailure('native_owned_span_has_unreachable_suffix')
            except LinkFailure as error:
                before = {'status':'blocked','reason':error.reason,'detail':str(error)}
            after = preflight(native,index,va)
            assert not (before['status']=='supported' and after['status']!='supported'), row['name']
            rows.append({'name':row['name'],'bytes':row['declared_bytes'],
                         'sample':folder,'before':before,'after':after})
    assert len({r['name'] for r in rows}) == len(rows) == 48
    def totals(key):
        accepted = [r for r in rows if r[key]['status']=='supported']
        return {'supported':len(accepted),'bytes':sum(r['bytes'] for r in accepted),
                'blocked_reasons':dict(Counter(r[key]['reason'] for r in rows if r[key]['status']=='blocked'))}
    report = {'pins':pins,'previous_commit':PREVIOUS,'previous_bounds_sha256':pilot.sha(source),
              'samples':samples,'functions':len(rows),'bytes':sum(r['bytes'] for r in rows),
              'before':totals('before'),'after':totals('after'),
              'newly_supported':[r['name'] for r in rows if r['before']['status']=='blocked' and r['after']['status']=='supported'],
              'rows':rows,'claim':'Capability only. No source generated or accepted, no throughput or quota estimate.'}
    target = args.output or ROOT/'.local'/('complex-support-'+str(time.time_ns())+'.json')
    target.parent.mkdir(parents=True,exist_ok=True)
    target.write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in report.items() if k not in ('pins','samples','rows')},indent=2))


if __name__ == '__main__':
    main()
