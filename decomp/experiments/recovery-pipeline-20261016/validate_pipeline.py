"""Reproducible isolated first/second run; production recovered is read-only."""
import copy
import json
import sys
import time
from pathlib import Path

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from primitive_recovery import run
from recovery_gate import preflight
from fixed_image import write_json


def main():
    native,index,manifest,pins=pilot.inputs()
    base=ROOT/'.local/recovery-pipeline-20261016'
    project=base/('template-validation-'+str(time.time_ns()))
    project.mkdir(parents=True)
    (project/'build').mkdir()
    work=copy.deepcopy(manifest)
    work['pascal']=pilot.settings_for(manifest,'unused')
    work['pascal']['functions']=manifest['pascal']['functions']
    # Only compiler paths become absolute; no production files are copied or edited.
    write_json(project/'project.json',work)
    reports=[]
    for layer in ('first','second'):
        reports.append(run(project,ROOT/'game/cossacks.exe',ROOT/'reference/native_ranges.json',1000,0x4b0000,layer))
    first,second=reports
    assert second['candidates']==0,second
    assert second['cached_failures']>0,second
    assert not (project/'pascal-second').exists()
    old=pilot.read(ROOT/'experiments/workflow-audit-20261016/calibration/selection.json')
    gates=[{**preflight(native,index,r['va']),'name':r['name']} for r in old['functions']]
    assert pins==pilot.inputs()[3]
    report={'pins':pins,'scratch':str(project),'first':first,'second':second,
            'second_run_compiler_invocations':0,'no_empty_layer_created':True,
            'previous_sample_preflight':gates,'production_unchanged':True,
            'scope':'Real template compiler/proof first run and cache-only second run; no runtime execution'}
    write_json(OUT/'pipeline-validation.json',report)
    for layer in ('first','second'):
        write_json(OUT/(layer+'-report.json'),reports[0 if layer=='first' else 1])
    print(json.dumps({'first_candidates':first['candidates'],'first_accepted':first['accepted_bodies'],
                     'second_candidates':second['candidates'],'second_cached':second['cached_failures'],
                     'new_frame_body_accepted':any(r['va']==0x5e9480 for r in first['accepted'])},indent=2))


if __name__=='__main__':main()
