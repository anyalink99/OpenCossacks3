"""DCC path transport v3 of route 17: route 13's transport v2, also for the pinned Delphi 7.1 xpvm compiler.

Route 13's transport v2 (run-20261130-publication-13/compiler_paths_v2.py, SHA-256-pinned here and by route 13, executed
unchanged from its verified bytes) admits exactly two DCC32 identities: the manifest's Delphi 7.0 compiler and the
`bin/DCC32.EXE` row of the pinned Delphi71 manifest. Wave 13 added a third pinned toolchain, the Delphi 7.1 Update
compiler with the deterministic address-space shim (decomp/recovered/tools/Delphi71-xpvm, profile delphi71-xpvm, owner
decision Q-SYNORD4-1 = A of 2026-12-04, which requires the profile to be replayable by the whole-image installer); its
layer (synedit-load-new-style-xpvm-20261204) is compiled with it, so v2 refuses the whole-image build and that layer's
fresh verifier ('Unauthenticated DCC path transport').

v3 changes exactly two names of the loaded v2 module, nothing else:
- `identities(root)`: v2's two identities (its own Delphi71 manifest pin check included) plus the `bin/DCC32.EXE` row
  of decomp/recovered/tools/Delphi71-xpvm/manifest.json, whose bytes must equal this route's inputs-sha256.json pin and
  whose profile must be delphi71-xpvm; the three identities must differ. No other compiler passes;
- `transport_inventory(previous, root)`: v2's entries (v1's and v2's files) plus this file, refused on collision, so the
  authenticated canonical cache is keyed by the exact transport that runs.
Junctions, path identity checks, the admission check and the target run are v2's (v1's) own code.
"""
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
V2 = HERE.parent / 'run-20261130-publication-13/compiler_paths_v2.py'
V2_SHA256 = '87e474c47aeb807583efeb03ad75c6cde1e3694cbf1f18a6e5958891d2a07f41'
XPVM = 'decomp/recovered/tools/Delphi71-xpvm/manifest.json'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def load_v2():
    data = V2.read_bytes()
    require(sha(data) == V2_SHA256, 'Pinned DCC path transport v2 changed')
    module = types.ModuleType('_compiler_paths_v2_for_v3')
    module.__file__ = str(V2)
    sys.modules[module.__name__] = module
    exec(compile(data, str(V2), 'exec'), module.__dict__)
    return module


v2 = load_v2()
_v2_identities = v2.identities
_v2_transport_inventory = v2.transport_inventory


def identities(root):
    """{compiler sha256: toolchain}: v2's Delphi 7.0 and 7.1 identities plus the pinned Delphi 7.1 xpvm compiler."""
    result = dict(_v2_identities(root))
    pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    data = (Path(root) / XPVM).read_bytes()
    require(pins.get(XPVM) == sha(data), 'Delphi 7.1 xpvm manifest differs from the route pin')
    manifest = json.loads(data)
    require(manifest.get('profile') == 'delphi71-xpvm', 'Not the delphi71-xpvm toolchain manifest')
    rows = [row for row in manifest['files'] if row['path'].lower() == 'bin/dcc32.exe']
    require(len(rows) == 1, 'Delphi 7.1 xpvm manifest has no single bin/dcc32.exe row')
    require(rows[0]['sha256'] not in result, 'The xpvm compiler identity coincides with an admitted one')
    result[rows[0]['sha256']] = 'delphi71-xpvm'
    require(len(result) == 3, 'Transport v3 admits exactly three compilers')
    return result


def transport_inventory(previous, root):
    """v2's inventory entries (v1's and v2's files) plus this file, for the builder's cache context."""
    result = _v2_transport_inventory(previous, root)
    name = Path(__file__).resolve().relative_to(Path(root).resolve()).as_posix()
    require(name not in result, 'DCC transport inventory collision')
    result[name] = sha((Path(root) / name).read_bytes())
    return result


v2.identities = identities  # v2's main() and run() read these module names at call time
v2.transport_inventory = transport_inventory


def main():
    v2.main()


if __name__ == '__main__':
    main()
