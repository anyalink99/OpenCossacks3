"""Paired, whole-process replay of three historical decisions. No compiler or new candidates."""
import argparse
import json
from pathlib import Path
import statistics
import subprocess
import sys
import tempfile
from time import perf_counter

from lookup_refusal import HERE, ROOT, read_blobs, sha

BASELINE = 'cc0b7ad4'
CASES = [('setdown','ComCtrls.TToolButton.SetDown','DownMessage'),
         ('forms','Forms.HintGetMsgHook','HintHook'),
         ('graphics','Graphics.InitScreenLogPixels','ScreenLogPixels')]


def separate_decision(report):
    """Apply the identical rubric to the old lexical card and a separate focused operand lookup."""
    from instruction_trial import trial
    from recovery_knowledge import REFUSAL
    archive, = [p for p in report['inputs'] if p.endswith('/excluded.json')]
    source = report['source']
    path = source['reference']
    files = read_blobs(report['head'],[archive,path],False)
    assert all(sha(raw)==report['inputs'][p] for p,raw in files.items())
    row, = [r for r in json.loads(files[archive]) if r['symbol']==report['symbol']]
    hit, = row['hits']
    match = REFUSAL.fullmatch(row['error'])
    assert match[3]=='image_memory'
    return trial(row,hit,(int(match[1],16),int(match[2],16)),source,files[path],
                 report['symbol'].split('.',1)[1],report['binary'])


def negative_controls():
    from instruction_trial import aligned_sites, classify, source_placements
    candidates = [dict(name='A',line=4,declaration='A: Integer;',indexed_use=False)]
    site = dict(base=None,segment=None,index=None,scale=1,effect='write',access_bytes=4)
    for sites in ([],[dict(site,base='eax')],[dict(site,segment='fs')],[dict(site,effect='address')],
                  [site,dict(site,effect='unknown')]):
        assert classify(candidates,{4:'automatic local'},sites)[0]==['A']
    assert classify(candidates,{},[site])[0]==['A']
    a = dict(offset=3,kind='image_memory',target=10,operand_width=4)
    b = dict(a,target=20)
    for refs in ([],[b,b],[dict(b,kind='image_immediate')],[dict(b,target=21)]):
        assert not aligned_sites({'refs':[a]},{'refs':refs},(10,20))
    src = b'procedure TryIt;\nconst\n A: Integer = 3;\nvar\n B: Integer;\nbegin\nend;'
    assert source_placements(src,dict(line=1,end_before=8),'TryIt')=={5:'automatic local'}
    src = b'TTest = class(TObject)\n  A: Integer;\nend; { class }\nvar\n  G: Integer;\nprocedure TTest.Run;\nbegin\nend;'
    assert source_placements(src,dict(line=6,end_before=9),'TTest.Run')=={2:'instance field'}


def grade(label,expected,plan,observation):
    # Read the eventual proof only after both decisions have been produced and timed.
    path = observation['report']
    proof = json.loads(read_blobs(observation['commit'],[path],False)[path])
    if label=='setdown':
        table = proof['down_message']
        assert plan['shape_support'][expected]['element_bytes']==table['native_access']['access_bytes']
        pair = table['compiled']['va'],proof['native_storage_query']['storage']['va']
        assert plan['instructions'][0]['instruction_va']==table['native_access']['instruction_va']
    elif label=='forms':
        pair = proof['retained_cells'][expected]
        assert plan['call_hint']['api']=='CallNextHookEx'
        assert set(plan['remaining'])=={'Application',expected}
    else:
        cell = proof['binding_evidence']['Graphics.'+expected]
        pair = cell['compiled_va'],cell['native_va']
        assert plan['call_hint']['api']==cell['producer'].split('.')[-1]
    assert tuple(pair)==(plan['compiled_target'],plan['native_target'])
    assert expected in plan['remaining'] and expected in plan['next_trial']
    if label!='forms':
        assert plan['remaining']==[expected]
    assert plan['source_credit']==0
    return dict(commit=observation['commit'],report=path,correct_name=expected)


def run(rounds):
    assert rounds>=3
    snapshots = {r['label']:r for r in json.loads((HERE/'snapshots.json').read_bytes())}
    results = {}
    with tempfile.TemporaryDirectory(dir=ROOT/'.local') as temp:
        # Preserve the old script's __file__ relative to its snapshots and repository tools.
        path = 'decomp/experiments/precompile-ranking-20261118/lookup_refusal.py'
        old = read_blobs(BASELINE,[path],False)[path]
        legacy = Path(temp)/'baseline.py'
        legacy.write_bytes(old)
        launcher = ('import sys; from pathlib import Path; real,old=sys.argv[1:3];sys.argv=[real,*sys.argv[3:]];'
                    'exec(compile(Path(old).read_bytes(),real,"exec"),dict(__name__="__main__",__file__=real))')
        for label,symbol,expected in CASES:
            command = [sys.executable,str(HERE/'lookup_refusal.py'),label,symbol]
            previous = [sys.executable,'-c',launcher,command[1],str(legacy),label,symbol]
            archived_card = json.loads(subprocess.check_output(previous,cwd=ROOT))
            rows = []
            for i in range(rounds):
                row = {}
                for mode in (('separate','joined') if i%2==0 else ('joined','separate')):
                    start = perf_counter()
                    if mode=='separate':
                        data = subprocess.check_output(command,cwd=ROOT)
                        row['lexical_seconds'] = perf_counter()-start
                        response = subprocess.run([sys.executable,__file__,'--consume'],input=data,cwd=ROOT,
                                                  check=True,stdout=subprocess.PIPE).stdout
                        plan_old = json.loads(response)
                    else:
                        report = json.loads(subprocess.check_output([*command,'--instructions'],cwd=ROOT))
                        plan = report['instruction_trial']
                    row[mode+'_seconds'] = perf_counter()-start
                assert plan==plan_old
                assert json.loads(data)==archived_card
                rows.append(row)
            assert report['head']==snapshots[label]['selection']['head']
            assert snapshots[label]['observation']['report'] not in report['inputs']
            validation = grade(label,expected,plan,snapshots[label]['observation'])
            results[label] = dict(symbol=symbol,head=report['head'],inputs=report['inputs'],plan=plan,
                                  old_next_action=json.loads(data)['next_action'],validation=validation,runs=rows,
                                  medians={k:statistics.median(r[k] for r in rows) for k in rows[0]})
    return dict(rounds=rounds,baseline=BASELINE,results=results)


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--consume',action='store_true')
    p.add_argument('--rounds',type=int,default=5)
    p.add_argument('--save',action='store_true')
    a = p.parse_args()
    if a.consume:
        print(json.dumps(separate_decision(json.load(sys.stdin))))
    else:
        negative_controls()
        result = run(a.rounds)
        if a.save:
            (HERE/'instruction-trial-results.json').write_bytes((json.dumps(result,indent=2)+'\n').encode())
        print(json.dumps({k:r['medians'] for k,r in result['results'].items()},indent=2))
