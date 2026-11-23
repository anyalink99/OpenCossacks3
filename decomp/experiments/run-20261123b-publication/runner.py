"""Checkpoint for template rounds 30-37 and the extended Delphi 7 lifter: the 2026-11-23 run route.

Same route and checks as run-20261123-publication. Reviewed transitions since that publish: the
coverage map page and README (milestone note, title), the README chart generators
(preview.py, plot.py: titles without the game name), new knowledge-bank lessons, and the new
Delphi 7 lifter in tools/d7_lifter (discovery only; credit comes from each round's build/verify); listed with their
before/after blobs in reviewed-inputs.json.
    python decomp/experiments/run-20261123b-publication/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'checkpoint-route-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_run_20261123b_route', PRIOR)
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


def _census_with_c_layers(original, module):
    """generated_output counts every non-stock layer as Pascal; the build report counts recovered_c
    layers separately (c_recompiled_bodies/bytes). Keep every original check for the Pascal and
    stock layers and require the C counters to equal the C layers exactly."""
    import json as _json

    def generated_output(root, report=None):
        manifest = _json.loads((Path(root) / 'decomp/recovered/project.json').read_bytes())
        c_layers = [q for q in manifest['pascal_layers'] if q.get('origin') == 'recovered_c']
        if not c_layers:
            return original(root, report)
        report = _json.loads((Path(root) / module.GENERATED_REPORT).read_bytes()) if report is None else report
        output = Path(root) / 'decomp/recovered/build/cossacks.exe'
        assert report['whole_file_byte_exact'] is True and report['source_edits_allowed'] is False
        assert report['sha256'] == manifest['original_sha256'] == module.sha(output.read_bytes())
        assert report['size'] == manifest['original_size'] == output.stat().st_size
        assert Path(report['output']).resolve() == output.resolve()
        assert report['tool']['sha256'] == manifest['nasm_sha256']
        assert report['assembly_chunks_built'] == len(manifest['chunks'])
        settings = ([manifest['pascal']] if manifest.get('pascal') else []) + manifest['pascal_layers']
        source = [q for layer in settings if layer.get('origin') not in ('stock_dcu', 'recovered_c') for q in layer['functions']]
        stock = [q for layer in settings if layer.get('origin') == 'stock_dcu' for q in layer['functions']]
        c_rows = [q for layer in c_layers for q in layer['functions']]
        for key, expected in [('pascal_recompiled_bodies', len(source)), ('pascal_recompiled_bytes', sum(q['size'] for q in source)),
                              ('stock_dcu_linked_bodies', len(stock)), ('stock_dcu_linked_bytes', sum(q['size'] for q in stock)),
                              ('c_recompiled_bodies', len(c_rows)), ('c_recompiled_bytes', sum(q['size'] for q in c_rows))]:
            assert report['coverage'][key] == expected, ('Generated build census changed', key)
        return {'role': 'generated output, not an immutable historical input', 'sha256': report['sha256'], 'size': report['size'],
                'source_bodies': len(source), 'source_full_bytes': sum(q['size'] for q in source), 'stock_bodies': len(stock),
                'c_bodies': len(c_rows), 'c_full_bytes': sum(q['size'] for q in c_rows), 'whole_file_byte_exact': True}
    generated_output.recovered_c_census = True
    return generated_output


def _patch_role_checks():
    import gc
    import types
    target = (ROLES := Path(route.prior.prior.prior.ROOT) / 'decomp/experiments/save-replay-38/archival_verify.py').resolve()
    patched = 0
    for obj in gc.get_objects():
        if isinstance(obj, types.ModuleType) and getattr(obj, '__file__', None) and Path(obj.__file__).resolve() == target:
            if not hasattr(obj.generated_roles, '__wrapped__'):
                obj.generated_roles = _with_c_layers(obj.generated_roles)
            if not getattr(obj.generated_output, 'recovered_c_census', False):
                obj.generated_output = _census_with_c_layers(obj.generated_output, obj)
            patched += 1
    if not patched:
        raise RuntimeError('save-replay-38 role check not loaded: ' + str(ROLES))


_patch_role_checks()

if __name__ == '__main__':
    process.main()
