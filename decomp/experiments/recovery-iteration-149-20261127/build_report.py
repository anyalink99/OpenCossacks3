"""Summarize native compiler/cache observations alongside the verified full-build receipt."""
import argparse
from collections import Counter
import json
from pathlib import Path

from timing import summary


def report(directory):
    current = json.loads((directory/'current.json').read_bytes())
    timing = json.loads((directory/'artifact-timings.json').read_bytes())
    if timing['nonce'] != current['request_nonce'] or current.get('whole_file_byte_exact') is not True:
        raise ValueError('No matching successful full-image receipt')
    events = timing['events']
    counts = Counter()
    for row in events:
        if not row['passed'] or not isinstance(row['hit'], bool):
            raise ValueError('Failed native task in successful receipt')
        counts[(row['task'],row['hit'],row['scoped'])] += 1
    balance = {}
    for kind in ('compile','assembly'):
        for mode in ('hit','miss'):
            count = sum(counts[kind, mode=='hit', scoped] for scoped in (True,False))
            recorded = current['cache_events'].get(kind+':'+mode,{}).get('count',0)
            if count != recorded:
                raise ValueError('Artifact counts disagree with cache receipt')
        hits = sum(counts[kind, True, s] for s in (True,False))
        misses = sum(counts[kind, False, s] for s in (True,False))
        fresh = current['cache_events'].get(kind+':fresh',{}).get('count',0)
        balance[kind] = dict(hits=hits, misses=misses, unsupported_fresh=fresh,
                             producer_calls=misses+fresh, scoped_hits=counts[kind,True,True],
                             scoped_misses=counts[kind,False,True])
    spans = [dict(**r,phase=r['task']) for r in events]
    wall = summary(spans, timing['wall_seconds'])
    slowest = sorted(events, key=lambda r:r['seconds'], reverse=True)[:10]
    return dict(nonce=timing['nonce'], full_sha256=current['sha256'], size=current['size'],
                input_files_digest=current['input_files_digest'], artifact_counts=balance,
                full_build_seconds=current['seconds'], artifact_wall_seconds=wall['observed_wall_seconds'],
                outside_artifact_spans_seconds=wall['uninstrumented_seconds'], slowest_artifacts=slowest)


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('receipt_directory', type=Path)
    print(json.dumps(report(parser.parse_args().receipt_directory), indent=2))
