"""Canonical input audit of installed Pascal layers, as the checkpoint builder sees them.

    python tools/d7_lifter/audit_inputs.py [MODULE ...]

The checkpoint builder (validation-cache-54) inventories every project input before and after the
whole-image build. A layer it cannot classify (`inputs.compiler` raises Unsupported, e.g. a string
literal that reads like `uses X in 'file'`) is built uncached, and the compiler's side outputs next to
its sources then count as changed inputs: the build is refused at the very end of a long validation.
This runs the same classification on the named layers (default: every game-template layer) in a few
seconds and exits non-zero on any refusal. Discovery tooling only; it changes nothing.
"""
import importlib
import json
from pathlib import Path
import sys
import types

ROOT = Path(__file__).resolve().parents[2]


def load_inputs():
    package = ROOT / 'decomp/experiments/validation-cache-54'
    module = types.ModuleType('vc54_audit')
    module.__path__ = [str(package)]
    sys.modules['vc54_audit'] = module
    return importlib.import_module('vc54_audit.inputs')


def main(modules):
    inputs = load_inputs()
    project = ROOT / 'decomp/recovered'
    manifest = json.loads((project / 'project.json').read_bytes())
    wanted = (lambda name: name in modules) if modules else (lambda name: 'game-template-bodies-' in name)
    layers = [layer for layer in manifest['pascal_layers'] if wanted(layer.get('module', ''))]
    missing = set(modules) - {layer.get('module') for layer in layers}
    refused = []
    for layer in layers:
        try:
            inputs.compiler(project, layer, {})
        except Exception as error:  # the builder's Unsupported (and any other refusal)
            refused.append((layer.get('module'), f'{type(error).__name__}: {error}'))
    for module, why in refused:
        print(f'{module}: {why}', file=sys.stderr)
    for module in sorted(missing):
        print(f'{module}: not installed in project.json', file=sys.stderr)
    print(json.dumps({'layers': len(layers), 'refused': len(refused) + len(missing), 'passed': not refused and not missing}))
    return 1 if refused or missing else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
