"""Discovery scan over discovery-catalog candidates outside the frozen index.

Extends tools/recovery_scan_frames.py (frame bounds, OSW bindings, legacy carriers).
The pinned scanner gives an owner interval only to catalog rows whose ``ranges`` hold a
complete owned span starting at the entry. Candidate rows of the effective catalog
(base plus accepted-owner overlay) have only ``candidate_ranges``, so their matches were
deferred with "Independent native entry and complete owned interval required".

This entry adds, for discovery only, each single candidate range that starts at its row's
entry as the row's owner interval, and adds every candidate span to the conflict spans.
It grants nothing: a ready row is a lead; its experiment must still prove ownership.

    python tools/recovery_scan_candidates.py --carrier-root DIR --coordination SYNC.json --out SCAN.json
"""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))

import recovery_scan_frames  # noqa: F401  (applies the frame/binding/carrier wrappers)
import recovery_scan
import recovery_scan_inputs as inputs
from native_catalog_overlay import load_verified

CANDIDATES = {'conditional_vmt_cfg_candidate', 'conditional_direct_entry_cfg_candidate',
              'proposed_vmt_cfg_owner', 'proposed_direct_entry_cfg_owner', 'deferred'}
_names_and_bounds = inputs.names_and_bounds


def names_and_bounds():
    named, owners, spans, starts = _names_and_bounds()
    owners, spans, starts = dict(owners), list(spans), set(starts)
    taken = {va for _, _, va in spans}
    added = 0
    for row in load_verified(ROOT)['rows']:
        if row['ownership_status'] not in CANDIDATES or row['va'] in taken:
            continue
        ranges = [tuple(r) for r in row.get('candidate_ranges', [])]
        starts.add(row['va'])
        spans.extend((a, b, row['va']) for a, b in ranges)
        if len(ranges) == 1 and ranges[0][0] == row['va'] and row['va'] not in owners:
            owners[row['va']] = ranges[0][1]
            added += 1
    print(f'catalog candidates added as discovery owners: {added}', file=sys.stderr, flush=True)
    return named, owners, sorted(spans), sorted(starts)


inputs.names_and_bounds = names_and_bounds
recovery_scan.names_and_bounds = names_and_bounds

if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    recovery_scan.arguments(parser)
    parser.add_argument('--remote', default='origin')
    parser.add_argument('--main', default='main')
    args = parser.parse_args()
    from recovery_coordination import Repository
    sys.exit(recovery_scan.scan(args, Repository(ROOT, args.remote, args.main)) or 0)
