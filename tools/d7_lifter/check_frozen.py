"""Refuse when a file pinned by a frozen template round has changed since its proof.

Every game-template round pins its inputs (README, build.py, sources) in `inputs-sha256.json`.
Editing such a file after the round was frozen makes the publication checkpoint refuse with
`Proof pin mismatch` only after a long setup. This check runs in a second and is called by
finalize.sh before a new round is claimed; corrections belong in a later README (for example the
publication README), never in a frozen round.

    python tools/d7_lifter/check_frozen.py
"""
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def committed_as_is(path):
    """True when the file's bytes equal its blob at HEAD (a file committed with CRLF stays CRLF in every
    checkout, so its pin matches; only CRLF introduced by the working copy breaks the pin)."""
    import subprocess
    rel = path.relative_to(ROOT).as_posix()
    blob = subprocess.run(['git', 'show', f'HEAD:{rel}'], cwd=ROOT, capture_output=True)
    return blob.returncode == 0 and blob.stdout == path.read_bytes()


def main():
    bad = []
    pins = sorted((ROOT / 'decomp/experiments').glob('game-template-bodies-*/inputs-sha256.json'))
    for pin in pins:
        for rel, digest in json.loads(pin.read_bytes()).items():
            path = ROOT / 'decomp' / rel
            if not path.is_file():
                bad.append((pin.parent.name, rel, 'missing'))
            elif hashlib.sha256(path.read_bytes()).hexdigest() != digest:
                bad.append((pin.parent.name, rel, 'changed'))
            elif b'\r\n' in path.read_bytes() and path.suffix in ('.py', '.md', '.pas', '.dpr', '.json') \
                    and not committed_as_is(path):
                bad.append((pin.parent.name, rel, 'has CRLF line ends (Git commits LF: the pin will not match a checkout)'))
    for round_, rel, why in bad:
        print(f'{round_}: {rel} {why} since the round was frozen', file=sys.stderr)
    print(json.dumps({'rounds': len(pins), 'passed': not bad}))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
