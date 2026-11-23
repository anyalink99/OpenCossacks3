"""Round 11 generator (with gen_fin2.py): empty unit Initialization routines outside the fixed index."""
import json
from pathlib import Path
inits = json.loads(Path('C:/cossacks-deep/.local/run-8h/inits.json').read_bytes())
out = []
for x in inits:
    k = '%08X' % x['va']
    text = f'unit GB{k};\ninterface\nprocedure sub_{k};\nimplementation\nprocedure sub_{k};\nbegin end;\ninitialization\nfinalization\nend.\n'
    out.append(dict(va=x['va'], key=k, size=8, name=x['name'], unit='GB' + k, text=text, symbol=f'GB{k}.GB{k}', keep=f'@sub_{k}'))
print(len(out))
