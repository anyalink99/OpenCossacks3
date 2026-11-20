"""Exercise stack diagnostics and portable hints on the published SetDown report."""

from pathlib import Path
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/'tools'))
from proof_diagnostics import explain, sha
from recovery_type_hints import preview

SETDOWN = 'decomp/experiments/vcl-setdown-20261118/proof.json'


def run_stack():
    archive = 'decomp/experiments/script-diagnostics-20261116/deferred.json'
    cases = [(SETDOWN, 0x45A5E8), (archive, 0x51D010), (archive, 0x51D0C4)]
    results = []
    for path, body in cases:
        result = explain(ROOT, path, body)
        results.append(dict(original=result['original'], artifact=result['inputs'][0],
                            comparison=result['stack_comparison']))
    control, *failures = results
    assert control['original']['status'] == 'full_pascal_exact' and control['comparison']['comparable']
    assert not control['comparison']['differing_fields']
    assert all(row['original']['error'] == 'body_size_differs' and not row['comparison']['comparable']
               for row in failures)
    return dict(cases=results, source_credit=0)


def run_hints():
    raw = (ROOT/SETDOWN).read_bytes()
    original = json.loads(raw)
    access = original['down_message']['native_access']
    at = access['instruction_va']
    body, = original['functions']
    report = explain(ROOT, SETDOWN, body['va'])
    ins, = [i for i in report['sides']['native']['instructions'] if i['va'] == at]
    assert access['index_values'] == [0, 1] and any(op['kind']=='memory' and op['index']==access['index']
                                                   and op['scale']==access['scale'] for op in ins['operands'])
    hint = dict(image_sha256=original['pins']['binary_sha256'], body=body['va'], site=at,
                instruction_sha256=sha(bytes.fromhex(ins['hex'])),
                location=dict(kind='register_read', name=access['index']),
                type=dict(name='Boolean ordinal', values=access['index_values']),
                evidence=dict(path=SETDOWN, sha256=sha(raw), record='/down_message/native_access'))
    hints = dict(schema='instruction-type-hints-v1', entries=[hint])
    first = preview(ROOT, hints, {})
    second = preview(ROOT, json.loads(json.dumps(hints)), {})
    again = preview(ROOT, hints, json.loads(json.dumps(second['annotations'])))
    key = first['decisions'][0]['key']
    conflicting = {key: dict(type='manual note')}
    clash = preview(ROOT, hints, conflicting)
    assert first == second and first['decisions'][0]['status'] == 'apply'
    assert again['decisions'][0]['status'] == 'unchanged'
    assert clash['decisions'][0]['status'] == 'conflict' and clash['annotations'] == conflicting
    refused = []
    for label, poisoned in (
        ('image',dict(hint, image_sha256='0'*64)),
        ('instruction',dict(hint, site=at+1)),
        ('register',dict(hint, location=dict(kind='register_read', name='es'))),
        ('evidence',dict(hint, evidence=dict(hint['evidence'], sha256='0'*64))),
    ):
        try:
            preview(ROOT, dict(hints, entries=[poisoned]), {})
        except ValueError as error:
            refused.append(dict(case=label, reason=str(error)))
        else:
            raise AssertionError('Substituted hint passed: '+label)
    return hints, dict(first=first['decisions'][0]['status'], independent_copy=second['decisions'][0]['status'],
                       repeat=again['decisions'][0]['status'], manual_edit=clash['decisions'][0]['status'],
                       rejected=refused, source_credit=0)
