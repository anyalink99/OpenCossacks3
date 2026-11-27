"""Attribute the canonical baseline wall clock without changing cache keys or builder functions."""
from collections import Counter
from contextlib import contextmanager, ExitStack
from functools import wraps
from types import FunctionType, SimpleNamespace
import json
from pathlib import Path
import runpy
import subprocess
import sys
import threading
import time

HERE = Path(__file__).resolve().parent


def phase(frame):
    while frame:
        code = frame.f_code
        file = code.co_filename.replace('\\', '/')
        name = code.co_name
        if file.endswith('/shutil.py') and name in ('copytree', '_copytree'):
            return 'tree_copy'
        if file.endswith('/validation-cache-54/inputs.py') or (
                file.endswith('/validation-cache-54/backend.py') and name in ('project_inputs','context')):
            return 'input_inventory_and_hashes'
        if name in ('replay', 'replay_link') and '/decomp/' in file:
            return 'body_replay'
        if name == 'verify_output' and file.endswith('/validation-baseline-95/baseline.py'):
            return 'whole_image_verification'
        if name in ('apply_pascal','build_project') and '/fixed_image' in file:
            return 'image_construction'
        frame = frame.f_back
    return 'unattributed'


class OperationTimers:
    """Non-overlapping intervals on the builder thread, including blocking work."""
    def __init__(self, clock=time.perf_counter):
        self.clock = clock
        self.owner = threading.get_ident()
        self.intervals = []
        self.calls = Counter()
        self.active = []
        self.last = None
        self.origin = None

    def switch(self):
        now = self.clock()
        if self.active and now > self.last:
            self.intervals.append((self.last, now, self.active[-1]))
        self.last = now

    @contextmanager
    def wrap(self, obj, attr, label, *, direct_parent=None, predicate=None):
        original = getattr(obj, attr)
        @wraps(original)
        def measured(*args, **kwargs):
            if (threading.get_ident() != self.owner
                    or (direct_parent and self.active[-1:] != [direct_parent])
                    or (predicate and not predicate(*args, **kwargs))):
                return original(*args, **kwargs)
            if self.origin is None:
                frame = sys._getframe(1)
                while frame:
                    if frame.f_code.co_filename == str(HERE/'baseline.py') and frame.f_code.co_name=='main':
                        self.origin = frame.f_locals.get('origin')
                        break
                    frame = frame.f_back
            self.switch()
            self.calls[label] += 1
            self.active.append(label)
            try:
                return original(*args, **kwargs)
            finally:
                self.switch()
                self.active.pop()
        setattr(obj, attr, measured)
        try:
            yield
        finally:
            setattr(obj, attr, original)


def _scoped_call(project, settings, compile_project, compile_fresh):
    # A proof adapter may rebind SCOPED_CARRIERS in this function's globals.
    scope = _original_carrier.__globals__
    target = _original_carrier
    if SCOPED_CARRIERS is not scope['SCOPED_CARRIERS']:
        target = FunctionType(target.__code__, dict(scope, SCOPED_CARRIERS=SCOPED_CARRIERS))
    return _timed_call.dispatch(target, project, settings, compile_project, compile_fresh)


@contextmanager
def carrier_timing(install, timers):
    original = install.compile_layer
    dispatch = SimpleNamespace(dispatch=lambda target, *args: target(*args))
    with timers.wrap(dispatch, 'dispatch', 'layer_carrier'):
        install.compile_layer = FunctionType(_scoped_call.__code__, dict(
            _scoped_call.__globals__, _original_carrier=original, _timed_call=dispatch,
            SCOPED_CARRIERS=original.__globals__['SCOPED_CARRIERS']))
        try:
            yield
        finally:
            install.compile_layer = original


@contextmanager
def builder_timers():
    sys.path.insert(0,str(HERE.parents[2]/'decomp/toolchain/c3'))
    import fixed_image_cached
    from _c3_validation54.engine import Workspace
    sys.path.insert(0,str(HERE.parent/'fixed-map-bindings-127'))
    import install
    sys.path.insert(0, str(HERE.parent/'compiler-inventory-20261120'))
    import compiler_inventory
    sys.path.insert(0,str(HERE.parents[2]/'tools'))
    import recovery_pe_index
    sys.path.insert(0,str(HERE.parent/'canonical-input-audit-20261120'))
    import input_reads
    backend = fixed_image_cached.backend
    timers = OperationTimers()
    with ExitStack() as hooks:
        hooks.enter_context(carrier_timing(install, timers))
        for obj,attr,label in [
            (Workspace,'prepare','workspace_prepare'), (backend,'context','builder_context'),
            (input_reads.ProjectAudit,'__call__','project_inventory'), (backend.inputs,'files','file_inventory'),
            (input_reads.SourceReads,'__call__','source_inventory'),
            (compiler_inventory,'compiler','compiler_inventory'),
            (install,'validate_ranges','pascal_range_validation'),
            (install.FallbackIndex,'__init__','fallback_index_build'), (install.FallbackIndex,'totals','fallback_query'),
            (install.MapCache,'load','map_input'),
            (install.MapBindings,'__init__','map_index_build'), (install.MapBindings,'resolve','map_lookup'),
        ]:
            hooks.enter_context(timers.wrap(obj,attr,label))
        for obj, attr, label in [(recovery_pe_index,'load_indexed_pe','layer_pe_load'),
                                 (Path,'write_bytes','layer_file_write'),
                                 (Path,'read_bytes','layer_file_read'),
                                 (backend.Store,'key','layer_cache_key')]:
            hooks.enter_context(timers.wrap(obj, attr, label, direct_parent='layer_carrier'))
        def dcc(proc, *args, **kwargs):
            return (isinstance(proc.args, (list,tuple))
                    and Path(proc.args[0]).name.lower() == 'dcc32.exe')
        hooks.enter_context(timers.wrap(subprocess.Popen,'communicate','layer_dcc_wait',
                                       direct_parent='layer_carrier',predicate=dcc))
        yield timers


def partition(samples, origin, timing, exact=()):
    wall = timing['wall_seconds']
    # At each boundary consume the highest-priority active interval: authenticated
    # artifact events, exact operation, stack samples, then time without evidence.
    boundaries = [(0,0,'unattributed',1),(wall,0,'unattributed',-1)]
    def interval(a,b,priority,label):
        a,b=max(0,a),min(wall,b)
        if a<b:
            boundaries.extend(((a,priority,label,1),(b,priority,label,-1)))
    for event in timing['events']:
        a=event['start_seconds']
        interval(a,a+event['seconds'],3,'artifact_lookup_or_production')
    for a,b,phase_name in exact:
        interval(a-origin,b-origin,2,phase_name)
    spans = Counter(dict.fromkeys(('tree_copy', 'input_inventory_and_hashes', 'body_replay',
                                   'image_construction', 'whole_image_verification', 'unattributed'), 0.0))
    spans['artifact_lookup_or_production'] = 0.0
    for (prev, old), (now, new) in zip(samples,samples[1:]):
        if old==new and now-prev<=0.1:
            interval(prev-origin,now-origin,1,new)
    active=Counter()
    last=0.0
    for at,priority,label,delta in sorted(boundaries):
        if at>last:
            spans[max(active)[1]]+=at-last
        key=(priority,label)
        active[key]+=delta
        if not active[key]: del active[key]
        last=at
    return {k:dict(seconds=s, percent=100*s/wall) for k,s in spans.items()}


def main():
    script = HERE/'baseline.py'
    samples, origins = [], []
    stop = threading.Event()
    owner = threading.get_ident()

    def observe():
        while not stop.wait(0.02):
            frame = sys._current_frames()[owner]
            if not origins:
                current = frame
                while current:
                    if current.f_code.co_filename == str(script) and current.f_code.co_name == 'main':
                        origin = current.f_locals.get('origin')
                        if origin is not None:
                            origins.append(origin)
                        break
                    current = current.f_back
            samples.append((time.perf_counter(), phase(frame)))

    observer = threading.Thread(target=observe, daemon=True)
    observer.start()
    try:
        sys.argv[0] = str(script)
        with builder_timers() as timers:
            runpy.run_path(str(script), run_name='__main__')
    finally:
        stop.set()
        observer.join()
    folder = HERE.parents[2]/'.local/baseline95'
    timing = json.loads((folder/'artifact-timings.json').read_bytes())
    receipt = json.loads((folder/'current.json').read_bytes())
    nonce = sys.argv[sys.argv.index('--nonce')+1]
    if timing['nonce'] != nonce or receipt['request_nonce'] != nonce or not receipt['whole_file_byte_exact']:
        raise ValueError('Timing/whole-image receipt mismatch')
    # Missing samples stay explicitly unattributed, including GIL delays and phase transitions.
    origin=timers.origin if timers.origin is not None else (origins[0] if origins else None)
    report = dict(nonce=nonce, sha256=receipt['sha256'], wall_seconds=timing['wall_seconds'],
                  exact_calls=timers.calls,samples=len(samples),
                  phases=partition(samples if origin is not None else [],origin or 0,timing,
                                   timers.intervals if origin is not None else []))
    (folder/'phase-timings.json').write_text(json.dumps(report, indent=2),encoding='utf-8')
    print(json.dumps(report),flush=True)


if __name__ == '__main__':
    main()
