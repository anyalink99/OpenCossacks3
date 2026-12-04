"""Source revision history v6: record v5's tool with the Git manifests of the build shared layer by layer (memory).

Record v5 (tools/recovery_source_revision_history_v5.py, SHA-pinned here and executed from its verified bytes, unchanged;
it pins record v4 -> v3 -> v2 -> v1) builds the record by loading the full project manifest of the parent and of the
round commit of EVERY recorded revision (record v3's ``_build``, cached per commit). One manifest is ~1 GB of Python
objects (1,500+ Pascal layers); with 68 revisions the build reached a 29 GB working set (wave 13, 2026-12-04 23:4x) and
had to be killed.

Record v6 changes nothing but memory: during ``build`` the ``project_manifest.load_git`` that record v3's ``_build``
imports returns the same manifest value, with every Pascal layer that is equal (same JSON, sorted keys) to a layer
already loaded replaced by that earlier, equal object. Layers that differ stay separate. The values the build reads are
therefore identical; record v3's own guards still apply unchanged (record v1 and the stored record v2 rows must be
reproduced exactly), and ``check`` is record v5's (unchanged) on the working tree. No rule, row, proof or byte check
changes. Coordinator decision (standing rule, 2026-12-04): versioned tool on the SHA-pinned v5, no check weakened.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import types

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

V5_PATH = HERE / 'recovery_source_revision_history_v5.py'
V5_SHA256 = '5d90a769bac2bef44aa897da1aa9b9939c657d9eebc1761ba5cb1af53695d9ca'


def _load_v5():
    data = V5_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V5_SHA256:
        raise ValueError('Pinned source revision record v5 code changed: tools/recovery_source_revision_history_v5.py')
    module = types.ModuleType('_recovery_source_revision_history_v5_pinned')
    module.__file__ = str(V5_PATH)
    exec(compile(data, str(V5_PATH), 'exec'), module.__dict__)
    return module


v5 = _load_v5()
require = v5.require


class Interner:
    """Equal Pascal layers of different Git manifests become one object (keyed by their sorted-key JSON digest)."""

    def __init__(self):
        self.layers = {}
        self.shared = 0

    def __call__(self, manifest):
        layers = manifest.get('pascal_layers')
        if isinstance(layers, list):
            out = []
            for layer in layers:
                key = hashlib.sha256(json.dumps(layer, sort_keys=True).encode()).digest()
                kept = self.layers.setdefault(key, layer)
                if kept is not layer:
                    self.shared += 1
                out.append(kept)
            manifest['pascal_layers'] = out
        return manifest


def build():
    """Record v5's build with layer-shared Git manifests (same values)."""
    import project_manifest
    original = project_manifest.load_git
    intern = Interner()

    def load_git(root, ref):
        return intern(original(root, ref))

    project_manifest.load_git = load_git
    try:
        return v5.build()
    finally:
        project_manifest.load_git = original


SCHEMA = v5.SCHEMA
RECORD = v5.RECORD
RECORDS = v5.RECORDS
PROJECT = v5.PROJECT
sha = v5.sha
encode = v5.encode
split = v5.split
compose = v5.compose
load_record = v5.load_record
check_record = v5.check_record
pre_revision_manifest = v5.pre_revision_manifest
pre_revision_files = v5.pre_revision_files
overlay = v5.overlay
replay_history = v5.replay_history


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'))
    args = parser.parse_args()

    def read(path):
        return (ROOT / path).read_bytes()

    if args.action == 'build':
        (ROOT / RECORD).write_bytes(encode(build()))
    first, second = split(read)
    record = compose(first, second)
    manifest = json.loads(read(PROJECT))
    summary = check_record(read, manifest, record)
    view = pre_revision_manifest(manifest, record)
    summary.update(layers_before=len(manifest['pascal_layers']), layers_after=len(view['pascal_layers']),
                   record_v1_revisions=len(first['revisions']), record_v2_revisions=len(second['revisions']),
                   record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v6', passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
