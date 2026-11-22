"""Check the committed repository-relative pin format for this batch."""
import json
from pathlib import Path


PACKAGES = {
    'delphi-extctrls-record-finalization-20261122',
    'delphi-ini-typinfo-lifecycle-20261122',
    'delphi-psapi-20261122',
    'delphi-registry-close-lifecycle-20261122',
    'library-ansi-storage-20261122',
    'paired-library-counters-20261122',
    'pascal-string-operand-storage-20261122',
    'synedit-command-name-storage-20261122',
    'synedit-keycmds-finalization-20261122',
    'synedit-tnt-counter-finalization-20261122',
}
DATA_PACKAGES = {
    'library-ansi-storage-20261122',
    'pascal-string-operand-storage-20261122',
    'synedit-command-name-storage-20261122',
}


def extend(original, safe_file, sha, require):
    def pins(root, script, tracked, checked=None):
        path = Path(script)
        prefix = path.parent.as_posix()
        if path.name != 'verify.py' or prefix not in {f'decomp/experiments/{name}' for name in PACKAGES}:
            return original(root, script, tracked, checked)
        manifest = f'{prefix}/inputs-sha256.json'
        require(manifest in tracked and script in tracked, 'Uncommitted verifier or pin inventory: ' + script)
        raw = safe_file(root, manifest, checked).read_bytes()
        entries = json.loads(raw)
        require(isinstance(entries, dict) and script in entries, 'Verifier absent from its pinned inputs: ' + script)
        if path.parent.name in DATA_PACKAGES:
            report = f'{prefix}/proof.json'
            require(report in tracked and json.loads(safe_file(root, report, checked).read_bytes())['inputs'] == entries,
                    'Data proof differs from its committed input inventory: ' + script)
        for name, expected in entries.items():
            require(name in tracked and sha(safe_file(root, name, checked).read_bytes()) == expected,
                    'Proof pin mismatch: ' + name)
        return dict(manifest=manifest, sha256=sha(raw), count=len(entries))
    return pins
