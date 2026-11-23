import json,subprocess,sys
from pathlib import Path
HERE=Path(__file__).parent;PY='C:/cossacks-deep/.local/recovery310/Scripts/python.exe';VENV='C:/cossacks-deep/.local/recovery-venv/Scripts/python.exe'
W=HERE/'winners11.json';win=json.loads(W.read_text()) if W.exists() else {}
for r in range(3):
    subprocess.run([PY,str(HERE/'gen11.py'),str(r)],check=True,capture_output=True,cwd=str(HERE))
    items=[g for g in json.load(open(HERE/f'r{r}.json')) if g['key'] not in win]
    if not items: continue
    (HERE/'try.json').write_text(json.dumps(items))
    subprocess.run([VENV,'-X','utf8',str(HERE/'prove.py'),'try.json'],cwd='C:/cossacks-deep',capture_output=True)
    res=json.load(open(HERE/'proved-try.json'))['results'];byk={g['key']:g for g in items};n=0
    for x in res:
        if x['ok'] and x['key'] not in win: win[x['key']]=byk[x['key']];n+=1
    W.write_text(json.dumps(win))
    import collections
    print(r,'tried',len(items),'new',n,'total',len(win),sum(g['size'] for g in win.values()),collections.Counter(x.get('error','')[:50] for x in res if not x['ok']).most_common(3),flush=True)
