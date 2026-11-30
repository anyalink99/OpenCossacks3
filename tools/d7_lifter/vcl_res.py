"""Official VCL resource files of the compiler library as pinned layer inputs.

Owner decision 2026-11-30: the official Delphi VCL resources CONTROLS.RES, BUTTONS.RES and EXTDLGS.RES (their 26
resource payloads are byte-identical in the game's .rsrc) live in tools/Delphi7/lib and tools/Delphi71/lib, so units
that use Controls/Forms/Buttons/ExtDlgs link in a round's library. `with_res(settings)` returns a copy of a layer's
compiler set whose `libraries` also pins these files (path in the layer's library directory, SHA-256), so the
whole-image installer checks them like every DCU. Paths keep the settings' style (project-relative or absolute).
"""
import copy
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
NAMES = ('BUTTONS.RES', 'CONTROLS.RES', 'EXTDLGS.RES')


def with_res(settings):
    out = copy.deepcopy(settings)
    lib = str(out['library_directory']).replace('\\', '/').rstrip('/')
    base = Path(lib) if Path(lib).is_absolute() else ROOT / 'decomp/recovered' / lib
    have = {Path(str(row['path'])).name.upper() for row in out.get('libraries', [])}
    for name in NAMES:
        if name in have:
            continue
        f = base / name
        if not f.is_file():
            raise ValueError('Missing VCL resource ' + str(f))
        path = str(f) if Path(lib).is_absolute() else lib + '/' + name
        out.setdefault('libraries', []).append(dict(path=path, sha256=hashlib.sha256(f.read_bytes()).hexdigest()))
    return out
