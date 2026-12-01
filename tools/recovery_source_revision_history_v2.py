"""Source revision history v2: the revision record continued in a second file, the first one frozen.

Publication route 13 pinned ``decomp/recovered/source-revisions.json`` (record v1, seven revisions) in its
inputs-sha256.json, and the combined-53 audit keeps every historical pin frozen, so a later source revision cannot be
appended to that file. Record v1 stays byte for byte as route 13 pinned it (SHA-256 ``V1_SHA256``) and later
revisions continue it in ``decomp/recovered/source-revisions-2.json``:

    {"schema": 1, "rule": "source_revision", "meaning": ...,
     "continues": {"record": "decomp/recovered/source-revisions.json", "sha256": V1_SHA256, "revisions": 7},
     "revisions": [the revisions recorded after record v1, oldest first, in record v1's row format]}

``load_record`` reads both files through the caller's reader (so both are hashed by readers that pin their inputs),
refuses a changed record v1 or a continuation that names another record, and returns the single record v1's code
works on: record v1's fields with ``revisions`` = v1 revisions + v2 revisions. That list is validated by
tools/recovery_source_revision_history.py's own ``load_record`` (unique layers across both files, row format), and
every other function (pre-revision views, stored-file views, the ties to the frozen proofs and the ledger, the Git
replay) is v1's code, unchanged, re-exported here. The composition of the two files equals the single record v1's
``build`` writes for the same tree; ``build`` here runs that v1 build and keeps its first revisions only if they are
exactly record v1's.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))
import recovery_source_revision_history as v1  # noqa: E402

SCHEMA = 1
V1_RECORD = v1.RECORD
V1_SHA256 = 'df4419d01692599e7042a9cf429057632d226e3e9fdc500d27e5e124e08f6212'  # route 13 inputs-sha256.json
V1_REVISIONS = 7
RECORD = 'decomp/recovered/source-revisions-2.json'
RECORDS = (V1_RECORD, RECORD)
PROJECT = v1.PROJECT
CONTINUES = dict(record=V1_RECORD, sha256=V1_SHA256, revisions=V1_REVISIONS)

require = v1.require
sha = v1.sha
encode = v1.encode
identity = v1.identity
pre_revision_manifest = v1.pre_revision_manifest
pre_revision_files = v1.pre_revision_files
overlay = v1.overlay
check_record = v1.check_record
replay_history = v1.replay_history


def split(read):
    """(record v1 as loaded by v1, the continuation file as parsed), both read through `read`."""
    data = read(V1_RECORD)
    require(sha(data) == V1_SHA256, 'Frozen source revision record v1 changed: ' + V1_RECORD)
    first = v1.load_record(lambda path: data if path == V1_RECORD else read(path))
    require(len(first['revisions']) == V1_REVISIONS, 'Record v1 does not hold its pinned revisions')
    second = json.loads(read(RECORD))
    require(isinstance(second, dict) and set(second) == {'schema', 'rule', 'meaning', 'continues', 'revisions'}
            and second['schema'] == SCHEMA and second['rule'] == first['rule'] and second['continues'] == CONTINUES
            and isinstance(second['revisions'], list) and second['revisions'], 'Invalid source revision record v2')
    return first, second


def compose(first, second):
    """The single record (record v1's form) of both files; v1's load_record validates the joined list."""
    joined = dict(first, revisions=first['revisions'] + second['revisions'])
    data = encode(joined)
    return v1.load_record(lambda path: data)


def load_record(read):
    return compose(*split(read))


def build():
    """Record v1's build for the current tree, cut after record v1's revisions (which it must reproduce exactly)."""
    whole = v1.build()
    first = v1.load_record(lambda path: (ROOT / path).read_bytes())
    require(sha((ROOT / V1_RECORD).read_bytes()) == V1_SHA256, 'Frozen source revision record v1 changed')
    require(whole['revisions'][:V1_REVISIONS] == first['revisions'], 'Record v1 differs from its rebuild')
    require(len(whole['revisions']) > V1_REVISIONS, 'No revision after record v1')
    return dict(schema=SCHEMA, rule=whole['rule'], continues=CONTINUES, revisions=whole['revisions'][V1_REVISIONS:],
                meaning='Source revisions recorded after the frozen record v1 (decomp/recovered/source-revisions.json, '
                        'pinned by publication route 13), in its row format; '
                        'tools/recovery_source_revision_history_v2.py joins both')


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('action', choices=('build', 'check', 'history'),
                        help='build: write record v2 from Git history (record v1 unchanged); check: both records '
                             'against the working tree; history: check, then compare every pre-revision view with '
                             'its parent commit (Git)')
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
                   record_sha256={path: sha(read(path)) for path in RECORDS}, passed=True)
    if args.action == 'history':
        summary['history'] = replay_history(manifest, record)
    print(json.dumps(summary, indent=1))


if __name__ == '__main__':
    main()
