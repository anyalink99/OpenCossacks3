"""Attribute the canonical baseline wall clock without changing cache keys or builder functions."""
from collections import Counter
import json
from pathlib import Path
import runpy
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


def partition(samples, origin, timing):
    wall = timing['wall_seconds']
    merged = []
    for a,b in sorted((e['start_seconds'], e['start_seconds'] + e['seconds']) for e in timing['events']):
        a, b = max(0,a), min(wall,b)
        if b <= a:
            continue
        if merged and a <= merged[-1][1]:
            merged[-1][1] = max(b, merged[-1][1])
        else:
            merged.append([a,b])
    spans = Counter(dict.fromkeys(('tree_copy', 'input_inventory_and_hashes', 'body_replay',
                                   'image_construction', 'whole_image_verification', 'unattributed'), 0.0))
    spans['artifact_lookup_or_production'] = sum(b-a for a,b in merged)
    index = 0
    for (prev, old), (now, new) in zip(samples,samples[1:]):
        a,b = max(0,prev-origin), min(wall,now-origin)
        if a >= b or old != new or now-prev > 0.1:
            continue
        while index < len(merged) and merged[index][1] <= a:
            index += 1
        remaining, k = b-a, index
        while k < len(merged) and merged[k][0] < b:
            remaining -= max(0,min(b,merged[k][1])-max(a,merged[k][0]))
            k += 1
        spans[new] += max(0,remaining)
    spans['unattributed'] += wall-sum(spans.values())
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
    report = dict(nonce=nonce, sha256=receipt['sha256'], wall_seconds=timing['wall_seconds'],
                  samples=len(samples), phases=partition(samples if origins else [], origins[0] if origins else 0, timing))
    (folder/'phase-timings.json').write_text(json.dumps(report, indent=2),encoding='utf-8')
    print(json.dumps(report),flush=True)


if __name__ == '__main__':
    main()
