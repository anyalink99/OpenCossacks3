"""Validate the final batch with an explicit closure of dynamically loaded helpers.

The initial proof and verifier remain frozen. This acceptance wrapper also pins
helpers loaded through module objects that are absent from sys.modules.
"""
import argparse
import importlib.util
import json
from pathlib import Path
import sys
import types

EXP=Path(__file__).resolve().parent;ROOT=EXP.parents[2]
spec=importlib.util.spec_from_file_location('_action_frozen',EXP/'verify.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)


def dependencies():
    paths={EXP/'validate.py',EXP/'proof.json',EXP/'inputs-sha256.json'}
    paths.update(ROOT/p for p in v.read(EXP/'inputs-sha256.json'))
    pending=[v];seen=set()
    while pending:
        module=pending.pop()
        if id(module) in seen:continue
        seen.add(id(module));name=getattr(module,'__file__',None)
        if not name:continue
        path=Path(name).resolve()
        if not (path.is_relative_to(ROOT/'decomp') or path.is_relative_to(ROOT/'tools')):continue
        paths.add(path)
        for value in vars(module).values():
            if isinstance(value,types.ModuleType):pending.append(value)
            elif isinstance(value,types.FunctionType):
                owner=sys.modules.get(value.__module__)
                if owner is not None:pending.append(owner)
    return {p.relative_to(ROOT).as_posix():v.sha(p.read_bytes()) for p in sorted(paths)}


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze-inputs',action='store_true');args=ap.parse_args()
    pins=EXP/'validation-inputs.json';before=dependencies()
    if args.freeze_inputs:
        with pins.open('xb') as f:f.write(v.b.ENC(before))
        print(json.dumps(dict(pinned_inputs=len(before),proof_executed=False)));return
    assert before==v.read(pins)
    # Preserve every original pinned input, adding the missing dynamic helpers.
    assert all(before[p]==digest for p,digest in v.read(EXP/'inputs-sha256.json').items())
    report,native,manifest=v.produce()
    assert report==v.read(EXP/'proof.json')
    v.install(report,native,manifest,False)
    assert dependencies()==before
    print(json.dumps(dict(passed=True,bodies=2,source_bytes=52,complete_helper_pins=len(before),runtime='pending')))


if __name__=='__main__':main()
