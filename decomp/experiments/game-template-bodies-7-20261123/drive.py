"""Run every generator round over cands.json; keep the first proving variant per key in winners.json."""
import json,subprocess,sys,os
from pathlib import Path
HERE=Path(__file__).parent;PY=sys.executable
VENV='C:/cossacks-deep/.local/recovery-venv/Scripts/python.exe'
W=HERE/'winners.json';win=json.loads(W.read_text()) if W.exists() else {}
plan=[('gen1.py',9)]+[('gen2.py',r) for r in range(5)]+[(g,r) for g in ('gen3.py','gen4.py','gen5.py','gen6.py','gen7.py','gen8.py','gen9.py') for r in range(3)]
for gen,r in plan:
    subprocess.run([PY,str(HERE/gen)]+([] if gen=='gen1.py' else [str(r),'all']),check=True,capture_output=True)
    items=[g for g in json.load(open(HERE/f'r{r}.json')) if g['key'] not in win]
    if not items: continue
    (HERE/'try.json').write_text(json.dumps(items))
    subprocess.run([VENV,'-X','utf8',str(HERE/'prove.py'),'try.json'],cwd='C:/cossacks-deep',capture_output=True)
    res=json.load(open(HERE/'proved-try.json'))['results']
    byk={g['key']:g for g in items}
    n=0
    for x in res:
        if x['ok'] and x['key'] not in win: win[x['key']]=byk[x['key']];n+=1
    W.write_text(json.dumps(win))
    print(gen,r,'tried',len(items),'new',n,'total',len(win),sum(g['size'] for g in win.values()),flush=True)
