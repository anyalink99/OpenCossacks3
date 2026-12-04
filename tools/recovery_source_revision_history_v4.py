"""Source revision history v4: record v3's tool with the transition rule of source revision v3 (fully retired layers).

Owner decision Q-ANONI3 (wave 13, 2026-12-04 16:20): a source revision may retire every row of an earlier Pascal
layer; tools/recovery_source_revision_v3.py admits that transition (the layer stays in place with no rows). Record v3
(tools/recovery_source_revision_history_v3.py, SHA-pinned here and executed from its verified bytes, unchanged; it pins
record v2's code, which pins record v1's) builds the record with v1's transition check, which refuses such a round
("must retire some rows and keep at least one").

Record v4 is record v3 with exactly one binding changed: ``build`` reads each revision round's retired rows with source
revision v3's ``retirements`` instead of v1's. On every round without a fully retired layer v3 returns v1's/v2's map,
so every row record v3 could build is built identically (``build`` still requires the stored record rows to be
reproduced). The record format, ``check_record`` (frozen original proofs located through the ledger, symbol, interval,
ledger naming both proofs and the last layer of the chain), ``load_record``, the pre-revision views (a fully retired
layer is kept in place, so undoing its revision puts its rows back at their recorded positions) and the Git replay are
record v3's code. A record that record v3 accepts is accepted here with the same summary, so inventory v6 and data checks
v5 (bound to record v3's check) read the record unchanged.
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

V3_PATH = HERE / 'recovery_source_revision_history_v3.py'
V3_SHA256 = '2f784ff004ca977873d2d644cd1b1d03b189e32368f8d81477f34f1f232933e8'


def _load_v3():
    data = V3_PATH.read_bytes()
    if hashlib.sha256(data).hexdigest() != V3_SHA256:
        raise ValueError('Pinned source revision record v3 code changed: tools/recovery_source_revision_history_v3.py')
    module = types.ModuleType('_recovery_source_revision_history_v3_pinned')
    module.__file__ = str(V3_PATH)
    exec(compile(data, str(V3_PATH), 'exec'), module.__dict__)
    return module


import recovery_source_revision_v3 as revision  # noqa: E402


class _Bound:
    """A read-only view of a module with some attributes rebound."""

    def __init__(self, base, **rebound):
        self._base, self._rebound = base, rebound

    def __getattr__(self, name):
        if name in self._rebound:
            return self._rebound[name]
        return getattr(self._base, name)


v3 = _load_v3()
_record_v1 = v3.v1  # record v1's module (as record v3 sees it)
_revision_v1 = _record_v1.revision
require = v3.require
require(revision.FIELD == _revision_v1.FIELD and revision.SAME == _revision_v1.SAME
        and revision.label(0) == _revision_v1.label(0), 'Source revision v3 changed a v1 binding')
# the one change: record v3's build sees source revision v3's retirements; everything else is record v3's / v1's
v3.v1 = _Bound(_record_v1, revision=_Bound(_revision_v1, retirements=revision.retirements))

SCHEMA = v3.SCHEMA
RECORD = v3.RECORD
RECORDS = v3.RECORDS
PROJECT = v3.PROJECT
sha = v3.sha
encode = v3.encode
split = v3.split
compose = v3.compose
load_record = v3.load_record
check_record = v3.check_record
pre_revision_manifest = v3.pre_revision_manifest
pre_revision_files = v3.pre_revision_files
overlay = v3.overlay
replay_history = v3.replay_history
build = v3.build


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'),
                        help='build: write record v2 from Git history (record v3 with source revision v3 transitions); '
                             'check: both records against the working tree; history: check, then compare every '
                             'pre-revision view with its parent commit (Git)')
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
                   record_sha256={path: sha(read(path)) for path in RECORDS}, record_tool='v4', passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
