"""Absolute fixup sites of the installed C layers, from a fresh compile of their sources.

`absolute_sites(root)` compiles every recovered_c layer of the project with its pinned
Borland compiler (the same functions the mixed build uses) and returns the set of addresses
whose 32-bit fields the OMF replay fixed up as absolute (segment-relative) addresses. The
PE relocation table must carry a HIGHLOW word for each of them.
"""
import json
from pathlib import Path
import sys


def absolute_sites(root):
    root = Path(root)
    sys.path.insert(0, str(root / 'decomp/toolchain/c3'))
    sys.path.insert(0, str(root / 'decomp/experiments/fixed-map-bindings-127'))
    import combined_source_install as bcc56
    import zlib104_source_install as bcc50
    manifest = json.loads((root / 'decomp/recovered/project.json').read_bytes())
    project = root / 'decomp/recovered'
    sites = set()
    for layer in manifest.get('pascal_layers', ()):
        if layer.get('origin') != bcc56.C_ORIGIN:
            continue
        details = {}
        if layer.get('compiler_profile') == bcc50.PROFILE:
            bcc50.compile_layer(project, layer, details=details)
        else:
            bcc56.compile_c_layer(project, layer, details=details)
        sites.update(details['absolute'])
    return sites


if __name__ == '__main__':
    found = absolute_sites(Path(__file__).resolve().parents[3])
    print(len(found))
