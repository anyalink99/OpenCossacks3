"""Replay authenticated VCL142 build events with and without a build-local index."""
import argparse
import hashlib
import json
import sys
from pathlib import Path
from statistics import median
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "decomp/toolchain/c3"))
import fixed_image_cached
from _c3_validation54.store import Store
sys.path.insert(0, str(HERE.parent / "fixed-map-bindings-127"))
from install import MapBindings


def digest(data):
    return hashlib.sha256(data).hexdigest()


class LastIndex:
    """Bound memory to one DLL/MAP pair. The parser and encoding are fixed per instance."""
    def __init__(self):
        self.key = self.index = None
        self.builds = 0

    def get(self, dll, symbols, image):
        key = (digest(dll), digest(symbols))
        if self.key != key:
            index = MapBindings(symbols.decode("utf-8"), image)
            self.key, self.index = key, index
            self.builds += 1
        return self.index


def measure(archive, cache):
    timings = json.loads(archive.read_bytes())
    events = [e for e in timings["events"] if e["task"] == "compile" and e["name"] == "pascal-vcl-142"]
    root = ROOT / "decomp/recovered"
    manifest = json.loads((root/"project-manifest.json").read_bytes())
    layers = []
    for ref in manifest["pascal_layers"]:
        if not ref["path"].endswith("-pascal-vcl-142.json"):
            continue
        raw = (root/ref["path"]).read_bytes()
        if digest(raw) != ref["sha256"]:
            raise ValueError("Layer digest differs")
        layers.append(json.loads(raw))
    store = Store(cache)
    files = {}
    work = []
    for event, layer in zip(events, layers, strict=True):
        key = event["key"]
        if not event["passed"] or not event["hit"]:
            raise ValueError("Missing successful archive hit")
        if key not in files:
            folder = cache / "entries/compile" / key
            inputs = json.loads((folder/"receipt.json").read_bytes())["payload"]["inputs"]
            if store.key("compile", inputs) != key:
                raise ValueError("Compile cache key mismatch")
            result, artifacts = store.read(folder, "compile", key, inputs)
            settings = inputs["compiler"]["settings"]
            if result["exit_code"] or settings["entry_point"] != "VCLProbe142.dpr":
                raise ValueError("Unexpected compiler receipt")
            dll, symbols = artifacts["image.bin"], artifacts["symbols.map"]
            files[key] = dll, symbols, fixed_image_cached.backend.legacy.load_pe(dll)
        rows = [r for r in layer["functions"] if "map_symbol" in r]
        work.append((files[key], rows))
    expected = [r["link_proof"]["compiled_va"] for _, rows in work for r in rows]
    if len(work) != 84 or not expected:
        raise ValueError("Incomplete VCL142 archive")
    samples = []
    for rep in range(3):
        for reuse in ([False, True] if rep % 2 == 0 else [True, False]):
            last = LastIndex()
            start = perf_counter()
            actual = []
            for (dll, symbols, image), rows in work:
                index = last.get(dll, symbols, image) if reuse else MapBindings(symbols.decode("utf-8"), image)
                actual.extend(index.resolve(r) for r in rows)
            elapsed = perf_counter()-start
            if actual != expected:
                raise ValueError("Address vector differs")
            samples.append(dict(reuse=reuse, seconds=elapsed, builds=last.builds if reuse else len(work)))
    # Both byte streams independently force a miss even with equivalent MAP semantics.
    dll, symbols, image = work[0][0]
    check = LastIndex()
    check.get(dll, symbols, image)
    changed = dll + b"\0"
    check.get(changed, symbols, fixed_image_cached.backend.legacy.load_pe(changed))
    check.get(changed, symbols + b"\n", fixed_image_cached.backend.legacy.load_pe(changed))
    if check.builds != 3:
        raise AssertionError("Changed artifact reused its predecessor")
    return dict(nonce=timings["nonce"], layers=len(work), rows=len(expected),
                artifacts=[dict(key=k, dll=digest(v[0]), map=digest(v[1])) for k,v in files.items()],
                samples=samples, changed_artifact_misses=2, address_vector_sha256=digest(json.dumps(expected).encode()),
                median_seconds={str(r):median(s["seconds"] for s in samples if s["reuse"] == r) for r in (False, True)})


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("archive", type=Path)
    ap.add_argument("cache", type=Path)
    ap.add_argument("output", type=Path)
    args = ap.parse_args()
    args.output.write_bytes((json.dumps(measure(args.archive, args.cache), indent=2)+"\n").encode())
