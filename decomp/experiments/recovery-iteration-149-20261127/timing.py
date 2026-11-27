"""Wall-clock timing for overlapping validation and worker phases."""
from collections import Counter
from contextlib import contextmanager
import json
import threading
import time


def summary(rows, wall):
    covered = end = 0.0
    for row in sorted(rows, key=lambda r: r['start_seconds']):
        start = row['start_seconds']
        stop = start + row['seconds']
        covered += max(0, stop - max(end, start))
        end = max(end, stop)
    failures = sorted((r for r in rows if not r['passed']),
                      key=lambda r: r['start_seconds'] + r['seconds'])
    first = failures[0] if failures else None
    counts = Counter(r['phase'] for r in rows)
    return dict(wall_seconds=wall, observed_wall_seconds=covered,
                uninstrumented_seconds=max(0, wall-covered), phase_counts=dict(counts),
                failed_spans=len(failures), first_failure=first,
                seconds_to_first_failure=first['start_seconds']+first['seconds'] if first else None)


class Timings:
    def __init__(self):
        self.origin = time.perf_counter()
        self.rows = []
        self.lock = threading.Lock()

    @contextmanager
    def span(self, phase, **metadata):
        start = time.perf_counter()
        ok = False
        try:
            yield
            ok = True
        finally:
            row = dict(phase=phase, start_seconds=start-self.origin,
                       seconds=time.perf_counter()-start, passed=ok, **metadata)
            with self.lock:
                self.rows.append(row)

    def write(self, path):
        wall = time.perf_counter()-self.origin
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(dict(schema=126, clock='wall/perf_counter', spans=self.rows,
            overlapping_spans_are_not_additive=True, **summary(self.rows, wall)), indent=2), encoding='utf8')
