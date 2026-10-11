"""Freeze the accepted union and three deliberately wrong negative controls."""
import copy
import json
from pathlib import Path

HERE = Path(__file__).parent
PILOT = HERE.parents[1]/'.local/ghidra-rpc-pilot-20261011'


def write_once(path, value):
    if path.exists():
        raise ValueError('Never overwrite recorded submissions: ' + str(path))
    path.write_text(json.dumps(value, indent=2) + '\n', encoding='utf-8')


accepted = {}
for round_name in ('round1', 'round2', 'round3'):
    proposals = {p['name']: p for p in json.loads((HERE/(round_name+'-submissions.json')).read_text())}
    report = json.loads((PILOT/round_name/'report.json').read_text())
    for row in report['rows']:
        if row['status'].endswith('_exact'):
            accepted[row['name']] = proposals[row['name']]
selected = json.loads((PILOT/'selection.json').read_text())['functions']
ordered = [accepted[r['name']] for r in selected if r['name'] in accepted]
write_once(HERE/'accepted-submissions.json', ordered)

controls = copy.deepcopy([accepted[name] for name in
    ('sub_004C00DC', 'sub_0078E498', 'sub_005AD258')])
controls[0]['source'] = controls[0]['source'].replace(' > 0;', ' >= 0;')
controls[0]['deliberate_error'] = 'Signed predicate > changed to >='
controls[1]['source'] = controls[1]['source'].replace('B > 0', 'B >= 0')
controls[1]['deliberate_error'] = 'Guard allows zero'
controls[2]['dependencies'][0]['va'] += 4
controls[2]['deliberate_error'] = 'Call bound to a non-declared native target'
write_once(HERE/'negative-submissions.json', controls)
print('accepted', len(ordered), 'negative controls', len(controls))
