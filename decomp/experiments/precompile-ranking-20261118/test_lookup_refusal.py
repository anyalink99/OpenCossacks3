"""Compare identical, decision-time evidence retrieved separately and in two Git reads."""
import argparse
import json
from statistics import median
from time import perf_counter

from lookup_refusal import HERE, lookup, read_blobs

CASES = [
    ('setdown','ComCtrls.TToolButton.SetDown','DownMessage'),
    ('forms','Forms.HintGetMsgHook','HintHook'),
    ('graphics','Graphics.InitScreenLogPixels','ScreenLogPixels'),
    ('forms','Forms.TScreen.GetCursors',None),
    ('forms','Buttons.TBitBtn.GetGlyph',None),
    ('forms','Forms.NoSuchSavedRoutine',None),
]


def run():
    datasets = {s['label']:s for s in json.loads((HERE/'snapshots.json').read_bytes())}
    results = []
    for label,symbol,expected in CASES:
        times = {True:[],False:[]}
        commands = {}
        for i in range(3):
            pair = []
            for separate in ((True,False) if i%2==0 else (False,True)):
                start = perf_counter()
                r = lookup(label,symbol,separate)
                times[separate].append(perf_counter()-start)
                commands[separate] = r.pop('git_commands')
                pair.append(r)
            assert pair[0]==pair[1]
        names = [item['name'] for d in r['source']['declarations'] for item in d['storage_candidates']]
        validation = None
        if expected:
            observed = datasets[label]['observation']
            path = observed['report']
            assert path not in r['inputs']
            proof = json.loads(read_blobs(observed['commit'],[path],False)[path])
            row, = [row for row in proof['functions'] if row['symbol']==symbol]
            assert r['candidates']==[row['va']] and expected in names and r['source']['status']=='exact'
            if label=='setdown':
                confirmed = proof['down_message']['compiled']['va']
            elif label=='forms':
                confirmed = proof['retained_cells'][expected][0]
            else:
                confirmed = proof['binding_evidence']['Graphics.'+expected]['compiled_va']
            assert f'{confirmed:08x}' in r['error']
            validation = dict(proof=path,commit=observed['commit'],confirmed_candidate=expected,
                              other_lexical_candidates=[n for n in names if n!=expected])
        elif 'NoSuch' in symbol:
            assert not r['rows'] and not r['candidates'] and not r['source']['declarations']
        else:
            assert r['reason'] in ('body_size_differs','non_address_bytes_differ') and not r['conditional_controls']
        results.append(dict(symbol=symbol,head=r['head'],reason=r['reason'],action=r['next_action'],
                            hand_separate_git_commands=commands[True],batched_git_commands=commands[False],
                            input_files_both_routes=len(r['inputs']),combined_reports=1,
                            separate_seconds=times[True],batched_seconds=times[False],
                            separate_median=median(times[True]),batched_median=median(times[False]),
                            validation=validation))
    control = lookup('forms','Forms.TScreen.GetCursors',symptom='address temporary')
    assert control['conditional_controls'][0]['path'] in control['inputs']
    assert '{$O-}' in control['conditional_controls'][0]['scope']
    return dict(rounds=3,results=results,scope='Scripted retrieval; no human decision time measured.')


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--save',action='store_true')
    result = run()
    data = json.dumps(result,indent=2)+'\n'
    if p.parse_args().save:
        (HERE/'lookup-results.json').write_bytes(data.encode())
    print(data)
