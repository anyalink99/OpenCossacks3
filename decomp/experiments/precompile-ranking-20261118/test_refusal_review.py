"""Exercise the public review command on recorded success, partial refusal and stale inputs."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from lookup_refusal import HERE, ROOT
from vcl_trial_replay import RUN, RECEIPT


def command(*options, run=RUN, receipt=RECEIPT, status=0, env=None):
    proc = subprocess.run([sys.executable,str(ROOT/'tools/recovery.py'),'review-refusals',
                           '--run-id',run.name,'--receipt',receipt,*options],
                          text=True,capture_output=True,env=env,cwd=ROOT)
    assert proc.returncode==status, (proc.stderr,proc.stdout[-1500:])
    return json.loads(proc.stdout or proc.stderr)


def partial_resume(rows, carrier, receipt):
    worker = HERE/'refusal_replay_worker.py'
    cases = [dict(symbol=r['symbol'],va=r['va'],entry=r['diagnostic']['compiled_entry'],size=r['size']) for r in rows]
    def run(selection,resume=None):
        request = dict(cases=selection,run=carrier.name,receipt=receipt,resume=resume)
        result = subprocess.check_output([sys.executable,str(worker)],input=json.dumps(request),text=True)
        return json.loads(result)
    # Break only one caller's proposed identity. Preserve valid evidence for its sibling.
    invalid = dict(cases[1],va=cases[1]['va']+1)
    first = run([cases[0],invalid])
    assert first['status']=='partial' and first['bodies'][invalid['symbol']]['stage']=='candidate identity'
    second = run(cases,first['state_sha256'])
    assert second['status']=='passed' and second['verified_now']==[invalid['symbol']]
    assert second['bodies'][cases[0]['symbol']]['via']=='resume'
    return dict(first_status=first['status'],refused=invalid['symbol'],reused=cases[0]['symbol'],
                verified_after_correction=second['verified_now'],compiler_launches=first['compiler_launches']+second['compiler_launches'])


def controls(carrier=RUN, receipt=RECEIPT):
    from functools import partial
    review = partial(command,run=carrier,receipt=receipt)
    frozen = json.loads((HERE/'vcl-trial-results.json').read_bytes())
    with TemporaryDirectory(dir=ROOT/'.local') as tmp:
        listing = Path(tmp)/'names.txt'
        names = [r['symbol'] for r in frozen['cases']]
        listing.write_text('\n'.join(names+['Forms.NoSuchArchivedRoutine',names[0]]),encoding='utf-8')
        result = review('--list',str(listing),'--replay','--from-scenario','missing')
    assert len(result['cases'])==len(names)==18 and len(result['skipped'])==1
    actual = {r['symbol']:r for r in result['cases']}
    for r in frozen['cases']:
        checked = actual[r['symbol']]['diagnostic']
        for key,value in r['carrier'].items():
            if key!='map_name_in_lexical_list':
                assert checked[key]==value,(r['symbol'],key)
    wrong = actual['Graphics.TCanvas.Ellipse']
    assert wrong['prediction'] is None and 'conflict' in wrong['action']
    first = result['strict']
    assert first['status']=='passed' and first['verified_now']==['Forms.HintGetMsgHook']
    assert sum(v['via']=='producer scenario' for v in first['bodies'].values())==4
    symbol = 'Forms.HookHintHooks'
    resumed = review('--symbol',symbol,'--replay','--resume',first['state_sha256'])['strict']
    assert resumed['verified_now']==[] and resumed['bodies'][symbol]['via']=='resume'
    prior = json.loads((ROOT/'.local/refusal-review/strict'/(resumed['state_sha256']+'.json')).read_bytes())
    assert set(prior['bodies'])==set(first['bodies'])
    changed = review('--symbol',symbol,'--replay','--resume',resumed['state_sha256'],status=2,
                      env={**os.environ,'DCC_REFUSAL_REVIEW_CONTROL':'different'})['strict']
    assert changed['status']=='context changed' and 'compiler_environment_sha256' in changed['reason']
    bad = review('--symbol',symbol,'--receipt','0'*64,status=2)
    assert 'Input differs:' in bad['message']
    repaired = partial_resume([actual['Forms.HintGetMsgHook'],actual['Graphics.TFont.Create']],carrier,receipt)
    return dict(compatible_carrier_rows=len(actual),missing_symbol_isolated=len(result['skipped']),partial_resume_control=repaired,
                ownership_conflict=wrong['symbol'],partial_scenario_replayed=first['verified_now'],
                partial_scenario_reused=[s for s,v in first['bodies'].items() if v['via']=='producer scenario'],
                resumed_verified_now=resumed['verified_now'],resume_preserved_bodies=len(prior['bodies']),
                context_control=changed,invalid_receipt_refused=True,
                compiler_launches=sum(x['compiler_launches'] for x in (first,resumed,changed)))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--run-id',default=RUN.name)
    parser.add_argument('--receipt',default=RECEIPT)
    args=parser.parse_args()
    print(json.dumps(controls(RUN.parent/args.run_id,args.receipt),indent=2))
