"""Data checks v2: run-20261129-publication-12/check_data.py on a tree with source revisions.

Same steps as the publication-12 check, none dropped: the guarded physical inventory (here through the v2 wrapper
inventory.py of this directory) must total the batch's source bytes, then every declared data layer check runs, newest
overlay first, on decomp/recovered/project.json replaced by that layer's own manifest view and restored afterwards.
The only change is the view's Pascal layers: a layer check listed in views.json was frozen before the source
revisions and sees the pre-revision rows of tools/recovery_source_revision_history.py (the record is checked first by
the wrapper inventory); chunk peeling by each layer's prior_manifest is unchanged and must leave the Pascal layers
alone. A publication route calls main(batch) with its own batch.json (data_overlays, layer_checks, source_bytes).
"""
import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PROJECT = ROOT / 'decomp/recovered/project.json'
if str(ROOT / 'tools') not in sys.path:
    sys.path.insert(0, str(ROOT / 'tools'))
import recovery_source_revision_history as history  # noqa: E402

require = history.require


def read(path):
    return (ROOT / path).read_bytes()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main(batch_path, inventory=None):
    batch = json.loads(Path(batch_path).read_bytes())
    inventory = Path(inventory or ROOT / '.local/source-revision-views/data-physical').resolve()
    wrapper = load('_source_revision_views_inventory', HERE / 'inventory.py')
    views = wrapper.Views()

    def run(path, *args):
        subprocess.run([sys.executable, str(path), *map(str, args)], cwd=ROOT, check=True)

    run(HERE / 'inventory.py', '--output', inventory)
    with (inventory / 'summary.json').open(encoding='utf-8') as stream:
        total = json.load(stream)['primary_metric']['numerator']
    require(total == batch['source_bytes'], f'Installed physical ownership {total} differs from the batch')
    original = PROJECT.read_bytes()
    current = json.loads(original)
    record = history.load_record(read)
    history.check_record(read, current, record)
    checked = []
    with tempfile.TemporaryDirectory(dir=ROOT / '.local', prefix='data-revision-views-') as work:
        previous = Path(work) / 'complete.json'
        os.replace(PROJECT, previous)
        try:
            for name in reversed(batch['data_overlays']):
                experiment = ROOT / 'decomp/experiments' / name
                if name in views.cut:
                    first = views.cut[name]
                else:
                    require(len(record['revisions']) == views.views['recorded_revisions'],
                            f'{name} is not listed in views.json and revisions were recorded after it')
                    first = len(record['revisions'])
                view = history.pre_revision_manifest(current, record, first)
                with PROJECT.open('w', encoding='utf-8', newline='\n') as stream:
                    json.dump(view, stream, separators=(',', ':'), ensure_ascii=False)
                for command in batch['layer_checks'][name]:
                    script, *args = command
                    run(experiment / script, *[inventory if value == '{inventory}' else value for value in args])
                module = load('peel_' + name.replace('-', '_'), experiment / 'physical.py')
                peeled = module.prior_manifest(read, view)
                require(peeled['pascal_layers'] == view['pascal_layers'], name + ' peels Pascal layers')
                current = dict(peeled, pascal_layers=current['pascal_layers'])
                checked.append(dict(overlay=name, revisions_undone=len(record['revisions']) - first))
        finally:
            os.replace(previous, PROJECT)
    require(hashlib.sha256(PROJECT.read_bytes()).digest() == hashlib.sha256(original).digest(),
            'project.json was not restored')
    print(json.dumps(dict(passed=True, source_bytes=total, overlays=checked)), flush=True)
    return checked


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--batch', type=Path, required=True,
                        help='batch.json with data_overlays, layer_checks and the expected source_bytes of this tree')
    parser.add_argument('--inventory', type=Path)
    args = parser.parse_args()
    main(args.batch, args.inventory)
