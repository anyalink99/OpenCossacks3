"""Checkpoint for the 2026-11-23 run (JPEG C layer, template rounds 7-29): the standing route plus reviewed tooling.

Tooling changes: the BCC32 5.6 C-layer producer (decomp/toolchain/c3/combined_source_install.py),
preflight acceptance of recovered_c layers, the class-layout oracle and new knowledge-bank lessons; all are listed in reviewed-inputs.json.
    python decomp/experiments/run-20261123-publication/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'checkpoint-route-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_run_20261123_route', PRIOR)
route = importlib.util.module_from_spec(spec)
spec.loader.exec_module(route)
process, legacy = route.process, route.legacy
route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(route.prior.prior.prior.ROOT).as_posix()



def _with_c_layers(original):
    """The save-replay-38 role check knows only Pascal layers. Check recovered_c layers apart:
    the Pascal layers go through the original check unchanged, and every C source and the C
    layer directory must be a protected input, never a generated output."""
    import json as _json

    def generated_roles(root, manifest=None):
        manifest = _json.loads((Path(root) / 'decomp/recovered/project.json').read_bytes()) if manifest is None else manifest
        c_layers = [q for q in manifest['pascal_layers'] if q.get('origin') == 'recovered_c']
        pascal = dict(manifest, pascal_layers=[q for q in manifest['pascal_layers'] if q.get('origin') != 'recovered_c'])
        output, contract = original(root, pascal)
        protected = ['decomp/recovered/' + str(item['path']).replace(chr(92), '/') for q in c_layers for item in q['sources']]
        protected += ['decomp/recovered/' + q['source_directory'] + '/' for q in c_layers]
        if any(output(x) for x in protected):
            raise AssertionError('A recovered C input was misclassified as output')
        return output, dict(contract, recovered_c_layers=len(c_layers), recovered_c_protected_inputs=len(protected))
    generated_roles.__wrapped__ = original
    return generated_roles


def _patch_role_checks():
    import gc
    import types
    target = (ROLES := Path(route.prior.prior.prior.ROOT) / 'decomp/experiments/save-replay-38/archival_verify.py').resolve()
    patched = 0
    for obj in gc.get_objects():
        if isinstance(obj, types.ModuleType) and getattr(obj, '__file__', None) and Path(obj.__file__).resolve() == target:
            if not hasattr(obj.generated_roles, '__wrapped__'):
                obj.generated_roles = _with_c_layers(obj.generated_roles)
            patched += 1
    if not patched:
        raise RuntimeError('save-replay-38 role check not loaded: ' + str(ROLES))


_patch_role_checks()

if __name__ == '__main__':
    process.main()
