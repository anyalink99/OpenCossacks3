"""Exclusive wall timers during an authenticated Carrier constructor; no proof or compilation."""
from collections import Counter
from contextlib import ExitStack
import hashlib
import json
from pathlib import Path
import sys
from time import perf_counter
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'tools'))
import recovery_prebind as pre
import pefile
import trial

CARRIER = ROOT/'.local/paired19/12'
RECEIPT = '853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458'


def profile():
    elapsed, counts, reads = Counter(), Counter(), Counter()
    resolutions = set()
    file_times = Counter()
    stack = []
    with ExitStack() as patches:
        def watch(owner, name, label):
            original = getattr(owner, name)
            def timed(*args, **kwargs):
                key = label(*args, **kwargs) if callable(label) else label
                tick = perf_counter()
                stack.append([key,0.])
                try:
                    return original(*args, **kwargs)
                finally:
                    total = perf_counter()-tick
                    _, children = stack.pop()
                    elapsed[key] += total-children
                    if key == 'file_read':
                        file_times[Path(args[0]).name] += total-children
                    counts[key] += 1
                    if stack:
                        stack[-1][1] += total
            patches.enter_context(patch.object(owner,name,timed))

        def file_read(path, *args, **kwargs):
            reads[str(path)] += 1
            return 'file_read'
        watch(Path,'read_bytes',file_read)
        watch(Path,'read_text',file_read)
        watch(hashlib,'sha256','sha256')
        watch(json,'loads',lambda *a,**kw: 'json_'+next((frame[0] for frame in reversed(stack)
              if frame[0] in ('index','manifest')), 'other'))
        watch(pre.v.s.base.p,'read',lambda path: 'index' if path.name=='native_ranges.json' else 'manifest')
        watch(pre.v.s.base.p,'load_pe','native_pe')
        watch(pre.v,'load_pe','compiler_pe')
        watch(pefile.PE,'parse_relocations_directory','pe_relocations')
        watch(pre.v,'settings','compiler_settings')
        watch(trial,'compilation_context','compiler_context')
        if hasattr(pre,'compilation_context'):
            watch(pre,'compilation_context','compiler_context')
        def resolution(path, *args, **kwargs):
            key = 'repeat_path_resolution' if path in resolutions else 'first_path_resolution'
            resolutions.add(path)
            return key
        watch(Path,'resolve',resolution)
        watch(pre.v.s.base.b.b.b,'map_entries','map_entries')
        # code_symbols imports its own reference to map_entries.
        graph = sys.modules[pre.v.code_symbols.__module__]
        if graph is not pre.v.s.base.b.b.b:
            watch(graph,'map_entries','map_entries')
        watch(pre.v,'code_symbols','single_unit_bounds')
        watch(pre,'symbols','mapped_and_idr_symbols')
        from recovery_map_bounds import MapBounds
        watch(MapBounds,'__init__','shared_bounds')
        watch(MapBounds,'for_unit','shared_bounds')
        watch(pre.v,'source_entries','source_entries')
        start = perf_counter()
        c = pre.Carrier(CARRIER,RECEIPT)
        wall = perf_counter()-start
    elapsed['other'] = wall-sum(elapsed.values())
    return dict(wall=wall,exclusive=elapsed,calls=counts,carrier=c.timings,
                archive_reads={p.name:reads[str(p)] for p in (
                    pre.v.D/'game/cossacks.exe',pre.v.D/'reference/native_ranges.json',
                    CARRIER/'pascal-vcl-142/build/VCLProbe142.dll',CARRIER/'pascal-vcl-142/build/VCLProbe142.map')},
                main_file_seconds={n:file_times[n] for n in ('native_ranges.json','project.json','VCLProbe142.dll',
                    'VCLProbe142.map','cossacks.exe')},repeated_paths=sum(n>1 for n in reads.values()))


if __name__=='__main__':
    print(json.dumps(profile()))
