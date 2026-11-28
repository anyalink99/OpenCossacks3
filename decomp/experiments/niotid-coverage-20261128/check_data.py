"""Replay each new data verifier at its authenticated manifest revision.

All code, assembly, source declarations and the generated whole-image checkpoint stay
on the final commit. Only the sharded manifest's materialized view is projected onto
the predecessor for a verifier that predates a newer data layer.
"""
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
PROJECT=ROOT/'decomp/recovered/project.json'


def read(path):
    return (ROOT/path).read_bytes()


def main():
    batch=json.loads((HERE/'batch.json').read_bytes())
    directory=ROOT/'.local'
    with tempfile.TemporaryDirectory(dir=directory,prefix='data28ni-') as work:
        work=Path(work)
        def run(path,*args):
            subprocess.run([sys.executable,str(path),*map(str,args)],cwd=ROOT,check=True)
        inventory=ROOT/'.local/coverage28ni/physical'
        run(HERE.parent/'native-index-audit-20261116/physical/inventory.py','--output',inventory)
        with (inventory/'summary.json').open(encoding='utf-8') as f:
            total=json.load(f)['primary_metric']['numerator']
        spec=importlib.util.spec_from_file_location('primary_metric', HERE.parent/'drm-free-reference-20261127/verify.py')
        primary=importlib.util.module_from_spec(spec)
        spec.loader.exec_module(primary)
        if primary.metric(inventory,primary.TARGET['primary']['size'])!=batch['source_bytes']:
            raise ValueError('DRM-free source ownership differs from the publication batch')
        if total!=batch['source_bytes']:
            raise ValueError('Installed physical ownership differs from the publication batch')
        previous=work/'complete.json'
        view=json.loads(PROJECT.read_bytes())
        os.replace(PROJECT,previous)
        try:
            for name in reversed(batch['data_overlays']):
                exp=HERE.parent/name
                with PROJECT.open('w',encoding='utf-8',newline='\n') as f:
                    json.dump(view,f,separators=(',',':'),ensure_ascii=False)
                for command in batch['layer_checks'][name]:
                    script,*args=command
                    run(exp/script,*[inventory if value=='{inventory}' else value for value in args])
                spec=importlib.util.spec_from_file_location('peel_'+name.replace('-','_'),exp/'physical.py')
                module=importlib.util.module_from_spec(spec)
                spec.loader.exec_module(module)
                view=module.prior_manifest(read,view)
        finally:
            os.replace(previous,PROJECT)
    print('Checked physical inventory and all declared data transitions',flush=True)


if __name__=='__main__':
    main()
