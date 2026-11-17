"""Readonly historical-case replay; source mutations use a temporary fixture."""
import argparse
import copy
import json
from pathlib import Path
import statistics
import tempfile
import time

import prepare as p


def trial(name, expected, callback):
    start = time.perf_counter()
    try:
        result = callback()
        code = 'ready'
        detail = None
    except p.Refusal as error:
        result, code, detail = None, error.code, error.detail
    assert code == expected, (name, code, expected)
    return dict(case=name, expected=expected, outcome=code, seconds=time.perf_counter()-start,
                detail=detail, result=result)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output-name',default='preparation-pilot.json')
    args=parser.parse_args()
    assert args.output_name and Path(args.output_name).name==args.output_name
    assert not any(c in args.output_name for c in ':\\/') and args.output_name.endswith('.json')
    recipe = p.read(p.HERE/'action-dispatch.json')
    pins = p.read(p.ROOT/recipe['pins']['path'])
    protected = {name:p.sha(p.safe(p.ROOT,name)) for name in pins}
    rows = [trial('accepted-action-preparation', 'ready', lambda:p.check(p.ROOT,recipe)) for _ in range(5)]
    original = copy.deepcopy(recipe)
    original['verifier'] = original['verifier'].replace('validate.py','verify.py')
    original['pins']['path'] = original['pins']['path'].replace('validation-inputs.json','inputs-sha256.json')
    rows.append(trial('original-incomplete-helper-pins','missing_helper_pins',lambda:p.check(p.ROOT,original)))
    legacy = copy.deepcopy(recipe);legacy['checkpoint']='process123'
    rows.append(trial('incompatible-checkpoint-pin-contract','checkpoint_pin_contract',lambda:p.check(p.ROOT,legacy)))
    with tempfile.TemporaryDirectory(prefix='preparation-fixture-') as directory:
        root=Path(directory).resolve()
        for name in recipe['carrier']['sources']:
            path=root/name;path.parent.mkdir(parents=True,exist_ok=True)
            path.write_bytes((p.ROOT/name).read_bytes())
        entry=root/recipe['carrier']['entry']
        entry.write_bytes(entry.read_bytes().replace(b'..\\pascal-fast-classes-103\\Classes.pas',
                                                   b'../pascal-fast-classes-103/Classes.pas'))
        changed=dict(pins);changed[recipe['carrier']['entry']]=p.sha(entry)
        rows.append(trial('original-forward-slash-path','dcc_path_separator',
                          lambda:p.source_paths(root,recipe,changed)))
    assert all(p.sha(p.safe(p.ROOT,name))==digest for name,digest in protected.items())
    ready=[row['seconds'] for row in rows if row['outcome']=='ready']
    report=dict(schema=1, trials=rows, accepted_preparation_seconds=dict(
        median=statistics.median(ready),minimum=min(ready),maximum=max(ready)),
        compiler_invocations=0, producer_invocations=0, source_credit=0,
        pinned_inputs_unchanged=True,
        tool_sha256=p.sha(p.HERE/'prepare.py'), recipe_sha256=p.sha(p.HERE/'action-dispatch.json'),
        pilot_sha256=p.sha(Path(__file__)),
        limitations=['Replay of known failures, no fresh recovery-throughput comparison.',
                     'Imported helper closure only; later runtime loads require explicit pins and full proof.',
                     'Pin compatibility does not certify whole-tree checkpoint readiness.',
                     'Source path replay uses an isolated copied fixture; frozen source and pins remain untouched.'])
    destination=p.ROOT/'.local'/args.output_name
    assert destination.parent.resolve()==destination.parent
    with destination.open('x',encoding='utf-8') as stream:
        json.dump(report,stream,indent=2);stream.write('\n')
    print(json.dumps(dict(passed=True,trials=len(rows),median_seconds=statistics.median(ready),
                         compiler_invocations=0,report=destination.relative_to(p.ROOT).as_posix())))


if __name__=='__main__':
    main()
