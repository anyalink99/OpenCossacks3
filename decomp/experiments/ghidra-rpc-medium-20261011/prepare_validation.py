"""Freeze accepted sources and three deliberately wrong negative controls."""
import copy
import json
from pathlib import Path

here=Path(__file__).resolve().parent
local=here.parents[1]/'.local/ghidra-rpc-medium-20261011'
frozen=json.loads((here/'selection.json').read_text())
accepted={}
for name in ['round1','round2-fixed','round3']:
    report=json.loads((local/name/'report.json').read_text())
    sources={r['name']:r for r in json.loads((local/name/'submissions.json').read_text())}
    for result in report['rows']:
        if result['status'].endswith('_exact'):
            accepted[result['name']]=sources[result['name']]
ordered=[accepted[r['name']] for r in frozen['functions'] if r['name'] in accepted]
assert len(ordered)==13
controls=[]

def change(name,old,new,note):
    row=copy.deepcopy(accepted[name])
    assert old in row['source']
    row['source']=row['source'].replace(old,new,1)
    row['note']=note
    controls.append(row)

change('sub_0056A0B0','B.I[$AC div 4]','B.I[$B0 div 4]',
       'Negative control: wrong source field at same displacement encoding width.')
change('sub_008A3388','R:=9;','R:=10;',
       'Negative control: wrong result constant in a conditional path.')
row=copy.deepcopy(accepted['sub_007080FC'])
assert row['dependencies'][0]['va']==0x008959B0
row['dependencies'][0]['va']=0x008959B4
row['note']='Negative control: undeclared native call target; same Pascal body.'
controls.append(row)
for filename,rows in [('accepted-submissions.json',ordered),('negative-submissions.json',controls)]:
    path=here/filename
    if path.exists():raise SystemExit('Never overwrite recorded submissions: '+filename)
    path.write_text(json.dumps(rows,indent=2)+'\n',encoding='utf-8')
print('accepted',len(ordered),'negative controls',len(controls))
