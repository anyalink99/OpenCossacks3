"""Freeze compact measurement inputs and compare the local integration replay to the original."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_scan_inputs import Intervals
ORIGINAL = 'fb07bf902d8cb2aa4ecdb2c5bf5e63b431d716f4'
DIRECTORIES = ['decomp/recovered', 'recovery/accepted.json',
               'decomp/experiments/delphi-toolbar-button-index-20261121',
               'decomp/experiments/delphi-thread-entry-20261121']


def read(path):
    return json.loads(path.read_bytes())


def write(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('comparison','current','staging','coordination','out'):
        parser.add_argument('--'+name,required=True,type=Path)
    parser.add_argument('--final-check',type=Path)
    parser.add_argument('--rebuilt-control',type=Path)
    args = parser.parse_args()
    state = read(args.coordination)
    intervals = sorted({(a,b) for c in state['claims'] if c['status'] in ('active','publishing','validating')
                        for t in c['targets'] for a,b in t['ranges']})
    remote=json.loads(subprocess.check_output(['git','show',state['remote_main']+':recovery/accepted.json'],cwd=ROOT))
    accepted=[(a,b) for row in remote['functions'] for a,b in row['ranges']]
    occupied=Intervals(accepted)
    extra=[]
    for a,b in intervals:
        at=a
        for lo,hi in occupied.intersections(a,b):
            if at<lo:
                extra.append((at,lo))
            at=hi
        if at<b:
            extra.append((at,b))
    remainder=Intervals(extra)
    trimmed=list(zip(remainder.starts,remainder.ends))
    if vars(Intervals(accepted+trimmed))!=vars(Intervals(accepted+intervals)):
        raise ValueError('Snapshot no longer describes the same occupied bytes')
    # The pinned remote ledger already supplies its accepted ranges on every scan.
    args.out.mkdir(exist_ok=True,parents=True)
    write(args.out/'selection.json',dict(remote_main=state['remote_main'],source_head=state['local_head'],
          claims=[dict(status='active',targets=[dict(ranges=trimmed)])]))
    comparison=read(args.comparison)
    measured=read(args.comparison.parent/'two.json')
    current=read(args.current)
    stage=read(args.staging/'.local/group-accept.json')
    def git(*options):
        return subprocess.check_output(['git',*options],cwd=args.staging,text=True).strip()
    if git('rev-parse','HEAD')!=stage['commit'] or git('status','--porcelain'):
        raise ValueError('Staging checkout differs from the completed batch')
    if git('diff','--name-only',ORIGINAL,stage['commit'],'--',*DIRECTORIES):
        raise ValueError('Grouped results differ from the accepted archive')
    if any(sum(t['stage']==s for t in stage['timings'])!=1 for s in ('pack','ledger','preflight')):
        raise ValueError('Canonical stages must have run exactly once')
    if (stage['bodies'],stage['unique_bytes'])!=(2,490):
        raise ValueError('Unexpected historical group')
    stage['original']=ORIGINAL
    stage['identical_paths']=DIRECTORIES
    carriers=[]
    for item in sorted(measured['carriers'],key=lambda r:r['path']):
        path=Path(item['path'])
        sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
        carriers.append(dict(seed=item['seed'],key=item['carrier'],workspace=path.parents[2].name,
                             map_name=path.name,map_sha256=sha(path),dll_sha256=sha(path.with_suffix('.dll'))))
    if len(carriers)!=len({c['workspace'] for c in carriers}):
        raise ValueError('Expected one benchmark producer per workspace')
    current_stats=dict(current['metrics'],ready=len(current['queue']['ready']),
                       ready_unique_bytes=current['queue']['ready_unique_bytes'],
                       last_dependencies=len(current['queue']['last_dependency']))
    controls={}
    if args.final_check:
        final=read(args.final_check)
        if any(final[k]!=measured[k] for k in ('results','queue')):
            raise ValueError('Final code differs from the benchmark records')
        controls['final_tool_replay']='all records and queue identical'
    if args.rebuilt_control:
        rebuilt=read(args.rebuilt_control)
        rebuilt_carrier,=rebuilt['carriers']
        seed=rebuilt_carrier['seed']
        def records(doc):
            return sorted(json.dumps({k:v for k,v in r.items() if k!='carrier'},sort_keys=True)
                          for r in doc['results'] if r['seed']==seed)
        rows=records(rebuilt)
        if not rows or rows!=records(measured):
            raise ValueError('Fresh compilation changed candidate or proof content')
        controls['fresh_carrier']=dict(seed=seed,records=len(rows),ready_bytes=rebuilt['queue']['ready_unique_bytes'],
                                       raw_carrier_key=rebuilt_carrier['carrier'],records_match=True)
    write(args.out/'evidence.json',dict(baseline=current['baseline'],historical=comparison,
                                        current=current_stats,cores=current['core_integrations'],
                                        group=stage,carriers=carriers,controls=controls))


if __name__=='__main__':
    main()
