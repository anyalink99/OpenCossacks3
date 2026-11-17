"""Optional observation only: unchanged results, inclusive wall spans, no CPU claim."""
from contextlib import contextmanager
import hashlib
import json
from pathlib import Path
import subprocess
import time


@contextmanager
def observe(enabled=True):
    totals = {}
    originals = []

    def install(owner, name, label, classify=None):
        original = getattr(owner, name)
        originals.append((owner, name, original))

        def wrapper(*args, **kwargs):
            category = classify(args, kwargs) if classify else label
            if category is None:
                return original(*args, **kwargs)
            start = time.perf_counter()
            try:
                return original(*args, **kwargs)
            finally:
                row = totals.setdefault(category, dict(calls=0, seconds=0.0))
                row['calls'] += 1
                row['seconds'] += time.perf_counter()-start
        setattr(owner, name, wrapper)

    if enabled:
        install(Path, 'read_bytes', 'read_bytes', lambda a, k: 'read_bytes:' + a[0].suffix.lower())
        install(Path, 'read_text', 'read_text', lambda a, k: 'read_text:' + a[0].suffix.lower())
        install(json, 'loads', 'json_parse')
        install(hashlib, 'sha256', 'sha256_constructor_only')
        install(subprocess, 'run', 'subprocess', lambda a, k:
                'dcc_transport_and_process' if isinstance(a[0], (list, tuple)) and
                Path(str(a[0][0])).name.lower() == 'dcc32.exe' else None)
        import pefile
        install(pefile.PE, '__init__', 'pe_parse')
    try:
        yield totals
    finally:
        for owner, name, original in reversed(originals):
            setattr(owner, name, original)
