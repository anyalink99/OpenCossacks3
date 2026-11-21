"""Recompile the archived benchmark's carrier recipes using the existing pinned Delphi producer."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import importlib.util
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'tools'))
from project_manifest import load


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True, help='A new private workspace')
    parser.add_argument('--workers', type=int, choices=(1,2), default=2)
    parser.add_argument('--seed', action='append', default=[], help='Rebuild only the named recipe(s)')
    args = parser.parse_args()
    corpus = json.loads((HERE/'evidence.json').read_bytes())['carriers']
    if args.seed:
        requested=set(args.seed)
        corpus=[entry for entry in corpus if entry['seed'] in requested]
        if {entry['seed'] for entry in corpus}!=requested:
            raise ValueError('Unknown archived carrier recipe')
    project = load(ROOT/'decomp/recovered')
    layers = {layer['module']:layer for layer in project['pascal_layers'] if 'module' in layer}
    spec = importlib.util.spec_from_file_location('scan_benchmark_producer', HERE.parent/'delphi-file-dialog-20261120/verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.RTL, '_scan_benchmark_pinned_compiler')
    args.out.mkdir(parents=True, exist_ok=False)

    def build(entry):
        layer = layers[entry['seed']]
        settings = {k:v for k,v in layer.items() if k not in ('functions','module','claim','skipped')}
        folder = args.out/entry['workspace']
        shared.compile_owned(helper, folder, settings)
        print(entry['seed'], flush=True)

    with ThreadPoolExecutor(max_workers=args.workers) as pool:
        list(pool.map(build, corpus))


if __name__ == '__main__':
    main()
