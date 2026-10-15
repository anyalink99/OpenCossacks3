"""REA context experiment on ten previously rejected medium-function candidates.

Reference boundaries, compiler and complete-body acceptance remain unchanged.
The target list and previous sources are frozen before any REA analysis results.
"""
import argparse
import hashlib
import json
from pathlib import Path
import shutil

import ghidra_rpc_pilot as pilot

pilot.PILOT=pilot.ROOT/'.local/rea-pilot-20261012'
PUBLIC=pilot.ROOT/'experiments/rea-pilot-20261012'
PREVIOUS=pilot.ROOT/'experiments/ghidra-rpc-medium-20261011'
NAMES=['sub_'+v for v in ['00568820','0085F558','004E30B4','004D8730','006A96BC',
    '004E11A4','007468C4','005E1CE0','0082AD50','006489A8']]

def freeze():
    if (PUBLIC/'selection.json').exists():raise ValueError('Selection already frozen')
    _,_,_,pins=pilot.inputs()
    previous=pilot.read(PREVIOUS/'selection.json')
    assert pins==previous['pins']
    summary=pilot.read(PREVIOUS/'summary.json')
    results={r['name']:r for r in summary['rows']}
    rows=[r for r in previous['functions'] if r['name'] in NAMES]
    assert len(rows)==10
    assert all(not results[r['name']]['accepted'] and not results[r['name']]['native_ops_outside_checker'] for r in rows)
    source_by_name={}
    for round_name in ['round1','round2-fixed','round3']:
        source_by_name.update({r['name']:r for r in pilot.read(PREVIOUS/(round_name+'-submissions.json'))})
    initial=[source_by_name[r['name']] for r in rows]
    frozen={'schema':1,'pins':pins,'count':10,
        'selection_rule':'Fixed targeted subset of previously rejected medium sample; '
            'two branches, three loops, five call-bearing functions; no native checker whitelist gaps.',
        'scope':'Additional-context feasibility follow-up, not a randomized causal speedup benchmark.',
        'parent_selection_sha256':pilot.sha((PREVIOUS/'selection.json').read_bytes()),
        'parent_summary_sha256':pilot.sha((PREVIOUS/'summary.json').read_bytes()),
        'functions':rows}
    PUBLIC.mkdir(parents=True,exist_ok=True)
    pilot.PILOT.mkdir(parents=True,exist_ok=True)
    for destination in [PUBLIC/'selection.json',pilot.PILOT/'selection.json']:
        pilot.write_json(destination,frozen)
    pilot.write_json(PUBLIC/'baseline-submissions.json',initial)
    print('Frozen:',len(rows),'functions,',sum(r['declared_bytes'] for r in rows),'native bytes')

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command',choices=['freeze','evaluate','evaluate-batch'])
    parser.add_argument('--submissions',type=Path)
    parser.add_argument('--round')
    args=parser.parse_args()
    if args.command=='freeze':freeze()
    else:
        if not args.submissions or not args.round:parser.error('submissions and round required')
        (pilot.evaluate_batch if args.command=='evaluate-batch' else pilot.evaluate)(args.submissions,args.round)

if __name__=='__main__':main()
