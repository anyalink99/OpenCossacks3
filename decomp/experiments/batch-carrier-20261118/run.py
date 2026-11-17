"""Bounded action-batch adapter: fresh compile -> observation -> unchanged proof."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import time
import uuid

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from observe import observe, inspect_image, require


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    return module


def main():
    argparse.ArgumentParser(description=__doc__).parse_args()
    require(not sys.flags.optimize, 'Assertions must be enabled')
    prep = load('_carrier_preparation', ROOT/'decomp/experiments/batch-preparation-20261118/prepare.py')
    recipe = prep.read(ROOT/'decomp/experiments/batch-preparation-20261118/action-dispatch.json')
    prep.check(ROOT,recipe)
    validation = load('_carrier_acceptance', ROOT/recipe['verifier'])
    v = validation.v
    manifest = v.read(ROOT/'decomp/recovered/project.json')
    cfg = v.b.settings(manifest)
    inputs = dict(v.read(ROOT/recipe['pins']['path']))
    for path in [HERE/'run.py',HERE/'observe.py',ROOT/'decomp/recovered/project.json',
                 ROOT/recipe['pins']['path'],ROOT/'decomp/experiments/batch-preparation-20261118/prepare.py',
                 ROOT/'decomp/experiments/batch-preparation-20261118/action-dispatch.json']:
        inputs[path.relative_to(ROOT).as_posix()] = prep.sha(path)
    for path in [cfg['compiler'], *[r['path'] for r in cfg['libraries']+cfg['compiler_support']]]:
        path = Path(path)
        inputs[path.relative_to(ROOT).as_posix()] = prep.sha(path)
    fingerprint = lambda: {name:prep.sha(prep.safe(ROOT,name)) for name in inputs}
    require(fingerprint() == inputs, 'Preparation inputs differ')
    native, _, _, _ = v.b.base.p.inputs()
    archive = ROOT/'.local/carrier-inspection'/uuid.uuid4().hex
    archive.mkdir(parents=True)
    save = lambda name,value: (archive/name).write_text(json.dumps(value,indent=2)+'\n',encoding='utf-8')
    save('inputs.json',inputs)
    observations = []

    def inspect(carrier, project, settings):
        start = time.perf_counter()
        compiled = inspect_image(carrier,[{'class':'TBasicAction','virtual_offsets':[68]},
            {'class':'TActionLayout','properties':True}],v.b.base.meta.vmts,v.image_bytes)
        original = inspect_image(native,[{'class':'TBasicAction','virtual_offsets':[68]},
            {'class':'TAction','properties':True}],v.b.base.meta.vmts,v.image_bytes)
        report = dict(schema=1,compiled=compiled,native=original,source_credit=0,
            establishes_native_identity=False,proof_passed=False,
            observation_seconds=time.perf_counter()-start,
            carrier_sha256=hashlib.sha256(bytes(carrier.__data__)).hexdigest(),
            artifact_directory=project.relative_to(ROOT).as_posix(),
            note='Observed metadata before frozen assertions. Callback register ABI and ownership require the subsequent strict proof.')
        save('inspection.json',report)
        observations.append(report)
        print('Layout observed before proof: base sizes '+str(compiled[0]['instance_size'])+'/'+
              str(original[0]['instance_size'])+'; probe size '+str(compiled[1]['instance_size']),flush=True)

    start = time.perf_counter()
    observer = None
    passed = False
    try:
        with observe(v.b.base.carrier_compile, inspect, fingerprint) as observer:
            # Original acceptance logic and every frozen check run unchanged.
            validation.main()
        require(fingerprint() == inputs, 'Inputs changed during proof')
        passed = True
    finally:
        save('result.json',dict(passed=passed,seconds=time.perf_counter()-start,
            compiler_invocations=observer.calls if observer else 0,
            compiler_seconds=observer.compile_seconds if observer else None,
            inspection_available_before_proof=bool(observations),source_credit=0,
            same_fresh_carrier=True if passed else None,
            frozen_proof_sha256=prep.sha(ROOT/'decomp/experiments/action-dispatch-20261117/proof.json')))
    print(json.dumps(dict(passed=True,compiler_invocations=1,source_credit=0,
                         archive=archive.relative_to(ROOT).as_posix())))


if __name__=='__main__':
    main()
