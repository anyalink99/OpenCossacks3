"""Replay this experiment's frozen proof on the canonical LF checkout (precedent: zlib-104/verify_checkpoint.py).

verify.py's last check compares its input hashes with the frozen inputs-sha256.json. That file was written in a Windows
working tree whose three fast-script IDR evidence maps below carry CRLF line endings, while Git holds them with LF and
.gitattributes has no entry for them: a fresh checkout (the validator's detached worktree, core.autocrlf=input) has the
committed LF bytes and verify.py refuses ('Different frozen ... inputs') although nothing changed but line endings.

This wrapper changes no check of verify.py and adds these: each map must be exactly the committed LF bytes (SHA-256
pinned here) or their CRLF form, and the frozen pin must be the SHA-256 of that CRLF form. For the run of the unchanged
verify.py (in this process, so a DCC transport that runs this file stays active) the maps hold the CRLF form; the
original bytes are written back byte for byte afterwards, also on failure.
"""
import hashlib
import json
import os
from pathlib import Path
import runpy
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
MAPS = {  # committed (LF) bytes of the maps the frozen pins hold in their CRLF form
    'decomp/experiments/fast-script-98ad/native-idr-evidence.map':
        'ce64298282734e20cd29ba75566eb1ddfb9aa9fe4c514a7f471625379260c318',
    'decomp/experiments/fast-script-98af/native-idr-evidence.map':
        '660df624ec0df5dfca76f2a309b06620573f6279a711bb5b2392d72ca54ec8ba',
    'decomp/experiments/fast-script-98ag/native-idr-evidence.map':
        'c6e73b3b29eb7a969125bfd150ef9a87293dd8df49e6dd9f182fc574b7fac294',
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write(path, data):
    with path.open('wb') as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())


def windows_forms():
    """{path: (bytes now, CRLF form)} after the canonical and frozen-pin checks."""
    pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    result = {}
    for name, committed in MAPS.items():
        path = ROOT / name
        data = path.read_bytes()
        canonical = data.replace(b'\r\n', b'\n')
        require(sha(canonical) == committed and b'\r' not in canonical, 'Canonical IDR evidence map changed: ' + name)
        windows = canonical.replace(b'\n', b'\r\n')
        require(data in (canonical, windows), 'Mixed line endings in ' + name)
        require(pins.get(name) == sha(windows), 'Frozen pin is not the CRLF form of the canonical map: ' + name)
        result[path] = (data, windows)
    return result


def main():
    require(len(sys.argv) == 1, 'verify_checkpoint.py only re-checks the frozen result (install with verify.py)')
    forms = windows_forms()
    try:
        for path, (data, windows) in forms.items():
            if data != windows:
                write(path, windows)
        sys.argv = [str(HERE / 'verify.py'), *sys.argv[1:]]
        runpy.run_path(str(HERE / 'verify.py'), run_name='__main__')
    finally:
        for path, (data, _) in forms.items():
            if path.read_bytes() != data:
                write(path, data)


if __name__ == '__main__':
    main()
