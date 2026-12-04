"""Write or check absorption-views.json (inventory v5-absorption) for the current tree.

    python decomp/experiments/source-absorption-views-20261204/views.py list
    python decomp/experiments/source-absorption-views-20261204/views.py add --first-layer MODULE --basis TEXT [--exclude NAME ...]

`list` prints the storage adapters of the inventory chain (the frozen inventory's storage_adapters on the current
manifest; nothing is run but the chain's own prior_manifest steps) and the absorbing layers. `add` appends one group for
the absorbing layer MODULE: every adapter of the chain that no earlier group lists and that is not excluded (adapters
registered after that absorbing layer was installed), and sets absorbing_layers to the current count. Run it when the
absorbing round is installed, before any new adapter is registered, as the views.json groups of the source revisions.
"""
import argparse
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
FILE = HERE / 'absorption-views.json'
FROZEN = ROOT / 'decomp/experiments/native-index-audit-20261116/physical/inventory.py'
FIELD = 'source_absorption'
MEANING = ('Storage adapters of the guarded inventory chain frozen before source absorptions (tools/'
           'recovery_source_absorption.py). Each group sees the manifest with every absorbing layer from first_layer '
           'onwards undone (pre_absorption_manifest), as its manifest argument and as the stored manifest files. An '
           'adapter outside every group sees the current manifest, and only while the manifest holds exactly '
           'absorbing_layers absorbing layers.')


def read(path):
    return (ROOT / path).read_bytes()


def chain():
    manifest = json.loads(read('decomp/recovered/project.json'))
    spec = importlib.util.spec_from_file_location('_frozen_inventory_for_absorption_views', FROZEN)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    names = [name for name, _ in module.storage_adapters(manifest, read)]
    absorbing = [q.get('module') for q in manifest['pascal_layers'] if FIELD in q]
    return names, absorbing


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = parser.add_subparsers(dest='action', required=True)
    sub.add_parser('list')
    add = sub.add_parser('add')
    add.add_argument('--first-layer', required=True)
    add.add_argument('--basis', required=True)
    add.add_argument('--exclude', nargs='*', default=[])
    args = parser.parse_args()
    names, absorbing = chain()
    if args.action == 'list':
        print(json.dumps(dict(adapters=names, absorbing_layers=absorbing), indent=1))
        return
    if len(set(names)) != len(names):
        raise ValueError('The chain lists an adapter twice')
    if args.first_layer not in absorbing:
        raise ValueError('Not an absorbing layer: ' + args.first_layer)
    views = json.loads(FILE.read_bytes()) if FILE.exists() else dict(schema=1, meaning=MEANING, absorbing_layers=0,
                                                                         groups=[])
    listed = {n for g in views['groups'] for n in g['adapters']}
    if any(g['first_layer'] == args.first_layer for g in views['groups']):
        raise ValueError('A group already starts at ' + args.first_layer)
    unknown = set(args.exclude) - set(names)
    if unknown:
        raise ValueError('Excluded adapters not in the chain: ' + ', '.join(sorted(unknown)))
    group = [n for n in names if n not in listed and n not in args.exclude]
    if not group:
        raise ValueError('No adapter to list')
    views['groups'].append(dict(first_layer=args.first_layer, basis=args.basis, adapters=sorted(group)))
    views['absorbing_layers'] = len(absorbing)
    FILE.write_text(json.dumps(views, indent=1) + '\n', encoding='utf-8', newline='\n')
    print(json.dumps(dict(written=FILE.relative_to(ROOT).as_posix(), group_adapters=len(group),
                          absorbing_layers=len(absorbing))))


if __name__ == '__main__':
    main()
