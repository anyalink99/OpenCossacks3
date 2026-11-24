"""Exact manifest transition and byte-level verification for Delphi VMT relocations."""
from pathlib import Path
import hashlib
import json
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PACKAGE = HERE.parent / "vmt-relocation-records-20261124"
BASELINE_CHUNKS = "54db5303ba1eea8741ab8393cb7b8e1f30484998e628ffc6cdcf81dc39e91197"


def digest(chunks):
    return hashlib.sha256(json.dumps(chunks, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def split_chunks(chunks):
    proof = json.loads((PACKAGE / "proof.json").read_bytes())
    if not chunks or chunks[-1] != proof["chunk"] or digest(chunks[:-1]) != BASELINE_CHUNKS:
        raise ValueError("Unreviewed relocation producer transition")
    return chunks[:-1]


def verify_transition(old, new):
    if split_chunks(new) != old:
        raise ValueError("Changed a previously accepted producer")


def check_pins():
    pins = json.loads((PACKAGE / "inputs-sha256.json").read_bytes())
    for name, expected in pins.items():
        # The proof pins repository bytes, independently of worktree EOL conversion.
        raw = subprocess.check_output(["git", "cat-file", "blob", "HEAD:" + name], cwd=ROOT)
        if hashlib.sha256(raw).hexdigest() != expected or (ROOT / name).read_bytes() != raw:
            raise ValueError("Pinned input changed: " + name)
