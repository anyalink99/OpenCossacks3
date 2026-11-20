"""Compare every materialized Pascal job against the frozen cache54 inventory."""
import json
from pathlib import Path
import sys

import compiler_inventory


def compare_project(root):
    sys.path.insert(0, str(root/'decomp/toolchain/c3'))
    from fixed_image_cached import backend
    project = root/'decomp/recovered'
    manifest = json.loads((project/'project.json').read_bytes())
    original_scan, indexed_scan = {}, {}
    accepted = rejected = 0

    def evaluate(function, *args):
        try:
            return function(*args)
        except backend.inputs.Unsupported as error:
            return str(error)

    for job in [manifest['pascal'], *manifest['pascal_layers']]:
        previous = evaluate(backend.inputs.compiler, project, job, original_scan)
        current = evaluate(compiler_inventory.compiler, backend.inputs, project, job, indexed_scan)
        if previous != current:
            raise ValueError('Compiler inventory differs: ' + job['source_directory'])
        if isinstance(current, str):
            rejected += 1
        else:
            accepted += 1
    return dict(matched_jobs=accepted, matching_refusals=rejected)


if __name__ == '__main__':
    print(json.dumps(compare_project(Path(__file__).resolve().parents[3])))
